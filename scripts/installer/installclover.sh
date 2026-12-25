#!/bin/bash
# installclover.sh - HP dv5: install Clover on the EFI partition of the disk that holds OS X Lion,
# so that the laptop starts from its own disk without the USB stick.
#
# The dv5-postinstall package runs it at the end of the installation. It can also be run by hand:
#     bash /Volumes/DV5DATA/scripts/installclover.sh "/Volumes/Macintosh HD"      (installer Terminal)
#     sudo bash /usr/local/share/hp-dv5/installclover.sh /                        (installed system)
#
# Options:  --check              run every check and write nothing to the disk
#           --source DIR         folder with the Clover files (default: found next to this script)
#           --allow-disk-image   accept a disk image instead of an internal disk (tests only)
# Exit:     0 done, 2 refused (nothing written to the EFI partition or the boot sectors), 1 failed
#
# Only tools of the Lion installer environment are used (no python, cmp, od, xxd, dirname, id),
# no here-documents (/tmp is read-only there), and the syntax works with bash 3.2.

export LC_ALL=C
PATH="$PATH:/bin:/sbin:/usr/bin:/usr/sbin:/usr/libexec"
[ -x /usr/libexec/PlistBuddy ] && PLISTBUDDY=/usr/libexec/PlistBuddy || PLISTBUDDY=PlistBuddy
DEVDIR=/dev
# test harness only (tests/test_installclover_linux.sh): fake device nodes
if [ "${DV5_TEST:-0}" = 1 ]; then DEVDIR="${DV5_DEVDIR:?}"; PLISTBUDDY=PlistBuddy; fi

WROTE=0; MOUNTED=0; WORK=""; NEWDIRS=()

say()    { echo "installclover: $*"; }
refuse() { say "REFUSED: $*"; [ $WROTE = 0 ] && { say "nothing was written to the boot sectors or the EFI partition"; exit 2; }; exit 1; }
fail()   { say "FAILED: $*"; [ $WROTE = 1 ] && say "original boot sectors are saved in: $BACKUP"; [ $WROTE = 0 ] && exit 2; exit 1; }

cleanup() {
    if [ $MOUNTED = 1 ]; then sync; umount "$WORK/efi" 2>/dev/null || diskutil unmount force "$EFIPART" >/dev/null 2>&1; fi
    if [ -n "$WORK" ]; then rmdir "$WORK/efi" 2>/dev/null; rm -f "${WORK:?}"/* 2>/dev/null; rmdir "$WORK" 2>/dev/null; fi
    # parent folders made only for the work folder (rmdir leaves them alone if they hold anything)
    local d; for d in ${NEWDIRS[@]+"${NEWDIRS[@]}"}; do rmdir "$d" 2>/dev/null; done
}
trap cleanup EXIT
trap 'exit 1' HUP INT TERM

# ---------------------------------------------------------------- arguments
CHECK=0; ALLOW_IMAGE=0; SOURCE=""; VOL=""
while [ $# -gt 0 ]; do
    case "$1" in
        --check) CHECK=1 ;;
        --allow-disk-image) ALLOW_IMAGE=1 ;;
        --source) [ $# -ge 2 ] || refuse "--source needs a folder"; SOURCE="$2"; shift ;;
        -*) refuse "unknown option: $1" ;;
        *) [ -z "$VOL" ] || refuse "only one volume can be given"; VOL="$1" ;;
    esac
    shift
done
[ -n "$VOL" ] || refuse "usage: installclover.sh [--check] [--source DIR] VOLUME (for example \"/Volumes/Macintosh HD\" or /)"
[ "$EUID" = 0 ] || refuse "run as root (sudo)"
[ -d "$VOL" ] || refuse "no such volume: $VOL"
ROOTP="${VOL%/}"                       # prefix for paths on the volume ("" for /)
[ -d "$ROOTP/System/Library/CoreServices" ] || refuse "$VOL is not an OS X system volume"

SELF="$0"; case "$SELF" in */*) HERE="${SELF%/*}" ;; *) HERE="." ;; esac
if [ -z "$SOURCE" ]; then
    for d in "$HERE/clover-internal" "$HERE/../CLOVER-INTERNAL"; do [ -d "$d" ] && { SOURCE="$d"; break; }; done
fi
[ -d "$SOURCE" ] || refuse "Clover files not found (use --source)"

for t in diskutil dd openssl awk md5 mount_msdos umount newfs_msdos fdisk "$PLISTBUDDY" find cat cp mkdir rm sync date; do
    command -v "$t" >/dev/null 2>&1 || refuse "required tool not available: $t"
done

# ---------------------------------------------------------------- helpers
md5f() { md5 -q "$1"; }
hexof() {   # stdin -> lower-case hex string (openssl base64 + awk: there is no xxd/od in the installer)
    openssl base64 | awk 'BEGIN { b="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
          for (i = 0; i < 64; i++) v[substr(b, i+1, 1)] = i }
        { n = length($0)
          for (i = 1; i <= n; i++) { c = substr($0, i, 1); if (!(c in v)) continue
              acc = acc * 64 + v[c]; bits += 6
              if (bits >= 8) { bits -= 8; p = 2 ^ bits; printf "%02x", int(acc / p); acc = acc % p } } }'
}
bytes() { dd if="$1" bs=1 skip="$2" count="$3" 2>/dev/null | hexof; }           # file offset length
le()    { local h="$1" r=""; while [ -n "$h" ]; do r="${h:0:2}$r"; h="${h:2}"; done; echo $((16#$r)); }
readsec() { # device first-sector count outfile
    dd if="$1" of="$4" bs=512 skip="$2" count="$3" 2>/dev/null || return 1
    [ "$(wc -c < "$4")" -eq $(($3 * 512)) ]
}
plist_of() { diskutil info -plist "$1" > "$2" 2>/dev/null; }
pget() { "$PLISTBUDDY" -c "Print :$1" "$2" 2>/dev/null; }

# ---------------------------------------------------------------- source files (checked before anything else)
[ -s "$SOURCE/MANIFEST" ] || refuse "no MANIFEST in $SOURCE"
while read -r sum rel; do
    [ -f "$SOURCE/$rel" ] && [ "$(md5f "$SOURCE/$rel")" = "$sum" ] || refuse "Clover file missing or changed: $rel"
done < "$SOURCE/MANIFEST"
for f in boot BootSectors/boot0af BootSectors/boot1f32 EFI/CLOVER/CLOVERX64.efi EFI/CLOVER/config.plist; do
    [ -f "$SOURCE/$f" ] || refuse "missing in $SOURCE: $f"
done
for f in BootSectors/boot0af BootSectors/boot1f32; do
    [ "$(wc -c < "$SOURCE/$f")" -eq 512 ] || refuse "$f is not 512 bytes"
done

WORK="$ROOTP/usr/local/share/hp-dv5/efi-work.$$"
for d in /usr/local/share/hp-dv5 /usr/local/share /usr/local; do
    [ -e "$ROOTP$d" ] || NEWDIRS[${#NEWDIRS[@]}]="$ROOTP$d"
done
mkdir -p "$WORK/efi" || refuse "cannot create a work folder on $VOL"
export TMPDIR="$WORK"

# ---------------------------------------------------------------- the target disk
plist_of "$VOL" "$WORK/vol.plist" || refuse "diskutil does not know the volume $VOL"
PART="$(pget DeviceIdentifier "$WORK/vol.plist")"
WHOLE="$(pget ParentWholeDisk "$WORK/vol.plist")"
case "$PART" in "$WHOLE"s[0-9]*) ;; *) refuse "unexpected device for $VOL: '$PART' on '$WHOLE'" ;; esac
case "$WHOLE" in disk[0-9]|disk[0-9][0-9]) ;; *) refuse "unexpected whole disk name: '$WHOLE'" ;; esac
plist_of "$WHOLE" "$WORK/disk.plist" || refuse "cannot read information about $WHOLE"
[ "$(pget Content "$WORK/disk.plist")" = GUID_partition_scheme ] ||
    refuse "$WHOLE does not use the GUID partition scheme"
BUS="$(pget BusProtocol "$WORK/disk.plist")"
INTERNAL="$(pget Internal "$WORK/disk.plist")"
EJECT="$(pget Ejectable "$WORK/disk.plist")"
if [ "$BUS" = "Disk Image" ]; then
    [ $ALLOW_IMAGE = 1 ] || refuse "$WHOLE is a disk image"
else
    case "$BUS" in ""|USB|FireWire|"Secure Digital") refuse "$WHOLE is on bus '$BUS' (external or removable disk)" ;; esac
    [ "$INTERNAL" = true ] || refuse "$WHOLE is not reported as an internal disk"
    [ "$EJECT" != true ] || refuse "$WHOLE is ejectable (removable)"
fi

# the EFI partition must be on the SAME disk; disk0 / s1 are never assumed
EFIPART=""; NEFI=0; i=1
while [ $i -le 16 ]; do
    if plist_of "${WHOLE}s$i" "$WORK/part.plist" && [ "$(pget Content "$WORK/part.plist")" = EFI ]; then
        EFIPART="${WHOLE}s$i"; EFIIDX=$i; NEFI=$((NEFI + 1))
    fi
    i=$((i + 1))
done
[ $NEFI = 1 ] || refuse "expected exactly one EFI partition on $WHOLE, found $NEFI"
[ "$EFIPART" != "$PART" ] || refuse "the target volume is the EFI partition itself"
if command -v gpt >/dev/null 2>&1 && gpt -r show "$DEVDIR/$WHOLE" > "$WORK/gpt.txt" 2>/dev/null; then
    awk -v i="$EFIIDX" '$3 == i && toupper($0) ~ /C12A7328-F81F-11D2-BA4B-00A0C93EC93B/ { f = 1 } END { exit !f }' "$WORK/gpt.txt" ||
        refuse "partition $EFIIDX of $WHOLE does not have the EFI type GUID"
else
    say "note: 'gpt' could not read the table; relying on diskutil for the EFI type"
fi

RDISK="$DEVDIR/r$WHOLE"; REFI="$DEVDIR/r$EFIPART"
readsec "$RDISK" 0 1 "$WORK/mbr.old" || refuse "cannot read sector 0 of $WHOLE"
[ "$(bytes "$WORK/mbr.old" 510 2)" = 55aa ] || refuse "no MBR signature on $WHOLE"
[ "$(bytes "$WORK/mbr.old" 450 1)" = ee ] || refuse "$WHOLE has no GPT protective MBR"

readsec "$REFI" 0 8 "$WORK/efi.head" || refuse "cannot read $EFIPART"
fstype() {  # FAT32, OTHER (a file system we must not touch) or NONE
    if [ "$(bytes "$WORK/efi.head" 82 8)" = 4641543332202020 ] && [ "$(bytes "$WORK/efi.head" 510 2)" = 55aa ]; then echo FAT32; return; fi
    case "$(bytes "$WORK/efi.head" 1024 2)" in 482b|4858) echo OTHER; return ;; esac          # HFS+ / HFSX
    case "$(bytes "$WORK/efi.head" 3 8)" in 4e54465320202020|4558464154202020) echo OTHER; return ;; esac   # NTFS / exFAT
    case "$(bytes "$WORK/efi.head" 54 3)" in 464154) echo OTHER; return ;; esac              # FAT12 / FAT16
    echo NONE
}
FS="$(fstype)"
[ "$FS" != OTHER ] || refuse "$EFIPART holds a file system that is not FAT32; not formatting it"
[ "$FS" != FAT32 ] || [ "$(le "$(bytes "$WORK/efi.head" 11 2)")" = 512 ] || refuse "$EFIPART: unsupported sector size"

say "target volume $VOL ($PART), disk $WHOLE (bus '$BUS'), EFI partition $EFIPART ($FS)"
if [ $CHECK = 1 ]; then say "check finished: all conditions met, nothing written"; exit 0; fi

# ---------------------------------------------------------------- backup (before the first write)
BASE="$ROOTP/usr/local/share/hp-dv5/boot-backup"
BACKUP="$BASE/$(date +%Y%m%d-%H%M%S)"; n=1
while [ -e "$BACKUP" ]; do n=$((n + 1)); BACKUP="${BACKUP%-run*}-run$n"; done
mkdir -p "$BACKUP" || refuse "cannot create $BACKUP"
backup_dev() { # device sectors name
    readsec "$1" 0 "$2" "$BACKUP/$3" && readsec "$1" 0 "$2" "$WORK/again" &&
        [ "$(md5f "$BACKUP/$3")" = "$(md5f "$WORK/again")" ]
}
backup_dev "$RDISK" 1  mbr.bin                || refuse "backup of the MBR failed"
backup_dev "$RDISK" 34 disk-first-34-sectors.bin || refuse "backup of the partition table failed"
backup_dev "$REFI"  32 efi-first-32-sectors.bin  || refuse "backup of the EFI boot sectors failed"
[ "$(md5f "$BACKUP/mbr.bin")" = "$(md5f "$WORK/mbr.old")" ] || refuse "sector 0 changed while reading it"
say "boot sectors saved in $BACKUP"

# ---------------------------------------------------------------- EFI file system
MP="$WORK/efi"
efi_mount()  { mount_msdos "$@" "$DEVDIR/$EFIPART" "$MP" && MOUNTED=1; }
efi_umount() { sync; umount "$MP" 2>/dev/null || { sleep 2; umount "$MP"; } || return 1; MOUNTED=0; }
diskutil unmount "$EFIPART" >/dev/null 2>&1          # if something else mounted it
if [ "$FS" = NONE ]; then
    say "no file system on $EFIPART: formatting it as FAT32 'EFI'"
    WROTE=1
    newfs_msdos -F 32 -v EFI "$REFI" >/dev/null || fail "newfs_msdos failed"
fi
efi_mount || fail "cannot mount $EFIPART"
# keep the previous Clover (unrelated files on the partition are left where they are)
if [ -e "$MP/boot" ]; then cp "$MP/boot" "$BACKUP/previous-boot" || fail "cannot back up the old boot file"; fi
if [ -d "$MP/EFI/CLOVER" ]; then
    cp -R "$MP/EFI/CLOVER" "$BACKUP/previous-CLOVER" || fail "cannot back up the old EFI/CLOVER folder"
fi
WROTE=1
rm -rf "${MP:?}/boot" "${MP:?}/EFI/CLOVER" || fail "cannot remove the old Clover files"
copy_one() { # relative path below SOURCE; plain data only, no resource forks
    local rel="$1" dir
    case "$rel" in */*) dir="${rel%/*}"; mkdir -p "$MP/$dir" || return 1 ;; esac
    cat "$SOURCE/$rel" > "$MP/$rel"
}
copy_one boot || fail "cannot copy /boot"             # first, so that it stays contiguous
while read -r sum rel; do
    case "$rel" in EFI/*) copy_one "$rel" || fail "cannot copy $rel (EFI partition full?)" ;; esac
done < "$SOURCE/MANIFEST"
mkdir -p "$MP/EFI/CLOVER/kexts/10.7" "$MP/EFI/CLOVER/misc" || fail "cannot create the Clover folders"
efi_umount || fail "cannot unmount $EFIPART"
# read back after a fresh mount
efi_mount -o rdonly || fail "cannot mount $EFIPART again"
while read -r sum rel; do
    case "$rel" in boot|EFI/*) [ -f "$MP/$rel" ] && [ "$(md5f "$MP/$rel")" = "$sum" ] || fail "read-back mismatch: $rel" ;; esac
done < "$SOURCE/MANIFEST"
efi_umount || fail "cannot unmount $EFIPART"
say "Clover files copied and verified"

# ---------------------------------------------------------------- boot sectors
readsec "$REFI" 0 1 "$WORK/pbr.old" || fail "cannot read the EFI boot sector"
[ "$(bytes "$WORK/pbr.old" 82 8)" = 4641543332202020 ] || fail "the EFI partition is not FAT32"
[ "$(bytes "$WORK/pbr.old" 510 2)" = 55aa ] || fail "invalid EFI boot sector"

# boot1f32 loads /boot from the root folder: check that it is there and in one piece
BPS=$(le "$(bytes "$WORK/pbr.old" 11 2)"); SPC=$(le "$(bytes "$WORK/pbr.old" 13 1)")
RSVD=$(le "$(bytes "$WORK/pbr.old" 14 2)"); NFATS=$(le "$(bytes "$WORK/pbr.old" 16 1)")
FATSZ=$(le "$(bytes "$WORK/pbr.old" 36 4)"); ROOTC=$(le "$(bytes "$WORK/pbr.old" 44 4)")
[ "$BPS" = 512 ] && [ "$SPC" -gt 0 ] && [ "$FATSZ" -gt 0 ] || fail "unexpected FAT32 parameters"
DATA=$((RSVD + NFATS * FATSZ))
FATCACHE=""; NEXT=0
fatnext() { # cluster -> NEXT
    local s=$((RSVD + $1 / 128))
    if [ "$s" != "$FATCACHE" ]; then readsec "$REFI" "$s" 1 "$WORK/fat.sec" || fail "cannot read the FAT"; FATHEX="$(hexof < "$WORK/fat.sec")"; FATCACHE=$s; fi
    NEXT=$(( $(le "${FATHEX:$(( ($1 % 128) * 8 )):8}") & 0x0fffffff ))
}
c=$ROOTC; START=""; SIZE=0; guard=0
while [ -z "$START" ] && [ $c -ge 2 ] && [ $c -lt $((0x0ffffff8)) ] && [ $guard -lt 64 ]; do
    readsec "$REFI" $((DATA + (c - 2) * SPC)) "$SPC" "$WORK/dir.bin" || fail "cannot read the EFI root folder"
    hex="$(hexof < "$WORK/dir.bin")"; o=0
    while [ $o -lt ${#hex} ]; do
        e="${hex:$o:64}"; o=$((o + 64))
        case "$e" in 424f4f5420202020202020*) ;; *) continue ;; esac
        [ $(( 16#${e:22:2} & 0x18 )) = 0 ] || continue
        START=$(( ($(le "${e:40:4}") << 16) | $(le "${e:52:4}") )); SIZE=$(le "${e:56:8}"); break
    done
    fatnext $c; c=$NEXT; guard=$((guard + 1))
done
[ -n "$START" ] || fail "/boot not found in the EFI root folder"
[ "$SIZE" = "$(($(wc -c < "$SOURCE/boot")))" ] || fail "/boot has an unexpected size"
CSIZE=$((BPS * SPC)); NCL=$(( (SIZE + CSIZE - 1) / CSIZE )); c=$START; k=1
while [ $k -lt $NCL ]; do
    fatnext $c; [ $NEXT = $((c + 1)) ] || fail "/boot is not contiguous"; c=$NEXT; k=$((k + 1))
done
fatnext $c; [ $NEXT -ge $((0x0ffffff8)) ] || fail "/boot cluster chain does not end where expected"
say "/boot is contiguous (clusters $START..$c)"

# EFI boot record: boot1f32 code, the existing BPB (bytes 3..89) is kept
S="$SOURCE/BootSectors"
{ dd if="$S/boot1f32" bs=1 count=3; dd if="$WORK/pbr.old" bs=1 skip=3 count=87; dd if="$S/boot1f32" bs=1 skip=90 count=422; } 2>/dev/null > "$WORK/pbr.new"
# MBR: boot0af code in the first 440 bytes only; disk signature and partition table are kept
{ dd if="$S/boot0af" bs=1 count=440; dd if="$WORK/mbr.old" bs=1 skip=440 count=72; } 2>/dev/null > "$WORK/mbr.new"
for f in pbr.new mbr.new; do [ "$(($(wc -c < "$WORK/$f")))" = 512 ] || fail "cannot build the new $f"; done
[ "$(bytes "$WORK/pbr.new" 3 87)" = "$(bytes "$WORK/pbr.old" 3 87)" ] || fail "internal error: BPB would change"
[ "$(bytes "$WORK/mbr.new" 440 72)" = "$(bytes "$WORK/mbr.old" 440 72)" ] || fail "internal error: partition table would change"
say "BPB hidden sectors: $(le "$(bytes "$WORK/pbr.old" 28 4)") (kept as formatted)"

written() { readsec "$1" 0 1 "$WORK/back" && [ "$(md5f "$WORK/back")" = "$(md5f "$2")" ]; }
dd if="$WORK/pbr.new" of="$REFI" bs=512 count=1 conv=notrunc 2>/dev/null
if ! written "$REFI" "$WORK/pbr.new"; then
    dd if="$BACKUP/efi-first-32-sectors.bin" of="$REFI" bs=512 count=1 conv=notrunc 2>/dev/null
    fail "writing the EFI boot record failed"
fi
readsec "$RDISK" 0 1 "$WORK/back" && [ "$(md5f "$WORK/back")" = "$(md5f "$WORK/mbr.old")" ] || fail "the MBR changed in the meantime"
fdisk -f "$WORK/mbr.new" -u -y "$RDISK" >/dev/null 2>&1
if ! written "$RDISK" "$WORK/mbr.new"; then
    say "fdisk did not write the expected sector, writing it directly"
    dd if="$WORK/mbr.new" of="$RDISK" bs=512 count=1 conv=notrunc 2>/dev/null
    if ! written "$RDISK" "$WORK/mbr.new"; then
        written "$RDISK" "$WORK/mbr.old" || dd if="$WORK/mbr.old" of="$RDISK" bs=512 count=1 conv=notrunc 2>/dev/null
        fail "writing the MBR boot code failed"
    fi
fi
sync
say "DONE: Clover installed on $EFIPART and boot code written on $WHOLE. The USB stick is no longer needed to start."
exit 0

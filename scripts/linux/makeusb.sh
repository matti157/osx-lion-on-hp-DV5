#!/usr/bin/env bash
# makeusb.sh - build the OS X Lion 10.7.5 installer USB stick for the HP Pavilion dv5-1170el on Linux.
#
# You give it InstallMacOSX.dmg (downloaded from Apple) and pick the stick from a numbered list.
# The stick is ERASED. No other disk is touched. The only downloads are missing programs, from the
# package repositories of your distribution (see dependencies.sh).
# Partitions 1, 2 and 3 are built as ordinary files, then written with dd and read back with O_DIRECT.
# The stick itself is never mounted.
set -euo pipefail
umask 022

# MBR type of the CLOVER partition: ef (OS X does not mount it) or 0c (plain FAT32)
P2_TYPE=${P2_TYPE:-ef}

TESTED_DMG_SHA256=db0b2300de719fa3e4ee132b55afd4e689211ad5332760fe5fe7a30351c9e75c
TESTED_BUILD=11G63
MIN_DEVICE_BYTES=7500000000           # "8 GB" sticks
NEEDED_WORK_MB=11000                  # temporary space for the extraction
NEEDED_IMAGE_MB=7000                  # additional space for --image
P1_START=2048; P2_SIZE=1048576; P3_SIZE=2097152     # sectors: CLOVER 512 MiB, DV5DATA 1 GiB

ROOT=$(CDPATH='' cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)
LIN=$ROOT/scripts/linux
INST=$ROOT/scripts/installer
PKG=$ROOT/postinstall-pkg/dv5-postinstall.pkg
# shellcheck source=clover_files.sh
. "$LIN/clover_files.sh"
# shellcheck source=dependencies.sh
. "$LIN/dependencies.sh"

usage() {
  cat <<USAGE
Make the stick:     sudo $0 --installer /path/to/InstallMacOSX.dmg
Check only:              $0 --installer /path/to/InstallMacOSX.dmg --dry-run
Check a stick:      sudo $0 --verify

  --installer FILE        InstallMacOSX.dmg of OS X Lion, as downloaded from Apple
  --dry-run               check computer, files and stick list; write nothing
  --clover-log            turn the Clover debug log on (reserve, see docs/TROUBLESHOOTING.md):
                          Clover then WRITES to the stick while booting
  --verify                compare a stick (or --image FILE) with the manifest saved when it was made
  --image FILE            build a disk image file instead of writing a stick
  --manifest FILE         where to save / find the manifest (default: ./dv5-stick.manifest)
  --workdir DIR           folder for temporary files, about 12 GB (default: /var/tmp)
  --authorized-keys FILE  put an SSH public key on the stick, for remote help (optional)

Run with sudo, missing programs are installed with apt, pacman or dnf (never in --dry-run).
USAGE
}

die()  { echo >&2; echo "ERROR: $1" >&2; [ $# -gt 1 ] && echo "  -> $2" >&2; exit 1; }
warn() { echo "WARNING: $*" >&2; }
step() { echo; echo "[$1/7] $2"; }

# ---------------------------------------------------------------- arguments
DMG=''; DRY_RUN=0; CLOVER_LOG=0; VERIFY=0; IMAGE=''; MANIFEST=''; WORKBASE=/var/tmp; AUTH_KEYS=''
needarg() { [ $# -ge 2 ] && [ -n "$2" ] || die "$1 needs a value" "see $0 --help"; }
while [ $# -gt 0 ]; do
  case "$1" in
    --installer) needarg "$@"; DMG=$2; shift 2 ;;
    --image) needarg "$@"; IMAGE=$2; shift 2 ;;
    --manifest) needarg "$@"; MANIFEST=$2; shift 2 ;;
    --workdir) needarg "$@"; WORKBASE=$2; shift 2 ;;
    --authorized-keys) needarg "$@"; AUTH_KEYS=$2; shift 2 ;;
    --dry-run) DRY_RUN=1; shift ;;
    --clover-log) CLOVER_LOG=1; shift ;;
    --verify) VERIFY=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) usage >&2; die "unknown option: $1" ;;
  esac
done
USB_CONFIG=clover-installer.plist
if [ $CLOVER_LOG = 1 ]; then
  USB_CONFIG=clover-installer-debug.plist
  echo "WARNING: --clover-log: Clover will write its log to the stick while booting (docs/USB-STICK-CORRUPTION.md)" >&2
fi
case "$P2_TYPE" in ef|0c) ;; *) die "P2_TYPE must be ef or 0c" ;; esac
if [ $VERIFY = 0 ] && [ -z "$DMG" ]; then usage >&2; die "--installer is required"; fi

# give a file created under sudo back to the person who ran the command
own() { if [ -n "${SUDO_UID:-}" ]; then chown "$SUDO_UID:${SUDO_GID:-$SUDO_UID}" "$@"; fi; }

# ---------------------------------------------------------------- cleanup (also on Ctrl-C)
WORK=''; MNT=''; UDEV_RULE=''; STICK_STATE=untouched
cleanup() {
  local rc=$?
  set +e
  trap '' INT TERM HUP
  [ -n "$MNT" ] && mountpoint -q "$MNT" && { umount "$MNT" || umount -l "$MNT"; }
  if [ -n "$UDEV_RULE" ]; then rm -f "$UDEV_RULE"; udevadm control --reload 2>/dev/null; fi
  [ -n "$WORK" ] && rm -rf "$WORK"
  if [ $STICK_STATE = writing ]; then
    echo >&2
    echo "THE STICK IS ONLY PARTLY WRITTEN: do not boot it. Run the same command again." >&2
  fi
  exit $rc
}
trap cleanup EXIT
trap 'echo >&2; echo "Interrupted: cleaning up." >&2; exit 130' INT TERM HUP

# ---------------------------------------------------------------- choosing the stick
DEVICE=''; DEVLINE=''
list_usb() { python3 -B -I "$LIN/stickio.py" list "$MIN_DEVICE_BYTES"; }
choose_device() { # "ERASED" or "checked"
  local list c n=0 i=0 path bytes model serial contents pick
  list=$(list_usb) || die "cannot list the disks"
  if [ -z "$list" ]; then
    return 1
  fi
  local -a cands=()
  while IFS= read -r c; do cands+=("$c"); done <<<"$list"
  n=${#cands[@]}
  echo "    USB disks that can be used:"
  for c in "${cands[@]}"; do
    IFS='|' read -r path bytes model serial contents <<<"$c"
    i=$((i + 1))
    printf '      %d) %-12s %4s GB  %s  (serial %s)\n' "$i" "$path" "$((bytes / 1000000000))" "$model" "$serial"
    printf '         now holds: %s\n' "$contents"
  done
  if [ "$1" = ERASED ]; then echo "    EVERYTHING on the disk you choose is destroyed. There is no second question."; fi
  while true; do
    read -r -p "    Number of the disk (Enter = cancel): " pick || { echo; pick=''; }
    [ -n "$pick" ] || { echo "Cancelled. Nothing was written."; exit 0; }
    if [[ "$pick" =~ ^[0-9]{1,3}$ ]] && [ "$((10#$pick))" -ge 1 ] && [ "$((10#$pick))" -le "$n" ]; then break; fi
    echo "    '$pick' is not in the list: type a number from 1 to $n."
  done
  DEVLINE=${cands[$((10#$pick - 1))]}
  DEVICE=${DEVLINE%%|*}
}
# the stick must still be the same one right before it is written
recheck_device() {
  local now
  now=$(list_usb | awk -F'|' -v d="$DEVICE" '$1 == d { print $1 "|" $2 "|" $3 "|" $4 }')
  [ -n "$now" ] && [ "$now" = "$(echo "$DEVLINE" | cut -d'|' -f1-4)" ] ||
    die "$DEVICE is no longer the disk you chose" "unplug other USB disks and run the command again"
}

# ================================================================ --verify
if [ $VERIFY = 1 ]; then
  [ -n "$IMAGE" ] || [ "$(id -u)" = 0 ] || die "reading a stick needs root" "sudo $0 --verify"
  check_tools
  MANIFEST=${MANIFEST:-${IMAGE:+$IMAGE.manifest}}; MANIFEST=${MANIFEST:-dv5-stick.manifest}
  [ -f "$MANIFEST" ] || die "manifest not found: $MANIFEST" "it is saved when the stick is made; give it with --manifest FILE"
  if [ -n "$IMAGE" ]; then
    [ -f "$IMAGE" ] || die "image not found: $IMAGE"
    TARGET=$IMAGE
  else
    choose_device checked || die "no USB disk of 8 GB or more found" "plug in the stick and run again"
    TARGET=$DEVICE
  fi
  echo "Comparing $TARGET with $MANIFEST (read only)"
  rc=0; python3 -B -I "$LIN/stickio.py" verify "$TARGET" "$MANIFEST" || rc=$?
  case $rc in
    0) echo "RESULT: identical to what was written." ;;
    3) echo "RESULT: the boot partition is intact. Partitions 1 or 3 changed: normal after the stick has been booted." ;;
    1) echo "RESULT: the boot area CHANGED. Make the stick again before using it (docs/USB-STICK-CORRUPTION.md)." ;;
  esac
  exit $rc
fi

# ================================================================ build
step 1 "Checking this computer and your files"
[ -f "$DMG" ] || die "file not found: $DMG" "download InstallMacOSX.dmg from Apple and give its full path"
[ $DRY_RUN = 1 ] || [ "$(id -u)" = 0 ] || die "root is needed to build and write" "run: sudo $0 --installer '$DMG'   (or add --dry-run)"
check_kernel
check_tools
DMG=$(readlink -f -- "$DMG")
[ -z "$AUTH_KEYS" ] || { [ -f "$AUTH_KEYS" ] || die "file not found: $AUTH_KEYS"; AUTH_KEYS=$(readlink -f -- "$AUTH_KEYS"); }
[ -f "$PKG" ] || die "missing $PKG" "download the repository again"
verify_repo_files || die "the repository is incomplete or modified" "download it again"
if [ -n "$IMAGE" ]; then
  IMAGE=$(readlink -m -- "$IMAGE")
  case "$IMAGE" in /dev/*) die "--image takes a normal file, not a device" ;; esac
  [ ! -e "$IMAGE" ] || [ -f "$IMAGE" ] || die "$IMAGE exists and is not a normal file"
  [ -d "$(dirname -- "$IMAGE")" ] || die "folder not found: $(dirname -- "$IMAGE")"
  MANIFEST=${MANIFEST:-$IMAGE.manifest}
fi
MANIFEST=$(readlink -m -- "${MANIFEST:-dv5-stick.manifest}")
[ -d "$(dirname -- "$MANIFEST")" ] || die "folder not found: $(dirname -- "$MANIFEST")"

[ -d "$WORKBASE" ] || die "folder not found: $WORKBASE" "create it or choose another with --workdir"
free_mb() { df -Pm -- "$1" | awk 'NR == 2 { print $4 }'; }
need_mb=$NEEDED_WORK_MB
if [ -n "$IMAGE" ] && [ "$(stat -c %d -- "$WORKBASE")" = "$(stat -c %d -- "$(dirname -- "$IMAGE")")" ]; then
  need_mb=$((need_mb + NEEDED_IMAGE_MB))
elif [ -n "$IMAGE" ]; then
  [ "$(free_mb "$(dirname -- "$IMAGE")")" -ge $NEEDED_IMAGE_MB ] || die "not enough space for the image in $(dirname -- "$IMAGE")" "free $NEEDED_IMAGE_MB MB"
fi
[ "$(free_mb "$WORKBASE")" -ge $need_mb ] ||
  die "not enough free space in $WORKBASE: $(free_mb "$WORKBASE") MB, $need_mb MB needed" "choose a bigger disk with --workdir DIR"
echo "    temporary space: $(free_mb "$WORKBASE") MB free in $WORKBASE ($need_mb MB needed)"
echo "    computing the SHA-256 of $(basename -- "$DMG") (up to a minute)"
DMG_SHA=$(sha256sum -- "$DMG" | cut -d' ' -f1)
if [ "$DMG_SHA" = $TESTED_DMG_SHA256 ]; then
  echo "    same file as the tested one"
else
  warn "this is not the tested InstallMacOSX.dmg; it is accepted only if it contains build $TESTED_BUILD"
fi

step 2 "Choosing the USB stick"
if [ -n "$IMAGE" ]; then
  echo "    not needed: building the image $IMAGE"
elif [ $DRY_RUN = 1 ]; then
  if choose_device checked; then
    echo "    you chose $DEVICE. Dry run: it will not be touched."
  else
    echo "    no USB disk of 8 GB or more is plugged in"
  fi
else
  choose_device ERASED || die "no USB disk of 8 GB or more found" "plug in the stick and run the command again"
fi

if [ $DRY_RUN = 1 ]; then
  echo
  echo "Dry run finished: programs, repository files, installer and free space are fine. Nothing was written."
  echo "(The Lion build inside the installer is only read during a real run.)"
  exit 0
fi

WORK=$(mktemp -d "$(readlink -f -- "$WORKBASE")/dv5-makeusb.XXXXXX")
MNT=$WORK/mnt; mkdir "$MNT"

step 3 "Extracting the installer from InstallMacOSX.dmg (several minutes)"
extract() { # archive destination pattern...
  local a=$1 d=$2; shift 2
  "$SZ" x -y -bso0 -bsp1 "-o$d" "$a" "$@" || die "cannot extract from $(basename -- "$a")" "the download may be damaged: download it again"
}
largest_hfs() { find "$1" -maxdepth 2 -type f -name '*.hfs' -printf '%s %p\n' | sort -rn | head -1 | cut -d' ' -f2-; }
echo "    1/3 opening the disk image"
extract "$DMG" "$WORK/a" -tdmg
HFS=$(largest_hfs "$WORK/a"); [ -n "$HFS" ] || die "no HFS volume inside $(basename -- "$DMG")" "is this Apple's InstallMacOSX.dmg?"
extract "$HFS" "$WORK/b" -r 'InstallMacOSX.pkg'
rm -rf "$WORK/a"
XPKG=$(find "$WORK/b" -type f -name 'InstallMacOSX.pkg' | head -1); [ -n "$XPKG" ] || die "InstallMacOSX.pkg not found: is this the Lion installer?"
echo "    2/3 extracting InstallESD.dmg"
python3 -B -I "$LIN/xar_extract.py" "$XPKG" "$WORK/c" InstallMacOSX.pkg/InstallESD.dmg || die "extraction of InstallESD.dmg failed"
rm -rf "$WORK/b"
echo "    3/3 extracting the install volume"
extract "$WORK/c/InstallESD.dmg" "$WORK/d" -tdmg
rm -rf "$WORK/c"
HFS=$(largest_hfs "$WORK/d"); [ -n "$HFS" ] || die "no HFS volume inside InstallESD.dmg"
P1=$WORK/p1.img; mv "$HFS" "$P1"; rm -rf "$WORK/d"

step 4 "Partition 1: the installer, plus the dv5 post-install package"
LEN=$(stat -c %s "$P1"); [ $((LEN % 512)) = 0 ] || die "unexpected size of the install volume"
[ "$(dd if="$P1" bs=1 skip=1024 count=2 status=none)" = 'H+' ] || die "the extracted volume is not HFS+"
ATTR=$(dd if="$P1" bs=1 skip=1028 count=4 status=none | od -An -tu1 | awk '{ print $3 }')
[ $((ATTR / 32 % 2)) = 0 ] || die "the install volume is journaled and cannot be modified safely"
mount -t hfsplus -o loop,rw "$P1" "$MNT" || die "cannot mount the install volume" "is the hfsplus kernel module available?"
BUILD=$(python3 -B -I -c 'import plistlib,sys; print(plistlib.load(open(sys.argv[1],"rb"))["ProductBuildVersion"])' \
  "$MNT/System/Library/CoreServices/SystemVersion.plist") || die "cannot read the OS X version of the installer"
[ "$BUILD" = $TESTED_BUILD ] || die "this installer is build $BUILD; only $TESTED_BUILD (10.7.5) is supported" "download the installer from the link in the README"
echo "    OS X 10.7.5, build $BUILD"
cp "$PKG" "$MNT/Packages/dv5-postinstall.pkg"
python3 -B -I -c 'import plistlib,sys
d = "/System/Installation/Packages/"
plistlib.dump([d + "OSInstall.mpkg", d + "OSInstall.mpkg", d + "dv5-postinstall.pkg"], open(sys.argv[1], "wb"))' "$MNT/Packages/OSInstall.collection"
chmod 644 "$MNT/Packages/dv5-postinstall.pkg" "$MNT/Packages/OSInstall.collection"
umount "$MNT"
mount -t hfsplus -o loop,ro "$P1" "$MNT"
cmp -s "$PKG" "$MNT/Packages/dv5-postinstall.pkg" || die "the post-install package was not stored correctly"
umount "$MNT"

step 5 "Partitions 2 (CLOVER, the boot loader) and 3 (DV5DATA, drivers and scripts)"
export MTOOLS_SKIP_CHECK=1
P1_SIZE=$((LEN / 512))
P2_START=$(( (P1_START + P1_SIZE + 2047) / 2048 * 2048 ))
P3_START=$((P2_START + P2_SIZE))
TOTAL=$((P3_START + P3_SIZE))
extract_clover "$WORK/clover" || die "the Clover archive is damaged"

no_index() { # IMAGE: keep OS X from creating its own folders on the partition
  mmd -i "$1" ::.fseventsd ::.Trashes
  : > "$WORK/empty"
  mcopy -i "$1" "$WORK/empty" ::.fseventsd/no_log
  mcopy -i "$1" "$WORK/empty" ::.metadata_never_index
}

P2=$WORK/p2.img; truncate -s $((P2_SIZE * 512)) "$P2"
# The data area must start on a 64 KiB boundary of the stick (docs/USB-STICK-CORRUPTION.md).
# The size of the FATs depends on the reserved sectors, so format, measure and correct.
le() { od -An -tu"$3" -j"$2" -N"$3" "$1" | tr -d ' '; }      # FILE OFFSET BYTES (little-endian host)
RESERVED=128
for _ in 1 2 3 4; do
  mkfs.fat -F 32 -s 8 -S 512 -R "$RESERVED" -h "$P2_START" -i 4C494F4E -n CLOVER "$P2" >/dev/null
  RSVD=$(le "$P2" 14 2); NFATS=$(le "$P2" 16 1); FATSZ=$(le "$P2" 36 4)
  OFF=$(( (P2_START + RSVD + NFATS * FATSZ) % 128 ))
  [ $OFF = 0 ] && break
  RESERVED=$((RSVD + 128 - OFF))
done
[ $OFF = 0 ] || die "cannot align the data area of the CLOVER partition" "please report this"
mcopy -i "$P2" "$CV/Bootloaders/x64/boot6" ::boot          # first file, so that it is contiguous
S=$WORK/p2s; E=$S/EFI/CLOVER
mkdir -p "$E/ACPI/patched" "$E/kexts/10.7" "$E/kexts/Other"
cp "$CV/EFI/CLOVER/CLOVERX64.efi" "$E/"
copy_drivers "$E"
cp "$ROOT/config/$USB_CONFIG" "$E/config.plist"
cp "$ROOT/config/clover-installer-debug.plist" "$E/config-debug.plist"   # Clover menu: Options, Configs
cp "$ROOT/acpi/$DSDT_NAME" "$E/ACPI/patched/"
copy_kexts "$E/kexts/Other" FakeSMC VoodooPS2Controller AppleRTL8169Ethernet
mkdir "$E/misc"
mcopy -i "$P2" -s "$S/EFI" ::
no_index "$P2"
python3 -B -I "$LIN/fat_boot.py" write-pbr "$P2" "$CV/BootSectors/boot1f32" "$P2_START" >/dev/null
python3 -B -I "$LIN/fat_boot.py" check-contiguous "$P2" >/dev/null
fsck.vfat -n "$P2" >/dev/null || die "file-system errors on the CLOVER partition"
echo "    CLOVER ready (Clover r5176, debug log $([ $CLOVER_LOG = 1 ] && echo ON || echo off), type $P2_TYPE, data area at sector $((P2_START + RSVD + NFATS * FATSZ)))"

P3=$WORK/p3.img; truncate -s $((P3_SIZE * 512)) "$P3"
mkfs.fat -F 32 -h "$P3_START" -i 4C494F4F -n DV5DATA "$P3" >/dev/null
D=$WORK/p3s; mkdir -p "$D/scripts"
copy_kexts "$D/kexts" ACPIBatteryManager ACPISensors AppleRTL8169Ethernet CPUSensors FakeSMC GPUSensors \
  JMicronSDHC VoodooHDA VoodooPS2Controller WiFiHpDV5Intel5XXXWithButton
assemble_internal "$D/CLOVER-INTERNAL"
cp "$INST/installclover.sh" "$INST/nobtsetup.sh" "$INST/startsshinstaller.sh" "$INST/atapi-lion-patch.sh" "$D/scripts/"
cp "$PKG" "$D/"
if [ -n "$AUTH_KEYS" ]; then mkdir "$D/dv5-ssh"; cp "$AUTH_KEYS" "$D/dv5-ssh/authorized_keys"; fi
cat > "$D/README.txt" <<'INFO'
DV5DATA - extra files for the HP dv5 OS X Lion installer. Guide: docs/INSTALL.md of the project.
You normally need nothing here: the installer runs dv5-postinstall.pkg by itself.
If the laptop does not start without the stick, in the installer Terminal:
    bash /Volumes/DV5DATA/scripts/installclover.sh "/Volumes/Macintosh HD"
INFO
cat > "$D/BUILD-INFO.txt" <<INFO
Built by makeusb.sh on $(date -u +%Y-%m-%dT%H:%M:%SZ) (UTC)
InstallMacOSX.dmg SHA-256:  $DMG_SHA
Install volume:             OS X 10.7.5 ($BUILD), $LEN bytes before adding the package
Clover:                     r5176, debug log $CLOVER_LOG, partition 2 type $P2_TYPE
dv5-postinstall.pkg:        $(sha256sum "$PKG" | cut -d' ' -f1)
DSDT:                       $DSDT_SHA256
INFO
mcopy -i "$P3" -s "$D"/* ::
no_index "$P3"
fsck.vfat -n "$P3" >/dev/null || die "file-system errors on the DV5DATA partition"
rm -rf "$S" "$D"
echo "    DV5DATA ready"

# partition table: built on a sparse file, then only its first MiB is used
LAYOUT=$WORK/layout.img; truncate -s $((TOTAL * 512)) "$LAYOUT"
sfdisk --quiet --no-reread "$LAYOUT" >/dev/null <<SFDISK
label: dos
unit: sectors

start=$P1_START, size=$P1_SIZE, type=af
start=$P2_START, size=$P2_SIZE, type=$P2_TYPE, bootable
start=$P3_START, size=$P3_SIZE, type=c
SFDISK
dd if="$WORK/clover/CloverV2/BootSectors/boot0af" of="$LAYOUT" bs=440 count=1 conv=notrunc status=none
# the dv5 BIOS does not boot the stick with the 64 x 32 CHS values that sfdisk writes
python3 -B -I "$LIN/fat_boot.py" fix-mbr-chs "$LAYOUT" >/dev/null
HEAD=$WORK/head.img; dd if="$LAYOUT" of="$HEAD" bs=1M count=1 status=none; rm -f "$LAYOUT"
PARTS=("$P1:$P1_START" "$P2:$P2_START" "$P3:$P3_START")
echo "    recording checksums"
python3 -B -I "$LIN/stickio.py" manifest "$WORK/manifest" "$HEAD" "${PARTS[@]}"

save_manifest() { cp "$WORK/manifest" "$MANIFEST"; chmod 644 "$MANIFEST"; own "$MANIFEST"; }

if [ -n "$IMAGE" ]; then
  step 6 "Writing the image file"
  rm -f "$IMAGE"; truncate -s $((TOTAL * 512)) "$IMAGE"
  dd if="$HEAD" of="$IMAGE" bs=1M conv=notrunc status=none
  for p in "${PARTS[@]}"; do
    dd if="${p%:*}" of="$IMAGE" bs=4M oflag=seek_bytes seek=$((${p##*:} * 512)) conv=notrunc,sparse status=progress
    rm -f "${p%:*}"
  done
  save_manifest; own "$IMAGE"
  step 7 "Reading back"
  python3 -B -I "$LIN/stickio.py" verify "$IMAGE" "$MANIFEST" || die "the image does not match what was built"
  echo
  echo "Done: $IMAGE ($((TOTAL * 512)) bytes), manifest $MANIFEST"
  exit 0
fi

step 6 "Writing the stick ($DEVICE). Do not unplug it."
[ "$(blockdev --getsize64 "$DEVICE")" -ge $((TOTAL * 512)) ] || die "the stick is too small" "use an 8 GB or larger stick"
recheck_device
for p in $(lsblk -lnpo NAME "$DEVICE" | tail -n +2); do
  while findmnt -rn -S "$p" >/dev/null 2>&1; do umount "$p" || die "cannot unmount $p" "close the programs that use the stick"; done
done
save_manifest
# ask the desktop not to mount the new partitions while we work
SERIAL=$(echo "$DEVLINE" | cut -d'|' -f4)
if [[ "$SERIAL" =~ ^[A-Za-z0-9_.-]+$ ]] && [ "$SERIAL" != unknown ] && [ -d /run/udev ]; then
  mkdir -p /run/udev/rules.d
  UDEV_RULE=/run/udev/rules.d/90-dv5-makeusb.rules
  echo "SUBSYSTEM==\"block\", ENV{ID_SERIAL_SHORT}==\"$SERIAL\", ENV{UDISKS_IGNORE}=\"1\"" > "$UDEV_RULE"
  udevadm control --reload 2>/dev/null || true
fi
STICK_STATE=writing
rc=0; python3 -B -I "$LIN/stickio.py" write "$DEVICE" "$HEAD" "${PARTS[@]}" --manifest "$WORK/manifest" || rc=$?
[ $rc = 130 ] && exit 130
[ $rc = 0 ] || die "writing or reading back the stick failed" "try again; if it repeats, use another stick or USB port"
STICK_STATE=written

step 7 "Finished"
udevadm settle 2>/dev/null || true
sleep 2
for p in $(lsblk -lnpo NAME "$DEVICE" | tail -n +2); do umount "$p" 2>/dev/null && warn "$p had been mounted automatically; check with --verify"; done
sync
cat <<DONE

THE STICK IS READY. It was written and read back without differences.

What to do now:
  1. Unplug it. Do not open it on this computer.
  2. On the dv5 plug it into a USB port on the RIGHT side and start from it (F9).
  3. Follow docs/INSTALL.md. Remove the stick when the installation is finished.

To check the stick later:  sudo $0 --verify --manifest '$MANIFEST'
DONE

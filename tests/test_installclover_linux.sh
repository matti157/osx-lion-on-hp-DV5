#!/usr/bin/env bash
# test_installclover_linux.sh - run installclover.sh against GPT disk images on loop devices,
# with stand-ins for the OS X tools. Needs root (loop, mount), sfdisk, dosfstools, unzip, python3.
#   sudo tests/test_installclover_linux.sh [/path/to/another/bash]     (e.g. a bash 3.2 build)
# It only touches image files that it creates in a temporary folder.
set -u
ROOT=$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)
SH=${1:-bash}
[ "$(id -u)" = 0 ] || { echo "run with sudo"; exit 2; }
# shellcheck source=../scripts/linux/clover_files.sh
. "$ROOT/scripts/linux/clover_files.sh"
T=$(mktemp -d /var/tmp/dv5-test.XXXXXX)
LOOP=''
cleanup() {
    for m in $(awk -v t="$T" 'index($2, t) == 1 { print $2 }' /proc/mounts); do umount "$m"; done
    [ -n "$LOOP" ] && losetup -d "$LOOP"
    rm -rf "$T"
}
trap cleanup EXIT
FAILS=0
ok()  { echo "ok    $1"; }
bad() { echo "FAIL  $1"; FAILS=$((FAILS + 1)); [ -f "$T/out" ] && sed 's/^/      /' "$T/out"; }
check() { local msg=$1; shift; if "$@" >/dev/null 2>&1; then ok "$msg"; else bad "$msg"; fi; }

mkdir -p "$T/bin" "$T/dev" "$T/vol/System/Library/CoreServices" "$T/src"
for t in diskutil PlistBuddy md5 newfs_msdos mount_msdos fdisk gpt; do
    cp "$ROOT/tests/mock/mocktool.py" "$T/bin/$t"; chmod 755 "$T/bin/$t"
done
extract_clover "$T/clover" || exit 1
assemble_internal "$T/src"

make_disk() { # fresh GPT image: s1 EFI (200 MiB), s2 HFS
    [ -n "$LOOP" ] && losetup -d "$LOOP"
    rm -f "$T/disk.img"; truncate -s 400M "$T/disk.img"
    printf 'label: gpt\nfirst-lba: 34\nstart=40, size=409600, type=C12A7328-F81F-11D2-BA4B-00A0C93EC93B\nstart=411648, size=300000, type=48465300-0000-11AA-AA11-00306543ECAC\n' |
        sfdisk --quiet "$T/disk.img" >/dev/null
    # disk signature, so that keeping bytes 440..509 is a real test
    printf '\x11\x22\x33\x44' | dd of="$T/disk.img" bs=1 seek=440 conv=notrunc status=none
    LOOP=$(losetup -fP --show "$T/disk.img")
    local i; for i in 1 2 3 4 5; do [ -b "${LOOP}p1" ] && [ -b "${LOOP}p2" ] && break; sleep 1; done
    # never go on without real partition nodes: writing to a missing one would create a file in /dev
    [ -b "${LOOP}p1" ] && [ -b "${LOOP}p2" ] || { echo "partition nodes of $LOOP did not appear"; exit 1; }
    ln -sfn "$LOOP" "$T/dev/disk9"; ln -sfn "$LOOP" "$T/dev/rdisk9"
    for i in 1 2; do ln -sfn "${LOOP}p$i" "$T/dev/disk9s$i"; ln -sfn "${LOOP}p$i" "$T/dev/rdisk9s$i"; done
    rm -rf "$T/vol/usr"
}
run() { # [VAR=value...] -- [options]
    local -a env=()
    while [ "$1" != -- ]; do env+=("$1"); shift; done; shift
    env PATH="$T/bin:$PATH" DV5_TEST=1 DV5_DEVDIR="$T/dev" MOCK_VOLUME="$T/vol" "${env[@]}" \
        "$SH" "$ROOT/scripts/installer/installclover.sh" --source "$T/src" "$@" "$T/vol" > "$T/out" 2>&1
}
digest() { sync; blockdev --flushbufs "$LOOP"; dd if="$LOOP" bs=4M status=none | sha256sum; }
sector() { dd if="$1" bs=512 count=1 status=none | dd bs=1 skip="$2" count="$3" status=none | od -An -tx1 | tr -d ' \n'; }
filebytes() { dd if="$1" bs=1 skip="$2" count="$3" status=none | od -An -tx1 | tr -d ' \n'; }

echo "== shell under test: $($SH --version | head -1)"

echo "== blank EFI partition"
make_disk
before=$(sector "$LOOP" 440 72)
if run -- ; then ok "install succeeds"; else bad "install succeeds"; fi
check "MBR code is boot0af" [ "$(sector "$LOOP" 0 440)" = "$(filebytes "$T/src/BootSectors/boot0af" 0 440)" ]
check "disk signature and partition table unchanged" [ "$(sector "$LOOP" 440 72)" = "$before" ]
check "PBR jump is boot1f32" [ "$(sector "${LOOP}p1" 0 3)" = "$(filebytes "$T/src/BootSectors/boot1f32" 0 3)" ]
check "PBR code is boot1f32" [ "$(sector "${LOOP}p1" 90 422)" = "$(filebytes "$T/src/BootSectors/boot1f32" 90 422)" ]
check "BPB hidden sectors = 40" [ "$(sector "${LOOP}p1" 28 4)" = 28000000 ]
check "BPB says FAT32" [ "$(sector "${LOOP}p1" 82 8)" = 4641543332202020 ]
check "file system is clean" fsck.vfat -n "${LOOP}p1"
mkdir -p "$T/m"; mount -o ro "${LOOP}p1" "$T/m"
check "every file matches the manifest" sh -c "cd '$T/m' && grep -v BootSectors '$T/src/MANIFEST' | sed 's/ /  /' | md5sum -c --quiet"
check "no log folder missing" [ -d "$T/m/EFI/CLOVER/misc" ]
umount "$T/m"
check "backup of sector 0 saved" sh -c "ls '$T'/vol/usr/local/share/hp-dv5/boot-backup/*/mbr.bin"

echo "== second run: idempotent, other files kept"
mount "${LOOP}p1" "$T/m"; mkdir -p "$T/m/EFI/OTHER"; echo mine > "$T/m/EFI/OTHER/keep.txt"; echo old > "$T/m/EFI/CLOVER/old.txt"; echo old > "$T/m/EFI/CLOVER/drivers/BIOS/OsxFatBinaryDrv.efi"; umount "$T/m"
sleep 1
if run -- ; then ok "second run succeeds"; else bad "second run succeeds"; fi
mount -o ro "${LOOP}p1" "$T/m"
check "foreign file kept" grep -qx mine "$T/m/EFI/OTHER/keep.txt"
check "old Clover replaced" [ ! -e "$T/m/EFI/CLOVER/old.txt" ]
check "old OsxFatBinaryDrv.efi removed" [ ! -e "$T/m/EFI/CLOVER/drivers/BIOS/OsxFatBinaryDrv.efi" ]
check "other drivers installed" [ -f "$T/m/EFI/CLOVER/drivers/BIOS/HfsPlusLegacy.efi" ]
umount "$T/m"
check "old Clover saved in the backup" sh -c "ls '$T'/vol/usr/local/share/hp-dv5/boot-backup/*/previous-CLOVER/old.txt"

echo "== --check writes nothing"
make_disk; h=$(digest)
if run -- --check; then ok "check passes"; else bad "check passes"; fi
check "disk unchanged" [ "$(digest)" = "$h" ]

refused() { # description, then run arguments
    local msg=$1; shift
    local h rc; h=$(digest); run "$@"; rc=$?
    if [ $rc = 2 ] && [ "$(digest)" = "$h" ]; then ok "refused, disk unchanged: $msg"; else bad "refused: $msg (rc=$rc)"; fi
}
echo "== refusals"
refused "USB disk" MOCK_BUS=USB --
refused "disk image without --allow-disk-image" "MOCK_BUS=Disk Image" --
refused "not internal" MOCK_INTERNAL=0 --
refused "ejectable" MOCK_EJECT=1 --
refused "MBR partition scheme" MOCK_SCHEME=FDisk_partition_scheme --
refused "no EFI partition" MOCK_EFI_CONTENT=Apple_HFS --
refused "USB disk even with --allow-disk-image" MOCK_BUS=USB -- --allow-disk-image
printf 'H+' | dd of="${LOOP}p1" bs=1 seek=1024 conv=notrunc status=none
refused "HFS+ on the EFI partition" X=1 --
make_disk; mkfs.fat -F 16 -s 8 "${LOOP}p1" >/dev/null
refused "FAT16 on the EFI partition" X=1 --
make_disk; echo tampered >> "$T/src/EFI/CLOVER/config.plist"
refused "Clover file changed" X=1 --
cp "$ROOT/config/clover-internal.plist" "$T/src/EFI/CLOVER/config.plist"

echo "== fdisk fails: direct write"
make_disk; before=$(sector "$LOOP" 440 72)
if run MOCK_FDISK=fail -- ; then ok "install succeeds"; else bad "install succeeds"; fi
check "MBR code is boot0af" [ "$(sector "$LOOP" 0 440)" = "$(filebytes "$T/src/BootSectors/boot0af" 0 440)" ]
check "partition table unchanged" [ "$(sector "$LOOP" 440 72)" = "$before" ]

echo "== disk image with --allow-disk-image"
make_disk
if run "MOCK_BUS=Disk Image" MOCK_INTERNAL=0 MOCK_EJECT=1 -- --allow-disk-image; then ok "install succeeds"; else bad "install succeeds"; fi

echo
if [ $FAILS = 0 ]; then echo "ALL TESTS PASSED"; else echo "$FAILS FAILED"; fi
exit $((FAILS > 0))

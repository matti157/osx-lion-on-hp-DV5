#!/bin/bash
# test_installclover_mac.sh - run installclover.sh on a real Mac OS X Lion, against a scratch disk
# image made with hdiutil. It never touches a physical disk: the script checks that the device it
# partitions is the disk image it has just attached.
#     sudo bash tests/test_installclover_mac.sh [folder with the Clover files]
# The default folder is /usr/local/share/hp-dv5/clover-internal (installed by dv5-postinstall.pkg);
# DV5DATA/CLOVER-INTERNAL works too. Without the repository, copy this file next to installclover.sh.
export LC_ALL=C
PATH="$PATH:/bin:/sbin:/usr/bin:/usr/sbin:/usr/libexec"
[ "$EUID" = 0 ] || { echo "run with sudo"; exit 2; }
SELF="$0"; case "$SELF" in */*) HERE="${SELF%/*}" ;; *) HERE="." ;; esac
INSTALL="$HERE/../scripts/installer/installclover.sh"
[ -f "$INSTALL" ] || INSTALL="$HERE/installclover.sh"
[ -f "$INSTALL" ] || INSTALL=/usr/local/share/hp-dv5/installclover.sh
SOURCE="${1:-/usr/local/share/hp-dv5/clover-internal}"
[ -f "$SOURCE/MANIFEST" ] || { echo "Clover files not found: $SOURCE"; exit 2; }
T="/tmp/dv5-test.$$"; mkdir -p "$T" || exit 2
NAME="DV5TEST$$"; V="/Volumes/$NAME"; DISK=""
cleanup() { [ -n "$DISK" ] && hdiutil detach "/dev/$DISK" >/dev/null 2>&1; rm -rf "$T"; }
trap cleanup EXIT
FAILS=0
ok() { echo "ok    $1"; }; bad() { echo "FAIL  $1"; FAILS=$((FAILS + 1)); }

hdiutil create -size 4g -type SPARSE -layout NONE "$T/disk" >/dev/null || exit 2
DISK="$(hdiutil attach -nomount "$T/disk.sparseimage" | awk 'NR == 1 { print $1 }')"; DISK="${DISK#/dev/}"
case "$DISK" in disk[0-9]|disk[0-9][0-9]) ;; *) echo "unexpected device '$DISK'"; DISK=""; exit 2 ;; esac
diskutil info "$DISK" | grep -q "Protocol: *Disk Image" || { echo "$DISK is not a disk image: stopping"; exit 2; }
diskutil partitionDisk "$DISK" GPT JHFS+ "$NAME" 100% >/dev/null || { echo "partitionDisk failed"; exit 2; }
diskutil list "$DISK"
diskutil list "$DISK" | grep -q " EFI " || { echo "no EFI partition was created on the image"; exit 2; }
mkdir -p "$V/System/Library/CoreServices"

sector() { dd if="/dev/r$1" bs=512 count=1 2>/dev/null | dd bs=1 skip="$2" count="$3" 2>/dev/null | md5 -q; }
filepart() { dd if="$1" bs=1 skip="$2" count="$3" 2>/dev/null | md5 -q; }
table="$(sector "$DISK" 440 72)"

bash "$INSTALL" --source "$SOURCE" "$V" >"$T/out" 2>&1
[ $? = 2 ] && [ "$(sector "$DISK" 440 72)" = "$table" ] && ok "refused without --allow-disk-image" || { bad "refused without --allow-disk-image"; cat "$T/out"; }
for run in first second; do
    if bash "$INSTALL" --allow-disk-image --source "$SOURCE" "$V"; then ok "$run run"; else bad "$run run"; fi
done
[ "$(sector "$DISK" 0 440)" = "$(filepart "$SOURCE/BootSectors/boot0af" 0 440)" ] && ok "MBR code is boot0af" || bad "MBR code is boot0af"
[ "$(sector "$DISK" 440 72)" = "$table" ] && ok "partition table unchanged" || bad "partition table unchanged"
[ "$(sector "${DISK}s1" 90 422)" = "$(filepart "$SOURCE/BootSectors/boot1f32" 90 422)" ] && ok "EFI boot code is boot1f32" || bad "EFI boot code is boot1f32"
fsck_msdos -n "/dev/r${DISK}s1" >/dev/null 2>&1 && ok "EFI file system is clean" || bad "EFI file system is clean"
echo
[ $FAILS = 0 ] && echo "ALL TESTS PASSED" || echo "$FAILS FAILED"
exit $((FAILS > 0))

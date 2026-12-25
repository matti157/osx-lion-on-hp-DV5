#!/bin/bash
# buildpkg.sh - build dv5-postinstall.pkg (flat package) on Linux.
# Needs: bash, GNU cpio, GNU coreutils, gzip, unzip, python3, and mkbom from bomutils (https://github.com/hogliux/bomutils).
# The payload is assembled from the repository: kexts/, scripts/installer/, config/, acpi/ and the Clover files.
#   MKBOM=/path/to/mkbom ./buildpkg.sh        (default: mkbom from PATH)
set -euo pipefail
umask 022
HERE="$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)"
ROOT="$(CDPATH='' cd -- "$HERE/.." && pwd)"
# shellcheck source=../scripts/linux/clover_files.sh
. "$ROOT/scripts/linux/clover_files.sh"
MKBOM="${MKBOM:-mkbom}"
OUT="${1:-$HERE/dv5-postinstall.pkg}"
ID=org.osx-lion-on-hp-dv5.postinstall
VERSION=1.6
W="$(mktemp -d)"; trap 'rm -rf "$W"' EXIT

verify_repo_files
cp -a "$HERE/src/scripts" "$W/scripts"
SHARE="$W/payload/usr/local/share/hp-dv5"
mkdir -p "$SHARE/kexts"
# one md5 manifest per kext, checked by postinstall before the kext is moved into place
KEXTS="$(sed -n 's/^KEXTS="\(.*\)"$/\1/p' "$W/scripts/postinstall")"
[ -n "$KEXTS" ] || { echo "no KEXTS list in postinstall" >&2; exit 1; }
for k in $KEXTS; do
    copy_kexts "$SHARE/kexts" "$k"
    [ -f "$SHARE/kexts/$k.kext/Contents/Info.plist" ] || { echo "missing kext: $k" >&2; exit 1; }
    [ -z "$(find "$SHARE/kexts/$k.kext" -type l)" ] || { echo "symlink inside $k.kext" >&2; exit 1; }
    ( cd "$SHARE/kexts/$k.kext" && find . -type f | LC_ALL=C sort | while read -r f; do
        printf '%s %s\n' "$(md5sum < "$f" | cut -d' ' -f1)" "${f#./}"; done ) > "$SHARE/kexts/$k.md5"
done
cp "$ROOT/scripts/installer/installclover.sh" "$ROOT/scripts/installer/nobtsetup.sh" \
   "$ROOT/scripts/installer/atapi-lion-patch.sh" "$SHARE/"
extract_clover "$W/clover"
assemble_internal "$SHARE/clover-internal"
# fixed permissions, independent of the checkout (Bom and Payload record them)
find "$W/payload" "$W/scripts" -type d -exec chmod 755 {} +
find "$W/payload" "$W/scripts" -type f -exec chmod 644 {} +
find "$W/payload" -type f \( -path '*/Contents/MacOS/*' -o -name '*.sh' \) -exec chmod 755 {} +
chmod 755 "$W/scripts/postinstall"
# fixed timestamps -> reproducible output
find "$W/payload" "$W/scripts" -exec touch -h -d '2026-12-24 00:00:00 UTC' {} +

# Bom (root:wheel = 0:0)
"$MKBOM" -u 0 -g 0 "$W/payload" "$W/Bom"

# Payload and Scripts: gzip'd odc cpio, owner 0:0
( cd "$W/payload" && find . | LC_ALL=C sort | cpio -o --format odc --owner 0:0 --reproducible --quiet ) | gzip -9n > "$W/Payload"
( cd "$W/scripts" && find . | LC_ALL=C sort | cpio -o --format odc --owner 0:0 --reproducible --quiet ) | gzip -9n > "$W/Scripts"

NFILES=$(find "$W/payload" | wc -l)
KB=$(find "$W/payload" -type f -exec cat {} + | wc -c)
KB=$(( (KB + 1023) / 1024 ))
cat > "$W/PackageInfo" <<XML
<?xml version="1.0" encoding="utf-8"?>
<pkg-info format-version="2" identifier="$ID" version="$VERSION" install-location="/" auth="root">
    <payload numberOfFiles="$NFILES" installKBytes="$KB"/>
    <scripts>
        <postinstall file="./postinstall"/>
    </scripts>
</pkg-info>
XML

python3 -I "$HERE/make_xar.py" "$OUT" "$W/PackageInfo" "$W/Bom" "$W/Payload" "$W/Scripts"
echo "built $OUT"; sha256sum "$OUT"

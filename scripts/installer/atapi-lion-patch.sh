#!/bin/bash
# atapi-lion-patch.sh - HP dv5: make the Optiarc AD-7561S DVD drive appear on OS X 10.7.5.
#
# The drive (fw AH03) answers IDENTIFY PACKET DEVICE with a block whose checksum is not zero,
# and IOAHCISerialATAPI 2.0.3 then drops it. This changes ONE byte (je -> jmp after the checksum
# sum, x86_64 slice, file offset 16241: 74 -> eb). Only the exact 10.7.5 (11G63) binary is
# touched: anything else is refused. No Apple code is stored here, only offsets and MD5 hashes.
#
# Usage:  sudo bash atapi-lion-patch.sh [--check | --apply | --restore]
#             [--volume <mounted system volume>]   (default: the running system)
#             [--target <kext binary>]             (work on a loose copy of the binary)
#             [--no-cache]                         (do not rebuild the kext caches)
# Exit: 0 = done / already in the wanted state, 1 = error, 2 = unknown binary (nothing changed).
# Uses only bash and tools present in the Lion installer environment (no python).

ORIG_MD5=0a4e78ae50012c0461c9dc30da578696
NEW_MD5=727b9e73301ad3c4fa45026e5bd79e8d
OFF=16241
# signature around the patched byte: 6 bytes before/at it and 9 bytes "jne; mov r14d,0xe00002bc"
SIG_A_OFF=16239; SIG_A_LEN=6
SIG_A_ORIG=caf83c8222f04447ab6585ce8eacff36      # 84 c0 74 38 f6 05
SIG_A_NEW=f8611b9b792f48ef2a23ce8a5fc018ae       # 84 c0 eb 38 f6 05
SIG_B_OFF=16249; SIG_B_LEN=9
SIG_B=f9e167e39336436e73f570ef1ce86a09           # 01 75 08 41 be bc 02 00 e0

PATH="$PATH:/bin:/sbin:/usr/bin:/usr/sbin"

die() { echo "atapi-lion-patch: $1" >&2; exit "${2:-1}"; }

md5in() {   # MD5 of stdin (md5 on OS X, openssl/md5sum elsewhere)
    if command -v md5 >/dev/null 2>&1; then md5 -q
    elif command -v openssl >/dev/null 2>&1; then openssl dgst -md5 | awk '{print $NF}'
    else md5sum | awk '{print $1}'; fi
}
md5of() { md5in < "$1"; }
md5part() { dd if="$1" bs=1 skip="$2" count="$3" 2>/dev/null | md5in; }

mode=check; VOL=""; TARGETBIN=""; CACHE=1
while [ $# -gt 0 ]; do
    case "$1" in
        --check) mode=check ;;
        --apply) mode=apply ;;
        --restore) mode=restore ;;
        --volume) [ $# -ge 2 ] || die "--volume needs a path"; VOL="${2%/}"; shift ;;
        --target) [ $# -ge 2 ] || die "--target needs a path"; TARGETBIN="$2"; shift ;;
        --no-cache) CACHE=0 ;;
        *) die "unknown option: $1" ;;
    esac
    shift
done

KEXT="$VOL/System/Library/Extensions/IOAHCIFamily.kext/Contents/PlugIns/IOAHCISerialATAPI.kext"
if [ -n "$TARGETBIN" ]; then
    BIN="$TARGETBIN"; CACHE=0
    case "$BIN" in */*) BKDIR="${BIN%/*}/atapi-backup" ;; *) BKDIR="./atapi-backup" ;; esac
else
    BIN="$KEXT/Contents/MacOS/IOAHCISerialATAPI"
    BKDIR="$VOL/Library/Application Support/dv5-atapi-backup"
fi
BK="$BKDIR/IOAHCISerialATAPI"

[ -f "$BIN" ] || die "not found: $BIN"

state=unknown
h=$(md5of "$BIN")
a=$(md5part "$BIN" $SIG_A_OFF $SIG_A_LEN)
b=$(md5part "$BIN" $SIG_B_OFF $SIG_B_LEN)
if [ "$h" = $ORIG_MD5 ] && [ "$a" = $SIG_A_ORIG ] && [ "$b" = $SIG_B ]; then state=original; fi
if [ "$h" = $NEW_MD5 ] && [ "$a" = $SIG_A_NEW ] && [ "$b" = $SIG_B ]; then state=patched; fi
echo "target: $BIN"
echo "md5: $h"
echo "state: $state"

if [ $mode = check ]; then
    if [ $state = unknown ]; then exit 2; fi
    exit 0
fi
if [ -z "$VOL$TARGETBIN" ] && [ "$EUID" != 0 ]; then die "run as root (sudo)"; fi

TMP="$BIN.dv5-tmp.$$"
trap 'rm -f "$TMP"' EXIT

# replace BIN with TMP only if TMP has the expected hash (rename: never a half-written binary)
commit() {
    [ "$(md5of "$TMP")" = "$1" ] || die "hash of the new file is wrong, nothing changed"
    mv -f "$TMP" "$BIN" || die "cannot replace $BIN"
    sync
}

if [ $mode = restore ]; then
    if [ $state = original ]; then echo "already original"; exit 0; fi
    [ $state = patched ] || die "unknown binary, refusing" 2
    [ -f "$BK" ] && [ "$(md5of "$BK")" = $ORIG_MD5 ] || die "backup missing or hash mismatch: $BK"
    cp -p "$BIN" "$TMP" && cat "$BK" > "$TMP" || die "cannot write $TMP"
    commit $ORIG_MD5
    echo "restored from $BK"
else
    if [ $state = patched ]; then
        echo "already patched"
    else
        [ $state = original ] || die "unknown binary, refusing" 2
        mkdir -p "$BKDIR" || die "cannot create $BKDIR"
        if [ ! -f "$BK" ] || [ "$(md5of "$BK")" != $ORIG_MD5 ]; then
            cp -p "$BIN" "$BK" || die "backup failed"
        fi
        [ "$(md5of "$BK")" = $ORIG_MD5 ] || die "backup hash mismatch"
        if [ -z "$TARGETBIN" ] && [ ! -d "$BKDIR/IOAHCISerialATAPI.kext" ]; then
            cp -Rp "$KEXT" "$BKDIR/IOAHCISerialATAPI.kext" || die "kext backup failed"
        fi
        echo "backup: $BKDIR"
        cp -p "$BIN" "$TMP" || die "cannot write $TMP"
        printf '\xeb' | dd of="$TMP" bs=1 seek=$OFF conv=notrunc 2>/dev/null || die "patch write failed"
        commit $NEW_MD5
        echo "patched: offset $OFF, 74 -> eb; new md5 $NEW_MD5"
    fi
fi

if [ $CACHE = 1 ]; then
    touch "$VOL/System/Library/Extensions"
    if [ -z "$VOL" ]; then
        kextcache -system-prelinked-kernel || die "kextcache -system-prelinked-kernel failed"
        kextcache -system-caches || die "kextcache -system-caches failed"
    else
        kextcache -update-volume "$VOL" || die "kextcache -update-volume failed"
    fi
fi
exit 0

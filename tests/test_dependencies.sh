#!/usr/bin/env bash
# test_dependencies.sh - test scripts/linux/dependencies.sh with stand-ins for the package managers,
# modprobe, uname and id. No root needed, nothing on the system is read or changed.
set -u
ROOT=$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)
T=$(mktemp -d) || exit 1
trap 'rm -rf -- "${T:?}"' EXIT
FAILS=0

# one stand-in for every program: it logs its call, and the package managers "install"
mkdir "$T/real"
for c in bash sh grep sort tr rm mkdir cat cp chmod ln dirname; do ln -s "$(command -v $c)" "$T/real/$c"; done
cat > "$T/tool" <<'TOOL'
#!/bin/bash
n=${0##*/}
case $n in
  id) echo "${FAKE_UID:-0}"; exit 0 ;;
  uname) echo 7.3.9-arch1-1; exit 0 ;;
esac
echo "$n $*" >> "$T/log"
add() { cp "$T/tool" "$T/bin/$1"; }
case $n in
  modprobe)
    [ -f "$T/module-$1" ] || exit 1
    if [ "$1" = hfsplus ]; then echo "	hfsplus" >> "$T/filesystems"; else echo "  7 loop" >> "$T/devices"; fi ;;
  apt-cache) [ -f "$T/no-7zip" ] || echo "Package: 7zip" ;;
  apt-get|pacman|dnf)
    [ -f "$T/pm-fails" ] && exit 1
    for a in "$@"; do
      case $a in
        mtools) add mcopy; add mmd ;;
        7zip) [ -f "$T/no-7zip" ] && exit 100; add 7zz ;;
        p7zip-full) add 7z ;;
        linux-modules-extra-*|kernel-modules-*) [ -f "$T/pkg-has-module" ] && : > "$T/module-hfsplus" ;;
      esac
    done ;;
esac
exit 0
TOOL
chmod 755 "$T/tool"
PROGRAMS="python3 lsblk findmnt mountpoint blockdev mount umount sfdisk udevadm awk unzip find modprobe
  sha256sum md5sum dd truncate df od cmp mkfs.fat fsck.vfat mcopy mmd 7zz id uname"

setup() { # distribution-id: everything present and loaded
  rm -rf -- "${T:?}/bin" "${T:?}/modules" "${T:?}"/module-* "${T:?}/pm-fails" "${T:?}/no-7zip" "${T:?}/pkg-has-module"
  mkdir -p "$T/bin" "$T/modules/7.3.9-arch1-1"
  local p
  for p in $PROGRAMS; do cp "$T/tool" "$T/bin/$p"; done
  case $1 in
    ubuntu|debian) cp "$T/tool" "$T/bin/apt-get"; cp "$T/tool" "$T/bin/apt-cache" ;;
    arch) cp "$T/tool" "$T/bin/pacman" ;;
    fedora) cp "$T/tool" "$T/bin/dnf" ;;
  esac
  echo "ID=$1" > "$T/os-release"
  echo "	hfsplus" > "$T/filesystems"
  echo "  7 loop" > "$T/devices"
  : > "$T/modules/7.3.9-arch1-1/modules.dep"
  : > "$T/log"
}
unload() { echo "	ext4" > "$T/filesystems"; }
missing() { local p; for p in "$@"; do rm -- "${T:?}/bin/$p"; done; }

run() { # function [dry-run] [uid]: output in $T/out, status in RC
  env T="$T" FAKE_UID="${3:-0}" PATH="$T/bin:$T/real" bash -c '
    set -euo pipefail
    die()  { echo "ERROR: $1"; [ $# -gt 1 ] && echo "  -> $2"; exit 1; }
    warn() { echo "WARNING: $*"; }
    DRY_RUN=$3; VERIFY=0
    . "$1"
    OS_RELEASE=$T/os-release; PROC_FILESYSTEMS=$T/filesystems; PROC_DEVICES=$T/devices
    MODULES_DIR=$T/modules; SBIN_PATH=""
    $2
    echo "SZ=$SZ"
  ' _ "$ROOT/scripts/linux/dependencies.sh" "$1" "${2:-0}" > "$T/out" 2>&1
  RC=$?
}
check() { # description command...
  local msg=$1; shift
  if "$@" >/dev/null 2>&1; then echo "ok    $msg"; else
    echo "FAIL  $msg"; FAILS=$((FAILS + 1)); sed 's/^/      /' "$T/out" "$T/log"; fi
}
out() { grep -qF -- "$1" "$T/out"; }
log() { grep -qF -- "$1" "$T/log"; }
nolog() { ! grep -qE -- "$1" "$T/log"; }
rc() { [ "$RC" = "$1" ]; }

for d in ubuntu arch fedora; do
  setup $d; run check_tools
  check "$d, nothing missing: success" rc 0
  check "$d, nothing missing: no package manager" nolog 'apt-get|pacman|dnf'
done

setup ubuntu; missing mcopy mmd 7zz; run check_tools
check "apt: missing programs are installed" rc 0
check "apt: one call with both packages" log 'apt-get install -y --no-remove 7zip mtools'
check "apt: the packages are announced" out 'installing missing packages with apt: 7zip mtools'
check "apt: 7-Zip is found again" out "SZ=$T/bin/7zz"
setup debian; missing 7zz; : > "$T/no-7zip"; run check_tools
check "old apt release: success" rc 0
check "old apt release: update was run" log 'apt-get update'
check "old apt release: p7zip-full" log 'apt-get install -y --no-remove p7zip-full'
setup arch; missing mcopy mmd; run check_tools
check "pacman: installed" rc 0
check "pacman: exact command" log 'pacman -S --needed --noconfirm mtools'
setup fedora; missing mcopy mmd; run check_tools
check "dnf: installed" log 'dnf install -y mtools'
setup arch; cp "$T/tool" "$T/bin/apt-get"; missing mcopy mmd; run check_tools
check "os-release wins over a second package manager" nolog 'apt-get'

setup arch; missing mcopy mmd; : > "$T/pm-fails"; run check_tools
check "pacman fails: error" rc 1
check "pacman fails: suggests -Syu and restart" out "run 'sudo pacman -Syu', restart"
check "pacman is never run with -Sy" nolog 'pacman .*-[A-Za-z]*y'
setup ubuntu; missing mcopy mmd; : > "$T/pm-fails"; run check_tools
check "apt fails: error with the manual command" out 'sudo apt-get install mtools'
setup ubuntu; missing cmp; run check_tools
check "still missing after installing: error" rc 1
check "still missing: named" out 'some programs are missing: cmp'

for mode in "1 0" "0 1000" "1 1000"; do
  read -r dry uid <<<"$mode"
  setup arch; missing mcopy mmd; run check_tools "$dry" "$uid"
  check "dry run=$dry uid=$uid: error with the command" out 'sudo pacman -S mtools'
  check "dry run=$dry uid=$uid: nothing installed" nolog 'pacman'
done
setup other; missing mcopy mmd; run check_tools
check "unknown package manager: error, names listed" out 'Debian names: mtools'

setup arch; rm -r -- "${T:?}/modules"; run check_kernel
check "modules loaded, no module folder: success" rc 0
check "modules loaded: no modprobe" nolog 'modprobe'
setup arch; unload; : > "$T/module-hfsplus"; run check_kernel
check "module loaded with modprobe" rc 0
setup arch; : > "$T/devices"; : > "$T/module-loop"; run check_kernel
check "loop loaded with modprobe" log 'modprobe loop'

stale() {
  rm -r -- "${T:?}/modules/7.3.9-arch1-1"; mkdir "$T/modules/7.3.10-arch1-1"; : > "$T/modules/7.3.10-arch1-1/modules.dep"
}
for d in arch ubuntu fedora; do
  setup $d; unload; stale; run check_kernel
  check "$d, kernel updated: error" rc 1
  check "$d, kernel updated: asks to restart" out 'restart the computer, then run the same command again'
  check "$d, kernel updated: both versions" out 'running: 7.3.9-arch1-1, installed: 7.3.10-arch1-1'
  check "$d, kernel updated: nothing installed" nolog 'apt-get|pacman|dnf'
done
setup arch; unload; stale; run check_kernel 1
check "dry run, kernel updated: warning only" out 'WARNING: the kernel was updated'
check "dry run, kernel updated: success" rc 0
check "dry run: no modprobe" nolog 'modprobe'
setup ubuntu; unload; run check_kernel 1
check "dry run, module only unloaded: nothing loaded or installed" nolog 'modprobe|apt-get'

setup ubuntu; unload; : > "$T/pkg-has-module"; run check_kernel
check "Ubuntu: module package installed, then loaded" rc 0
check "Ubuntu: package name" log 'apt-get install -y --no-remove linux-modules-extra-7.3.9-arch1-1'
setup fedora; unload; : > "$T/pkg-has-module"; run check_kernel
check "Fedora: package name" log 'dnf install -y kernel-modules-7.3.9-arch1-1'
for d in ubuntu arch; do
  setup $d; unload; run check_kernel
  check "$d, no module anywhere: error" rc 1
  check "$d, no module anywhere: clear message" out "cannot provide 'hfsplus'"
done

# makeusb.sh itself: without root it must stop before it looks at programs
setup arch; missing mcopy mmd
env T="$T" FAKE_UID=1000 PATH="$T/bin:$PATH" bash "$ROOT/scripts/linux/makeusb.sh" --installer "$T/log" > "$T/out" 2>&1
check "makeusb.sh without root: asks for sudo" out 'run: sudo'
check "makeusb.sh without root: nothing installed" nolog 'pacman|modprobe'

[ $FAILS = 0 ] && echo "All tests passed." || { echo "$FAILS test(s) FAILED."; exit 1; }

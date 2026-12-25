#!/usr/bin/env bash
# dependencies.sh - programs and kernel modules that makeusb.sh needs (meant to be sourced).
# The caller sets DRY_RUN and VERIFY and defines die and warn.
# Missing programs are installed with the distribution's package manager: only as root, never in
# a dry run, and only from the repositories that are already configured.

# system paths; only tests/test_dependencies.sh changes them, after sourcing this file
OS_RELEASE=/etc/os-release
PROC_FILESYSTEMS=/proc/filesystems
PROC_DEVICES=/proc/devices
MODULES_DIR=/lib/modules
SBIN_PATH=/usr/sbin:/sbin

pkg_manager() { # prints apt, pacman, dnf or nothing
  local id
  # shellcheck disable=SC1090
  for id in $([ -r "$OS_RELEASE" ] && . "$OS_RELEASE" && echo "${ID:-} ${ID_LIKE:-}"); do
    case $id in
      debian|ubuntu) command -v apt-get >/dev/null 2>&1 && { echo apt; return 0; } ;;
      arch)          command -v pacman  >/dev/null 2>&1 && { echo pacman; return 0; } ;;
      fedora|rhel)   command -v dnf     >/dev/null 2>&1 && { echo dnf; return 0; } ;;
    esac
  done
  if   command -v apt-get >/dev/null 2>&1; then echo apt
  elif command -v pacman  >/dev/null 2>&1; then echo pacman
  elif command -v dnf     >/dev/null 2>&1; then echo dnf
  fi
}

install_packages() { # manager package...
  local mgr=$1 p; shift
  case $mgr in
    apt)
      DEBIAN_FRONTEND=noninteractive apt-get install -y --no-remove "$@" && return 0
      echo "    refreshing the package lists and trying again"
      apt-get update || warn "apt-get update reported errors"
      # releases older than Debian 12 and Ubuntu 22.04 have no 7zip package
      local -a pk=()
      for p in "$@"; do
        if [ "$p" = 7zip ] && ! apt-cache show 7zip 2>/dev/null | grep '^Package:' >/dev/null; then p=p7zip-full; fi
        pk+=("$p")
      done
      DEBIAN_FRONTEND=noninteractive apt-get install -y --no-remove "${pk[@]}" ;;
    # never -Sy or -Syu: no partial or full upgrade of someone else's system
    pacman) pacman -S --needed --noconfirm "$@" ;;
    dnf) dnf install -y "$@" ;;
  esac
}

# ---------------------------------------------------------------- programs
MISSING=(); DEB=(); ARCH=(); FED=(); SZ=''
need() { # program debian arch fedora
  command -v "$1" >/dev/null 2>&1 && return 0
  MISSING+=("$1"); DEB+=("$2"); ARCH+=("$3"); FED+=("$4")
}
find_missing() {
  local c
  MISSING=(); DEB=(); ARCH=(); FED=()
  need python3 python3 python python3
  for c in lsblk findmnt mountpoint blockdev; do need "$c" util-linux util-linux util-linux; done
  for c in mount umount; do need "$c" mount util-linux util-linux; done
  need sfdisk fdisk util-linux util-linux
  need udevadm udev systemd systemd-udev
  need awk gawk gawk gawk
  if [ "$VERIFY" = 0 ]; then
    need unzip unzip unzip unzip
    need find findutils findutils findutils
    need modprobe kmod kmod kmod
    for c in sha256sum md5sum dd truncate df od; do need "$c" coreutils coreutils coreutils; done
    need cmp diffutils diffutils diffutils
    for c in mkfs.fat fsck.vfat; do need "$c" dosfstools dosfstools dosfstools; done
    for c in mcopy mmd; do need "$c" mtools mtools mtools; done
    SZ=$(command -v 7zz || command -v 7z || command -v 7za || true)
    [ -n "$SZ" ] || need 7z 7zip 7zip 7zip
  fi
}
unique() { printf '%s\n' "$@" | sort -u | tr '\n' ' '; }

check_tools() {
  local mgr hint
  local -a pk=()
  # on Debian, sfdisk and mkfs.fat are not in a normal user's PATH
  PATH=$PATH${SBIN_PATH:+:$SBIN_PATH}
  find_missing
  [ ${#MISSING[@]} -gt 0 ] || return 0
  mgr=$(pkg_manager)
  case $mgr in
    apt) read -ra pk <<<"$(unique "${DEB[@]}")"; hint="sudo apt-get install ${pk[*]}" ;;
    pacman) read -ra pk <<<"$(unique "${ARCH[@]}")"; hint="sudo pacman -S ${pk[*]}" ;;
    dnf) read -ra pk <<<"$(unique "${FED[@]}")"; hint="sudo dnf install ${pk[*]}" ;;
    *) hint="install the packages that provide them (Debian names: $(unique "${DEB[@]}"))" ;;
  esac
  if [ -n "$mgr" ] && [ "$DRY_RUN" = 0 ] && [ "$(id -u)" = 0 ]; then
    echo "    installing missing packages with $mgr: ${pk[*]}"
    if ! install_packages "$mgr" "${pk[@]}"; then
      [ "$mgr" != pacman ] ||
        die "pacman could not install: ${pk[*]}" "run 'sudo pacman -Syu', restart the computer, then run the same command again"
      die "cannot install: ${pk[*]}" "check the messages above and the network, or run: $hint"
    fi
    hash -r
    find_missing
    [ ${#MISSING[@]} -gt 0 ] || return 0
  fi
  die "some programs are missing: ${MISSING[*]}" "$hint"
}

# ---------------------------------------------------------------- kernel: HFS+ and loop devices
have_hfsplus() { grep -qw hfsplus "$PROC_FILESYSTEMS"; }
# /dev/loop-control can exist before the module is loaded, so look for the block driver instead
have_loop() { grep -qE '^ *[0-9]+ loop$' "$PROC_DEVICES"; }
modules_on_disk() { [ -f "$MODULES_DIR/$(uname -r)/modules.dep" ]; }
installed_kernels() {
  local d out=''
  for d in "$MODULES_DIR"/*; do
    if [ -f "$d/modules.dep" ]; then out="$out ${d##*/}"; fi
  done
  out=${out# }; echo "${out:-none}"
}

load_module() { # hfsplus or loop
  local kv mgr pkg=''
  modprobe "$1" 2>/dev/null && "have_$1" && return 0
  kv=$(uname -r)
  if ! modules_on_disk; then
    die "the kernel was updated and this computer has not been restarted yet (running: $kv, installed: $(installed_kernels))" \
      "restart the computer, then run the same command again. The stick was not touched."
  fi
  mgr=$(pkg_manager)
  case $mgr in
    apt) pkg=linux-modules-extra-$kv ;;   # Ubuntu
    dnf) pkg=kernel-modules-$kv ;;        # Fedora
  esac
  if [ -n "$pkg" ]; then
    echo "    installing the package with the '$1' kernel module with $mgr: $pkg"
    install_packages "$mgr" "$pkg" || warn "could not install $pkg"
    modprobe "$1" 2>/dev/null && "have_$1" && return 0
  fi
  die "the running kernel ($kv) cannot provide '$1'" \
    "update the system and restart, use another kernel, or use another Linux PC. The stick was not touched."
}

# call as root for a real build; a dry run only warns
check_kernel() {
  local m
  for m in hfsplus loop; do
    "have_$m" && continue
    if [ "$DRY_RUN" = 0 ]; then
      load_module "$m"
    elif ! modules_on_disk; then
      warn "the kernel was updated and this computer has not been restarted yet: restart it before making the stick"
      return 0
    fi
  done
}

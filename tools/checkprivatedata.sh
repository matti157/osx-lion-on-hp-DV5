#!/usr/bin/env bash
# checkprivatedata.sh — fail if the repository contains data that must never be published:
# private network addresses, MAC addresses, home paths, key material, askpass helpers.
# Usage: tools/checkprivatedata.sh [DIRECTORY]   (default: the repository root)
set -euo pipefail
DIR=${1:-$(CDPATH='' cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)}
cd "$DIR"
status=0
scan() { # scan DESCRIPTION REGEX
  local out
  out=$(grep -rIEn --exclude-dir=.git --exclude-dir=.cache --exclude=checkprivatedata.sh --exclude=CODEOWNERS -e "$2" . 2>/dev/null || true)
  if [ -n "$out" ]; then echo "FOUND: $1"; echo "$out" | sed 's/^/    /' | head -20; status=1; fi
}
scan 'private IPv4 addresses (192.168.x.x, 10.x.x.x, 172.16-31.x.x)' '(^|[^0-9.])(192\.168\.[0-9]{1,3}\.[0-9]{1,3}|10\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}|172\.(1[6-9]|2[0-9]|3[01])\.[0-9]{1,3}\.[0-9]{1,3})([^0-9.]|$)'
scan 'MAC addresses' '([0-9A-Fa-f]{2}:){5}[0-9A-Fa-f]{2}'
scan 'home directories of real users' '/(home|Users)/[a-z0-9_.-]+/'
scan 'private key blocks' 'BEGIN [A-Z ]*PRIVATE KEY'
scan 'askpass / password helper files' 'askpass'
scan 'local user names used during development' '(^|[^/A-Za-z0-9_-])matti157([^/A-Za-z0-9_-]|$)'
scan 'USB device paths that carry a serial number' 'usb-[A-Za-z0-9_.]+_[0-9A-Fa-f]{12,}-[0-9]+:[0-9]+'
if [ -n "$(find . -path ./.git -prune -o \( -name '*.img' -o -name '*.dmg' -o -name '*.iso' -o -name 'comandi.log' -o -name 'known_hosts*' -o -name 'id_rsa*' -o -name '*.pem' \) -print | head -1)" ]; then
  echo "FOUND: forbidden file types (disk images, logs, key files):"; find . -path ./.git -prune -o \( -name '*.img' -o -name '*.dmg' -o -name '*.iso' -o -name 'comandi.log' -o -name 'known_hosts*' -o -name 'id_rsa*' -o -name '*.pem' \) -print | sed 's/^/    /'; status=1
fi
[ "$status" = 0 ] && echo "No private data patterns found."
exit "$status"

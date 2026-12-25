#!/bin/bash
# nobtsetup.sh - HP dv5: stop OS X Lion from asking for a USB/Bluetooth keyboard and mouse.
#
# The built-in keyboard and touchpad are PS/2 devices (VoodooPS2Controller). The Bluetooth
# daemon only counts USB/Bluetooth HID devices, so at every login (and in the first-boot
# Setup Assistant) it opens "Bluetooth Setup Assistant -autoConfigure" looking for a keyboard
# and a mouse. These two settings switch that automatic search off.
#
# Usage
#   In the installer Terminal, after the installation has finished:
#       bash /Volumes/DV5DATA/scripts/nobtsetup.sh
#   (default target: "/Volumes/Macintosh HD"; another volume can be passed as $1)
#   On the installed system:
#       sudo bash nobtsetup.sh /
#
# Bluetooth itself keeps working: real Bluetooth keyboards and mice can still be paired
# from System Preferences > Bluetooth.

TARGET="${1:-/Volumes/Macintosh HD}"
TARGET="${TARGET%/}"
PREF="$TARGET/Library/Preferences/com.apple.Bluetooth"

if [ ! -d "$TARGET/System/Library/CoreServices" ]; then
    echo "Not an OS X system volume: '${TARGET:-/}'" >&2
    exit 1
fi
# $EUID, not "id -u": the installer environment has no /usr/bin/id
if [ "$EUID" != "0" ]; then
    echo "Run as root (installer Terminal, or sudo on the installed system)." >&2
    exit 1
fi

mkdir -p "$TARGET/Library/Preferences"
defaults write "$PREF" BluetoothAutoSeekKeyboard -bool false
defaults write "$PREF" BluetoothAutoSeekPointingDevice -bool false
chown root:wheel "$PREF.plist"
chmod 644 "$PREF.plist"

echo "Done: $PREF.plist"
defaults read "$PREF" BluetoothAutoSeekKeyboard
defaults read "$PREF" BluetoothAutoSeekPointingDevice

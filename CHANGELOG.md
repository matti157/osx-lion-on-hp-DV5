# Changelog

## After 1.0.0

* Documentation only: `docs/ACPI.md` now describes all four changes in the DSDT (it mentioned two), how to reuse them, and the parts of the table. The table itself has not changed.

## 1.0.0 (2026-12-25)

First public version.

* `scripts/linux/makeusb.sh` builds the whole stick from Apple's `InstallMacOSX.dmg` (10.7.5, build 11G63). Partitions are built as files, written with `dd` and read back with `O_DIRECT`. `--verify` compares a used stick with what was written.
* Nothing writes to the stick while it boots: Clover's debug log is off, partition 2 has MBR type `ef` and its data area starts on a 64 KiB boundary (a precaution, effectiveness unproven), and OS X folders are created in advance (see `docs/USB-STICK-CORRUPTION.md`). `config-debug.plist` (used once on the laptop) and `--clover-log` (untested there) turn the log back on if needed.
* Run as root, `makeusb.sh` installs missing programs (apt, pacman, dnf) and loads `hfsplus` and `loop`. It says so when the PC must be restarted after a kernel update. The automatic installation is untested on a real PC.
* No "connect a mouse" screen: the three VoodooPS2 `Info.plist` files give each built-in device a `LocationID`, which Lion requires before counting it. The binaries are unchanged. On the laptop, a complete installation then needed no USB mouse.
* Fixed: "X64 Exception 0E" when starting the internal disk. The optional Clover driver `OsxFatBinaryDrv.efi` is no longer used (`docs/CLOVER-LOADIMAGE-BUG.md`). Clover itself is unmodified. The internal disk now has the debug log off too.
* `dv5-postinstall.pkg` 1.6: drivers, no Bluetooth Setup Assistant, DVD drive patch, and Clover on the internal disk (`installclover.sh`).
* DSDT with the HPET change and the UHC5 address fix (sleep).

Status: with this version a complete installation from scratch worked on one HP Pavilion dv5-1170el, and Lion starts from the internal disk. The function check, and sleep with a timed wake, passed on that installation.

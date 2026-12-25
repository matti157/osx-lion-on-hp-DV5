# dv5-postinstall.pkg

Version 1.6. An installer package that the OS X Lion installer is meant to run **right after it has installed the system**, before the first start. It adds what a fresh 10.7.5 is missing on the HP Pavilion dv5-1170el.

You do not need to do anything with it: `makeusb.sh` puts it on the stick.

## What it does

`src/scripts/postinstall` runs with the target volume, one task after the other:

1. **No Bluetooth Setup Assistant** on a PS/2 keyboard and touchpad.
2. **Drivers** into `/System/Library/Extensions` (checked against a manifest; an older version is kept in `/usr/local/share/hp-dv5/previous/`).
3. **Old Wi-Fi drivers** for the same card are moved away, only if the new one is in place.
4. **DVD drive**: the one-byte patch (`atapi-lion-patch.sh`), only on the exact 10.7.5 file.
5. **Kext caches** are rebuilt.
6. **Clover on the internal disk** (`installclover.sh`): the EFI partition of the disk that holds the target volume. It refuses external disks, disk images and anything it does not recognise, and saves the old boot sectors first.

Every step is written to `/var/log/dv5-postinstall.log`. The script always exits 0, so a failed task never breaks the installation.

| Driver | Version | For |
| --- | --- | --- |
| AppleRTL8169Ethernet | OS X 10.6.8 | Ethernet |
| VoodooHDA | 2.8.9 | audio |
| JMicronSDHC | 1.1d1 | SD card reader |
| WiFiHpDV5Intel5XXXWithButton | 2.0.0 | Wi-Fi and touch button |

Licenses: [THIRD-PARTY-NOTICES.md](../THIRD-PARTY-NOTICES.md). AppleRTL8169Ethernet and `HfsPlusLegacy.efi` (inside the package) are **Apple proprietary, removed immediately on request**.

## Manual use

```sh
sudo installer -pkg dv5-postinstall.pkg -target /
```

## Tested?

Version 1.6 was run by the Lion installer in a complete installation on the test laptop: Lion then started from the internal disk and did not ask for a mouse. `installclover.sh` is also tested on Linux against disk images with stand-ins for the OS X tools (`tests/`).

To test `installclover.sh` on a Mac without touching any real disk: `sudo bash tests/test_installclover_mac.sh`.

## Rebuild (Linux)

Needs `bash`, GNU `cpio` and coreutils, `gzip`, `unzip`, `python3` and `mkbom` from [bomutils](https://github.com/hogliux/bomutils). The payload is assembled from the repository folders.

```sh
MKBOM=/path/to/mkbom ./buildpkg.sh
python3 ../tools/checkpkg.py
```

The build is reproducible. To add a driver: put `<name>.kext` in `kexts/`, add the name to `KEXTS` in `src/scripts/postinstall`, update `config/kexts.sha256` and rebuild.

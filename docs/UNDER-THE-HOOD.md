# Under the hood

You do not need any of this to use the stick. It is here because it was fun to find out.

## How the laptop boots
The dv5 has a classic BIOS, and Clover is chained in three small steps:

1. **boot0af**, 440 bytes in the MBR, finds the partition to start from.
2. **boot1f32**, the first sector of a FAT32 partition, loads the file `boot` from the root folder.
3. **boot6** (on the stick) or **boot7** (on the internal disk) is Clover's loader.

Why two? boot7 reads the disk through the BIOS, and on the stick it froze now and then after pressing Enter. boot6 has its own USB drivers.

The `CLOVER` partition is formatted with extra reserved sectors, so that its data area begins on a 64 KiB boundary of the stick ([why](USB-STICK-CORRUPTION.md)). The size of the FATs depends on that number, so the script formats, reads the result back from the boot sector and corrects it until it fits.

One more BIOS quirk: `sfdisk` writes the old cylinder/head/sector fields of the partition table for a 64-head geometry, and then the dv5 does not boot the stick. `makeusb.sh` rewrites them for 255 heads × 63 sectors.

## A slow and then a fast HFS+ driver
Clover's free HFS+ driver (VBoxHfs) read one block at a time and sometimes crashed. Apple's `HfsPlusLegacy.efi` reads in runs, and the trouble went away.

## Packages the installer runs by itself
The Lion installer reads `Packages/OSInstall.collection` on the install volume: a list of packages to install after the system. `makeusb.sh` adds `dv5-postinstall.pkg` to it, as [createOSXinstallPkg](https://github.com/munki/createOSXinstallPkg) does. The interactive installer honours it, and installs in one pass.

The installer's environment is tiny: no Python, no `cmp`, no `od`, and `/tmp` is read-only. `installclover.sh` reads disk sectors with `dd`, turns them into hex with `openssl` and `awk`, and follows the FAT chain in plain bash.

## One byte for the DVD drive
The Optiarc AD-7561S answers the identify command with a block whose checksum is not zero. Lion's driver then silently drops the drive. Changing one `je` into a `jmp` makes it accept the answer. The script stores no Apple code, only the offset and the checksums of the file before and after.

## Sensors that link only at boot
On the test laptop the rebuilt HWSensors plug-ins could not be loaded into the running system, but work when the boot loader injects them together with FakeSMC.

## The HPET interrupt
The DSDT moves the HPET timer to interrupt GSI 23, and the installer stopped freezing. An HPET/USB interrupt conflict is the suspected reason (hypothesis). Details: [ACPI.md](ACPI.md).

## Longer stories
* [The HP BIOS error behind the sleep hang](HP-BIOS-USB-SLEEP-BUG.md)
* [The stick that corrupted itself](USB-STICK-CORRUPTION.md)

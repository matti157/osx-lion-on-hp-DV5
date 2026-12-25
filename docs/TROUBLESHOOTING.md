# Troubleshooting

## A screen asks for a mouse
This should not happen: the bundled VoodooPS2 driver gives the built-in keyboard and touchpad a `LocationID`, so Lion counts them. If the page still appears at the first start, plug in any USB mouse to get past it, then [check the automatic part](#the-automatic-part-did-not-run).

## The laptop freezes while starting from the stick
Seen on the test laptop, before or just after the Clover menu. Switch it off and try again. Use a USB port on the **right** side.

## The laptop ignores the stick
Press **F9** and choose the stick. If you only see a Clover menu without *Mac OS X Install ESD*, that is the Clover of the internal disk.

## "X64 Exception 0E" when starting Macintosh HD
This should not happen with these scripts. During development it was caused by an optional Clover driver, `OsxFatBinaryDrv.efi`, with the debug log off ([story](CLOVER-LOADIMAGE-BUG.md)). Check that you did not add it yourself in `EFI/CLOVER/drivers/BIOS/`.

To get through once: in the Clover menu open **Options**, then **Configs**, choose **config-debug**, press Esc and start the entry. This works from the stick only.

If it happens, please report it. `config-debug` and `--clover-log` make Clover **write to the stick** while booting: check it afterwards with `makeusb.sh --verify`.

## The stick stopped working after a few boots
Run `sudo scripts/linux/makeusb.sh --verify`. If it says the boot area changed, make the stick again. Background: [USB-STICK-CORRUPTION.md](USB-STICK-CORRUPTION.md). A change in partition 1 or 3 only is normal after the stick has been used.

If you turned the Clover debug log on (`config-debug` or `--clover-log`), `--verify` also says that the boot area changed when the only difference is the log file: it cannot tell the log from damage. Make the stick again if you want a clean check.

## The automatic part did not run
No `/var/log/dv5-postinstall.log`, or no Ethernet, sound, Wi-Fi after the installation.

1. **The internal disk does not start.** Boot the stick (F9) and take *Boot Mac OS X from Macintosh HD*.
2. **In Lion**, with the stick plugged in, run in *Terminal*:
   ```sh
   sudo installer -pkg /Volumes/DV5DATA/dv5-postinstall.pkg -target /
   cat /var/log/dv5-postinstall.log
   ```
3. Restart without the stick.

## Only the boot loader is missing
In Lion:

```sh
sudo bash /usr/local/share/hp-dv5/installclover.sh /
```

From the installer's Terminal (boot the stick):

```sh
bash /Volumes/DV5DATA/scripts/installclover.sh "/Volumes/Macintosh HD"
```

Add `--check` to only run the checks. It refuses anything that is not an internal GUID disk with an EFI partition, and saves the old boot sectors in `/usr/local/share/hp-dv5/boot-backup` first. It is possible that a later step of an installation or an OS update removes the boot code: run it again in that case (hypothesis).

## The log says "Clover: FAILED"
Read the lines above it: they tell which check refused. Nothing is written when a check fails.

## The sensors show no temperatures
Normal if Lion was started from the stick: only the boot loader of the internal disk loads the sensor drivers. Restart without the stick.

## Sleep or wake hangs
Check that the corrected table is in use:

```sh
ioreg -p IOACPIPlane -w0 | grep UHC5
```

`UHC5@1d0003` is right. See [HP-BIOS-USB-SLEEP-BUG.md](HP-BIOS-USB-SLEEP-BUG.md).

## The DVD drive does not appear
The package changes one byte of Lion's own optical driver, only if the file is exactly the one of 10.7.5. A system update can undo it:

```sh
sudo bash /usr/local/share/hp-dv5/atapi-lion-patch.sh --check
sudo bash /usr/local/share/hp-dv5/atapi-lion-patch.sh --apply
```

## makeusb.sh stops
It prints the reason and, on the next line, what to do. Common cases: a missing program that could not be installed, not enough space (`--workdir`), an installer that is not build 11G63, or the stick still open in a file manager.

## "The kernel was updated and this computer has not been restarted yet"
The update removed the modules of the kernel that is still running, so `hfsplus` or `loop` cannot be loaded. Restart the PC and run the same command again. The stick was not touched.

## pacman could not install a program
The script never runs `pacman -Sy` or `-Syu`. Run `sudo pacman -Syu`, restart, then run the script again.

## Reporting a problem
Use the bug template: the step, the exact message, your dv5 model and BIOS. **Do not** attach disk images, Apple files, Wi-Fi profiles, serial numbers, or full logs you have not read.

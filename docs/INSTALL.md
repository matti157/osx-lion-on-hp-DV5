# Installation guide

From nothing to **OS X 10.7.5 on an HP Pavilion dv5**. The short version is in the [README](../README.md).

> ⚠️ This erases **the whole USB stick** and **the laptop's internal disk**. Back up first.
> The whole procedure was run from scratch on one HP Pavilion dv5-1170el. Parts marked **(untested)** have not been tried.

## 1. What you need

| What | Notes |
| --- | --- |
| This repository | `git clone`, or *Code → Download ZIP* on GitHub |
| `InstallMacOSX.dmg` | [Mac OS X Lion Installer](https://support.apple.com/en-us/106383), from Apple. Already 10.7.5 (build 11G63): no update needed |
| A USB stick, **8 GB or more** | Erased completely |
| A Linux PC with `sudo` | About 11 GB of free disk space. Internet only if a program is missing |
| The HP Pavilion dv5 | Tested: dv5-1170el, BIOS F.21 |

## 2. Prepare the Linux PC

Nothing to do in advance. Run with `sudo`, the script installs what is missing with **apt**, **pacman** or **dnf**, from your distribution's own repositories, without asking. A dry run installs nothing: it prints the command instead.

To install everything by hand:

| Distribution | Command |
| --- | --- |
| Debian, Ubuntu, Mint | `sudo apt install python3 util-linux mount fdisk udev dosfstools mtools 7zip unzip` |
| Arch and relatives | `sudo pacman -S python util-linux dosfstools mtools 7zip unzip diffutils` |
| Fedora | `sudo dnf install python3 util-linux dosfstools mtools 7zip unzip diffutils` |

The kernel must be able to mount HFS+ (module `hfsplus`) and use loop devices. The script loads them. If the kernel was updated and the PC not restarted since, it stops and asks you to restart.
**(Untested on distributions other than Arch. The automatic installation of packages is untested on a real PC.)**

## 3. Make the stick

1. **Check first** (writes nothing, no root needed):
   ```sh
   scripts/linux/makeusb.sh --installer /path/to/InstallMacOSX.dmg --dry-run
   ```
2. **Make it:**
   ```sh
   sudo scripts/linux/makeusb.sh --installer /path/to/InstallMacOSX.dmg
   ```
3. Choose your stick by number. **It is erased without a second question.** Look at the size, the name and the "now holds" line.
4. Wait for `THE STICK IS READY`. Do not unplug it before. Then unplug it and **do not open it on the PC**.

The script saves `dv5-stick.manifest` in the current folder. Keep it if you want to check the stick later:

```sh
sudo scripts/linux/makeusb.sh --verify
```

If `/var/tmp` is too small, add `--workdir /some/big/folder`.

## 4. Install

1. Plug the stick into a USB port on the **right side** of the dv5 (closest to the screen). The left ports did not start the boot loader.
2. Power on, press **F9**, choose the USB stick.
3. In the Clover menu choose **Mac OS X Install ESD**, or wait 20 seconds. (An extra small tool icon for the boot partition is normal.)
   > The dv5 sometimes freezes while starting from USB. **Switch it off and try again.**
4. Choose your language.
5. **Utilities → Disk Utility.** Select the **disk** (not the volume under it) → *Partition* → **1 Partition**, *Options*: **GUID Partition Table**, format **Mac OS Extended (Journaled)**, name **Macintosh HD** → *Apply*.
   Use exactly that name: the boot loader of the internal disk looks for it.
6. Close Disk Utility and install on *Macintosh HD*.

## 5. The end of the installation

The installation is done in **one pass**, about 10 minutes on the test laptop. There is no restart in the middle.

At the end, the package **dv5-postinstall** adds the drivers and installs the boot loader on the internal disk. The installer runs it by itself.

## 6. First start

1. When the laptop restarts, **remove the stick**.
2. The boot loader on the internal disk starts *Macintosh HD* after 5 seconds.
3. Complete Apple's welcome screens.

The built-in keyboard and touchpad are enough: Lion did not ask for a mouse on the test laptop. If it does on yours, see [Troubleshooting](TROUBLESHOOTING.md#a-screen-asks-for-a-mouse).

If you start from the stick again by mistake, choose ***Boot Mac OS X from Macintosh HD*** in the Clover menu (press an arrow key to stop the countdown).

## 7. Check that the automatic part ran

Open *Terminal* and type:

```sh
cat /var/log/dv5-postinstall.log
```

Every task should end with `OK`. If the file does not exist, or the laptop did not start without the stick, follow [the manual fallback](TROUBLESHOOTING.md#the-automatic-part-did-not-run).

## Remote help (optional)

Make the stick with `--authorized-keys your_key.pub`. Then, in the installer's Terminal, `bash /Volumes/DV5DATA/scripts/startsshinstaller.sh` starts a temporary SSH server that accepts only that key. It never starts by itself **(untested on Lion)**.

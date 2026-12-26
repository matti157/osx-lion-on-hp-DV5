# OS X Lion on HP dv5

<p align="center"><img src="docs/hp-pavilion-dv5.png" alt="HP Pavilion dv5" width="420"></p>

Make **one USB stick** on a Linux PC. Boot your **HP Pavilion dv5** from it, install, and the laptop runs **OS X 10.7.5 Lion** from its own disk.

You bring Apple's free Lion installer. This repository brings the rest: boot loader, drivers and settings.

> [!IMPORTANT]
> **Where we are.** With this version, a complete installation from scratch worked on the test laptop: the stick installed Lion, the keyboard and touchpad were enough, and Lion starts from the internal disk. This is **one machine only**. Please report what happens on yours.

> [!WARNING]
> The stick **and the laptop's internal disk are erased**. Back up first.

## ✅ What works

Tested on one machine: **HP Pavilion dv5-1170el, BIOS F.21** (Intel Core 2 Duo, NVIDIA GeForce 9600M GT).

| Feature | Status |
| --- | --- |
| Boot from the internal disk, no stick | ✅ Works |
| Graphics with acceleration, brightness keys, HDMI | ✅ Works |
| Audio | ✅ Works |
| Keyboard, touchpad, USB, webcam, Bluetooth | ✅ Works |
| Ethernet | ✅ Works |
| Wi-Fi (Intel 5100) with the wireless touch button | ✅ Works ([driver repo](https://github.com/matti157/hp-dv5-osx-intel-wifi-airport-with-touch-button)) |
| SD card reader | ✅ Works ([driver repo](https://github.com/matti157/hp-dv5-jmicron-sdhc-osx)) |
| Sensors, CPU speed stepping | ✅ Works (no fan speed sensor) |
| Sleep and wake | ✅ Works, thanks to a [fix for an HP BIOS error](docs/HP-BIOS-USB-SLEEP-BUG.md) |
| DVD drive | 🧪 Recognised; not yet tried with a disc |
| Battery | ❔ Not tested (the test laptop has none) |

## 🚀 How to use it

**1. Get two things**

* This repository (`git clone`, or *Code → Download ZIP*).
* [**Mac OS X Lion Installer**](https://support.apple.com/en-us/106383) from Apple: the file `InstallMacOSX.dmg` (about 4.7 GB).

**2. Make the stick** (Linux PC, USB stick of 8 GB or more, about 11 GB of free disk space)

```sh
sudo scripts/linux/makeusb.sh --installer /path/to/InstallMacOSX.dmg
```

Pick your stick from the list. **It is erased at once.** With `sudo`, the script installs missing programs itself (apt, pacman or dnf) **(untested on a real PC)**.

**3. Install on the dv5**

* Plug the stick into a USB port on the **right side**. Power on, press **F9**, choose the stick.
* Press Enter on *Mac OS X Install ESD* (or wait 20 seconds).

> [!TIP]
> You do not need a USB mouse or keyboard: the built-in keyboard and touchpad work, also on the welcome screens.

* Open **Disk Utility**, erase the internal disk as **GUID**, *Mac OS Extended (Journaled)*, name **Macintosh HD**. Then install.
* The installation is done in one pass (about 10 minutes).

**4. Remove the stick** when the installation is finished and the laptop restarts. The dv5 then starts Lion by itself.

Every step in detail: **[docs/INSTALL.md](docs/INSTALL.md)** · Something wrong: **[docs/TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md)**

## 🤓 For the curious

<details>
<summary><b>The sleep bug was HP's fault</b></summary>

The BIOS describes the sixth USB 1.1 controller at an address where nothing exists. OS X then takes the real controller for an add-on card and waits forever when going to sleep. The fix is one value in the DSDT. [The whole story](docs/HP-BIOS-USB-SLEEP-BUG.md).
</details>

<details>
<summary><b>A USB stick that corrupted itself</b></summary>

After some boots, 64 KiB of the boot partition turned up shifted by 16 KiB. The cause is still unknown, so the stick is now built so that Clover writes nothing to it while it boots. [Data and reasoning](docs/USB-STICK-CORRUPTION.md).
</details>

<details>
<summary><b>More: boot chain, one-byte DVD patch, automatic packages</b></summary>

See [docs/UNDER-THE-HOOD.md](docs/UNDER-THE-HOOD.md).
</details>

### ⭐ The DSDT is reusable

The DSDT is the table where the BIOS describes the hardware to the operating system. Some parts of HP's version do not suit OS X, so [this one](acpi/DSDT-HP-dv5-1170el-F21.aml) ([source](acpi/DSDT-HP-dv5-1170el-F21.dsl)) changes four things:

| Change | Why |
| --- | --- |
| Sixth USB 1.1 controller at its real address | Fixes the hang when going to sleep, [an HP BIOS error](docs/HP-BIOS-USB-SLEEP-BUG.md) |
| Timer (HPET) on interrupt 23 | The Mac OS X installer stopped freezing (the exact reason is a hypothesis) |
| Graphics card renamed `GFX0` | OS X can manage its power |
| Battery values split into single bytes | OS X can read them (untested: the laptop has no battery) |

* **Same laptop, BIOS F.21 and 4 GB of RAM?** You can use the file as it is, even without this project.
* **Another model, BIOS or amount of RAM?** Do not load it blindly. Take only the change you need into your own table.

**[The DSDT, explained](docs/ACPI.md)** shows each change, how to reuse it, and what the other parts of the table do.

## 📦 What is in this repository

| Folder | Contents |
| --- | --- |
| `scripts/linux/` | `makeusb.sh` builds the stick, plus its helpers |
| `scripts/installer/` | the scripts that run on the dv5 |
| `postinstall-pkg/` | the package that the Lion installer runs by itself |
| `acpi/` | the patched DSDT for the dv5-1170el (BIOS F.21) |
| `kexts/` | the drivers |
| `clover/` | the official, unmodified Clover r5176 archive |
| `config/` | Clover configurations and checksum lists |
| `docs/` | installation guide, troubleshooting and the longer stories |
| `licenses/` | license texts of the bundled components |
| `tests/`, `tools/` | tests and maintainer tools; users never need them |

## ⚠️ Known limitations

* Only one machine was tested: dv5-1170el, BIOS F.21, OS X 10.7.5.
* Only Arch Linux was used to make the stick. Other distributions are untested, and so is the automatic installation of missing programs on a real PC.
* The DVD drive was not tried with a disc, and the battery was not tested.
* The sensors show no fan speed.

## 🧩 Other dv5 laptops

Models with Intel CPU and NVIDIA graphics *might* work: **nobody has tried**. The DSDT is for BIOS F.21 of the dv5-1170el only. AMD models are out of scope.

## 🍎 Apple proprietary files

This repository contains two old Apple components, needed by this laptop and included unmodified:

* `HfsPlusLegacy.efi` (HFS+ driver for the boot loader)
* `AppleRTL8169Ethernet.kext` (Ethernet driver from OS X 10.6.8)

They are **Apple proprietary, removed immediately on request**. Nothing else from Apple is included.

## 📝 License and legal

The project's own scripts and documents are under the [MIT License](LICENSE). Drivers, Clover and the DSDT keep their own licenses: see [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md). Everything is supplied **as is, without warranty**.

Independent hobby project, **not affiliated with, sponsored or endorsed by** Apple, HP, Intel, NVIDIA or any other company named here. Names, trademarks and the product picture identify hardware and compatibility targets only. Obtain OS X legally and follow its license terms, including its hardware restrictions.

See also [CONTRIBUTING.md](CONTRIBUTING.md), [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) and [SECURITY.md](SECURITY.md).

## 🙏 Acknowledgements

* The [Clover](https://sourceforge.net/projects/cloverefiboot/) team.
* The authors of FakeSMC / HWSensors, VoodooHDA, VoodooPS2Controller, ACPIBatteryManager, itlwm, VoodooSDHCI and createOSXinstallPkg.
* Mattia: project integration and all hardware testing; development assisted by AI coding tools.

Also for this laptop: [OS X Snow Leopard on HP dv5](https://github.com/matti157/osx-snow-leopard-on-hp-DV5).

# The DSDT, explained

The **DSDT** is a table inside the BIOS. It tells the operating system which devices are on the motherboard, where they are, and how to switch them on, put them to sleep or read them. It is written for the hardware of one laptop model and for one BIOS version.

HP wrote this one with Windows in mind, and a few parts do not suit OS X. This page explains the four parts that were changed, then gives a guided tour of the rest.

| File | Contents |
| --- | --- |
| [`DSDT-HP-dv5-1170el-F21.aml`](../acpi/DSDT-HP-dv5-1170el-F21.aml) | The table the boot loader uses |
| [`DSDT-HP-dv5-1170el-F21.dsl`](../acpi/DSDT-HP-dv5-1170el-F21.dsl) | The same table as readable source |
| [`HPET-device-replacement.asl`](../acpi/HPET-device-replacement.asl) | The new timer device alone |

**Contents:** [What was changed](#what-was-changed) · [Can I use it?](#can-i-use-it) · [Take one fix into your own table](#take-one-fix-into-your-own-table) · [Guided tour](#guided-tour-of-the-table) · [Notes](#notes)

## What was changed

### 1. Sixth USB controller: the sleep fix

```
Device (UHC5)
{
    Name (_ADR, 0x001D0003)    // HP wrote 0x001A0002
}
```

`_ADR` is the position on the PCI bus: device `1D`, function `3`. HP wrote `1A.2`, where nothing exists. OS X took the real controller for an add-on card and waited for it forever when going to sleep.

**Result:** sleep and wake work on 10.6.8 and 10.7.5. This is a plain error in the BIOS, explained in [HP-BIOS-USB-SLEEP-BUG.md](HP-BIOS-USB-SLEEP-BUG.md). [Source](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L6894)

### 2. HPET timer: interrupt 23

```
Device (HPET)
{
    Name (_STA, 0x0F)                       // always present
    Name (_CRS, ResourceTemplate ()
    {
        IRQNoFlags () {0,8,11}
        Interrupt (...) { 0x17 }            // 0x17 = 23
        Memory32Fixed (ReadWrite, 0xFED00000, 0x00000400)
    })
}
```

The HPET is the precise timer of the chipset. In HP's version the BIOS could hide it or move it, and it used only interrupt 8. Here it is always present, at a fixed address, and it also has interrupt 23.

**Result:** the Mac OS X installer stopped freezing. The reason is a hypothesis: a conflict between the timer and the USB controllers. [Source](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L5388)

### 3. Graphics card: renamed `GFX0`

```
Device (PEGP)             // the PCI Express slot of the graphics card
{
    Device (GFX0)         // HP called it VGA
```

OS X has a power profile for the graphics card of the MacBookPro5,3, the Mac model this project uses. It looks for a card called `GFX0`. The 47 lines that mention the old name were changed too.

**Result:** Apple's graphics power management (`AGPM`) attaches to the card. [Source](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L4253)

### 4. Battery: 16-bit values split in two

```
MBR0, 8,  MBR1, 8,        // HP: MBRM, 16   remaining charge
MBC0, 8,  MBC1, 8,        // HP: MBCV, 16   voltage
SMW8, 8,  SMW9, 8         // HP: SMW0, 16   data from the battery bus

Method (B1B2, 2, NotSerialized)
{
    Return ((Arg0 | (Arg1 << 0x08)))        // puts the two halves together
}
```

The battery is read through the embedded controller, a small chip that also handles the temperature and the special keys. OS X can read its memory only one byte at a time, so each 16-bit value became two bytes, and `B1B2` joins them again.

**Result: untested.** The test laptop has no battery. [Fields](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L5741) · [`B1B2`](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L25)

## Can I use it?

| Your laptop | What to do |
| --- | --- |
| dv5-1170el, BIOS **F.21**, 4 GB of RAM | Use the file as it is. It does not depend on this project |
| Same laptop, different amount of RAM | Compare the addresses first, see below |
| Another BIOS version or another model | Do **not** load it. Take only the fix you need into your own table |

**Why the RAM matters.** Two memory areas have fixed addresses, `MBOX` at `0xBDFBEC18` and `NVST` at `0xBDFBEED4`. The BIOS keeps its settings there. They were read on a laptop with 4 GB and probably move with a different amount of RAM (hypothesis, not tested). Look for the same two names in your own table: if the addresses differ, do not use this file.

To load it with Clover, copy it to `EFI/CLOVER/ACPI/patched/` and name it in `ACPI → DSDT → Name`. Turn `FixHPET` off, because the table already contains that fix. With OpenCore it goes in `EFI/OC/ACPI/`; that was not tested here.

## Take one fix into your own table

1. **Get your table.** In the Clover menu press **F4**: the tables are saved in `EFI/CLOVER/ACPI/origin/`. On Linux, copy `/sys/firmware/acpi/tables/DSDT` as root.
2. **Make it readable:** `iasl -d DSDT.aml`.
3. **Change only what you need**, using the examples above. For the USB fix, first compare the addresses in the table with the real ones: [how to check](HP-BIOS-USB-SLEEP-BUG.md).
4. **Compile it:** `iasl DSDT.dsl`. HP's table for the F.21 BIOS already has 7 errors of its own before any change, so here `iasl -f` was needed. Read the list before you force it: no new error should come from your change.
5. **Keep a way back.** Try the new table from a USB stick, or keep a boot loader configuration without it. A wrong DSDT can stop the laptop from starting.

## Guided tour of the table

The source has almost 11,800 lines, but the structure is simple. The names are HP's. The line numbers open the source at the right place.

### General part

| Line | Name | What it is |
| --- | --- | --- |
| [25](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L25) | `B1B2` | Added by this project: joins two bytes |
| [145](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L145) | `MBOX`, `NVST` | Memory areas shared with the BIOS: its settings and the state of the laptop |
| [748](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L748) | `_PR` | The processors: `CPU0` to `CPU3`, of which this Core 2 Duo uses two |
| [916](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L916) | `_PTS`, `_WAK` | What to do just before sleep and just after wake |
| [1146](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L1146) | `_S0`, `_S3`, `_S4` | The power states: on, sleep, hibernation |
| [1178](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L1178) | `_GPE` | Events coming from the hardware |
| [1378](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L1378) | `_TZ` | Temperature of the laptop (`TZ01`) and its limits. The sensor driver reads it here |

### Buttons, lid and power

| Line | Name | What it is |
| --- | --- | --- |
| [1856](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L1856) | `PWRB`, `SLPB` | Power and sleep buttons |
| [1861](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L1861) | `LID0` | The lid: open or closed |
| [1948](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L1948) | `ACAD` | The power adapter |
| [1976](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L1976) | `BAT0` | The battery. **Changed** (4) |

### The PCI bus: `PCI0`

Most of the table is here, from [line 2173](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L2173) on. The address is *device.function*, as in `lspci`.

| Line | Name | Address | What it is on this laptop |
| --- | --- | --- | --- |
| [2208](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L2208) | `_INI` | | Runs at startup and asks which system is starting. HP knows about Linux and some versions of Windows, not about OS X |
| [2636](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L2636) | `_PRT` | | Which interrupt each device uses |
| [3066](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L3066) | `OVGA` | 02.0 | Intel graphics, for models that have it. Not present here |
| [4220](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L4220) | `PEGP` → `GFX0` | 01.0 | NVIDIA GeForce 9600M GT, with its outputs `CRT`, `LCD` and `HDMI`. **Changed** (3) |
| [4598](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L4598) | `LPC` | 1F.0 | Bridge to the slower devices, see below |
| [6661](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L6661) | `UHC0`–`UHC2`, `EHC1` | 1D.0–2, 1D.7 | First group of USB ports: 1.1 and 2.0 |
| [6884](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L6884) | `UHC3`–`UHC5`, `EHC2` | 1A.0–1, 1D.3, 1A.7 | Second group. `UHC5` **changed** (1) |
| [6963](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L6963) | `SBUS` | 1F.3 | SMBus, a small service bus |
| [7230](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L7230) | `EXP1` | 1C.0 | PCI Express port of the Wi-Fi card (Intel 5100) |
| [7341](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L7341) | `EXP2` | 1C.1 | Port of the Ethernet chip (Realtek RTL8168) |
| [7744](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L7744) | `EXP5` | 1C.4 | Port of the JMicron chip: `J380` FireWire, `J381` and `J382` SD card reader, `J383` Memory Stick, `J384` xD |
| [8160](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L8160) | `SAT0` | 1F.2 | SATA controller for the disk and the DVD drive |

The audio controller (1B.0) and the Wi-Fi card itself have no entry of their own. OS X finds them directly on the PCI bus.

### Inside `LPC`: the classic PC parts

| Line | Name | What it is |
| --- | --- | --- |
| [4626](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L4626) | `LNKA`–`LNKH` | The eight interrupt lines shared by the PCI devices |
| [5318](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L5318) | `DMAC`, `RTC`, `PIC`, `TIMR` | DMA, clock, old interrupt controller, old timer |
| [5388](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L5388) | `HPET` | The precise timer. **Changed** (2) |
| [5594](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L5594) | `KBC`, `MOUE` | Built-in keyboard and touchpad, connected as PS/2 devices |
| [5664](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L5664) | `EC0` | The embedded controller: battery, temperature, special keys. Its battery fields were **changed** (4) |
| [6048](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L6048) | `EC0` → `_Q15` | Runs when you touch the wireless button. The `_Qxx` methods are the signals sent by the embedded controller |
| [6419](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L6419) | `CIR0`, `TPM` | Infrared receiver and security chip |

### HP extras

| Line | Name | What it is |
| --- | --- | --- |
| [9521](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L9521) | `WMID` | The channel used by HP's programs for Windows |
| [11417](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L11417) | `ACEL` | HP device `HPQ0004`, for the motion sensor that protects the disk |
| [11564](../acpi/DSDT-HP-dv5-1170el-F21.dsl#L11564) | `QBTN` … `TBTN` | Quick-launch buttons |

## Notes

* **Tested only** on the dv5-1170el with BIOS F.21 and 4 GB of RAM.
* **Checksum.** SHA-256 of the current `.aml`: `ea2d89380b77fa8873eb0c89b3a7c2bea98f035223333429ac47b99895f4528a`. `makeusb.sh` checks it and stops if it is different.
* **Older version.** The table without the sleep fix has SHA-256 `077f297b1f65a48e651393ae1e2190923ff35fe2bb633abd7df26fd39a96f4b2`.
* **Origin.** It was made from HP's own table, read from the test laptop. Rebuilding it from that copy did not give the same file byte for byte, so use the file as it is.
* **Rights.** The original table belongs to HP. This version is published to preserve a discontinued laptop, and will be removed if the rights holder objects.

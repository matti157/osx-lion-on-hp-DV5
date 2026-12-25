# The stick that corrupted itself

Twice, during development, the stick stopped booting: a blinking cursor where Clover should start.

## Symptom
The boot loader no longer found its own file on partition 2 (`CLOVER`, FAT32).

## What was measured
The damaged stick was compared, block by block, with the image it had been written from.

* Partition 1 was not looked at in that comparison; partition 3 had only ordinary changes made by OS X.
* The damage on partition 2 was one window: **sectors 2080..2207** of the partition (in the layout of that stick), 64 KiB at the start of the data area. It holds the root folder and the beginning of `/boot`.
* The window started **16 KiB past a 64 KiB boundary** of the stick: exactly the size of the shift.
* Inside it the data was **shifted by 32 sectors (16 KiB)**: what belonged at 2080 was found at 2112. The last 16 KiB of the original content were lost.
* Both copies of the FAT were identical and consistent, and files written elsewhere were where they should be.

## What is known about the writer
* That window is exactly **page 0 of the data cache** of the FAT driver Clover uses (`EnhancedFatDxe` writes whole 64 KiB pages).
* The last change visible on the damaged partition is a folder date written in the clock Clover uses (UTC), not the one of the OS X installer.
* In an emulator (QEMU), with its debug log on, **Clover rewrote that page hundreds of times in a single boot** (up to 748). With the log off it wrote nothing at all.

## What caused the shift: not known
These are hypotheses, **none proven**:
* a fault in the USB write path of Clover's own EHCI driver, or in the chipset (16 KiB is the size of one EHCI transfer descriptor buffer);
* a fault of the stick's flash controller.

A BIOS fault was suspected first and then dropped: the stick boots Clover with boot6, which uses its own USB drivers and not the BIOS disk service. An earlier, similar looking failure (its image was not kept) happened after files had been written from a PC, with no OS X involved, which does not fit neatly with the explanations above.

## What the project does about it
If nothing writes, nothing gets damaged.

* Clover's debug log is off (`Debug=false`), so Clover writes nothing while booting (checked in the emulator).
* As a precaution the data area of partition 2 now **starts on a 64 KiB boundary**. It costs almost nothing; whether it helps is unknown (**effectiveness unproven**).
* The reserve, if the log has to be turned on again (`config-debug` in Clover's Options menu, used once on the laptop, or `--clover-log`, **untested** there), gives up the first measure.
* Partition 2 has MBR type **`ef`**, which OS X does not mount (from reading Lion's system files, not yet seen on the laptop). The stick still boots in the emulator; Clover shows one extra tool icon for that partition. `P2_TYPE=0c` gives plain FAT32.
* The folders OS X likes to create (`.fseventsd`, `.Trashes`) already exist, and indexing is disabled.
* `makeusb.sh --verify` compares a used stick with what was written, and reports this window by name.

Making the log impossible to create (a file in place of the `misc` folder) was also tried: Clover crashed with it in the emulator.

**These measures are not yet confirmed** by repeated boots on the laptop.

# ACPI (DSDT) notes

`acpi/DSDT-HP-dv5-1170el-F21.aml` is the BIOS DSDT of the HP Pavilion dv5-1170el (**BIOS F.21**) with two changes:

1. **HPET**: the HPET interrupt is assigned to GSI 23 (suspected to avoid an HPET/USB interrupt conflict; hypothesis).
2. **UHC5**: the address of the sixth USB 1.1 controller is corrected from `0x001A0002` to `0x001D0003`. This is an error in the HP BIOS and it was the cause of the **sleep hang**. Full explanation: [HP-BIOS-USB-SLEEP-BUG.md](HP-BIOS-USB-SLEEP-BUG.md).

`acpi/DSDT-HP-dv5-1170el-F21.dsl` is its decompiled source and `acpi/HPET-device-replacement.asl` the replacement HPET device. In the Clover configurations `FixHPET` is **off** because the table already contains the fix.

* SHA-256 of the current `.aml` (both changes): `ea2d89380b77fa8873eb0c89b3a7c2bea98f035223333429ac47b99895f4528a`.
* SHA-256 of the previous `.aml` (HPET change only, sleep hangs): `077f297b1f65a48e651393ae1e2190923ff35fe2bb633abd7df26fd39a96f4b2`.
* Tested only on BIOS F.21 of this model. A DSDT is specific to a BIOS version: check before using it on another BIOS or machine.
* It is not tied to these scripts: you can load it from Clover (`ACPI/patched/DSDT.aml`), OpenCore or an initrd override.
* The table is a derivative of HP's firmware table, published here for preservation of a discontinued machine. If the rights holder objects, it will be removed.
* `makeusb.sh` always uses this file and refuses to run if its checksum differs.
* How the patch was originally produced is **not reproduced**: a table regenerated from the Clover ORIGIN dump with the same replacement did not match this file byte for byte (untested alternative; use the file as shipped).

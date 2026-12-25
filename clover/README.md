# Clover r5176 (bundled for convenience and preservation)

`CloverV2-5176.zip` is the **official, unmodified** Clover EFI bootloader release r5176, taken from <https://sourceforge.net/projects/cloverefiboot/files/5176/>.

* SHA-256: `bb1949365a3d169ae416603bbba222e509a02509144fad46b2cfe03c39da7036`
* **No patches were applied by this project.** The Clover files the scripts use are listed with their checksums in `../config/clover-r5176.sha256` and verified on every run.
* It is shipped as a convenience to the community and to preserve a release that is hard to find; this project makes no claim on it.

`drivers/HfsPlusLegacy.efi` is **not** part of Clover: it is Apple's HFS+ driver for legacy boot, **Apple proprietary, removed immediately on request** (see [THIRD-PARTY-NOTICES.md](../THIRD-PARTY-NOTICES.md)).

**Credits.** Clover is the work of its authors and contributors, the *Clover EFI bootloader* project (Slice and the Clover team, with the many developers of EDK II / TianoCore that it builds on). Thank you for a bootloader that still starts a 2009 laptop. Its license terms are those of the [upstream project](https://github.com/CloverHackyColor/CloverBootloader) (BSD 2-Clause, copy in [`../licenses/Clover-BSD-2-Clause.txt`](../licenses/Clover-BSD-2-Clause.txt); some parts carry their own notices). The MIT license of this repository does not apply to it.

If you can, support the upstream project.

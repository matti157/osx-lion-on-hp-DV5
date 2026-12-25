# Third-party components

The MIT [license](LICENSE) covers this project's own scripts and documents only. Everything below keeps its own license and copyright. These files are **bundled for preservation**, since some original download locations are partly gone. If a rights holder objects, the file will be removed.

## Apple proprietary files, removed immediately on request

Two old Apple components are included because OS X Lion on this laptop needs them and there is no working replacement here. They are unmodified. This project claims no right on them.

| File | What it is | Why |
| --- | --- | --- |
| `clover/drivers/HfsPlusLegacy.efi` | Apple's HFS+ driver for legacy boot, as distributed in [OcBinaryData](https://github.com/acidanthera/OcBinaryData) | Clover's free HFS+ driver was very slow and crashed on this laptop |
| `kexts/AppleRTL8169Ethernet.kext` | Ethernet driver of OS X 10.6.8 | Lion has no driver for this Realtek chip |

Both are also inside `postinstall-pkg/dv5-postinstall.pkg`. Apple's installer is **not** included: you download it from Apple.

## Other components

License texts are in [`licenses/`](licenses/). "Unchanged" means the binary is the one published upstream.

| Component | Version | Authors | License | Origin and source code | Changes here |
| --- | --- | --- | --- | --- | --- |
| Clover EFI bootloader (`clover/`) | r5176 | Slice and the Clover team | [BSD 2-Clause](licenses/Clover-BSD-2-Clause.txt); some parts carry their own notices | [official archive](https://sourceforge.net/projects/cloverefiboot/files/5176/), [source](https://github.com/CloverHackyColor/CloverBootloader) | none |
| FakeSMC | 6.11.1328 | netkas and the HWSensors team | netkas license: **no commercial redistribution** (below) | [HWSensors](https://sourceforge.net/projects/hwsensors/) | none, official release binary |
| ACPISensors, CPUSensors, GPUSensors (HWSensors) | 6.11.1328 | slice, kozlek and others | [GPL version 3](licenses/GPL-3.0.txt) | [source, tag `6.11`](https://github.com/Cozmonat/HWSensors/tree/6.11) | **rebuilt for Lion** with [`tools/build-hwsensors-clt.sh`](tools/build-hwsensors-clt.sh); the only added file is `version.h` |
| VoodooPS2Controller | 1.9.2 | Apple, turbo, mackerintel, Slice, RehabMan and others | [Apple Public Source License 2.0](licenses/APSL-2.0.txt) | [source](https://github.com/RehabMan/OS-X-Voodoo-PS2-Controller) | `LocationID` added to the plug-ins' `Info.plist`; binaries unchanged |
| ACPIBatteryManager | 1.50 | Apple, gsly, RehabMan, zprood | [Apple Public Source License 2.0](licenses/APSL-2.0.txt) | [source](https://github.com/RehabMan/OS-X-ACPI-Battery-Driver) | none |
| VoodooHDA | 2.8.9 | autumnrain, Slice, zenith432; based on FreeBSD's `hdac` driver | "Public Domain" on the project page (source headers not checked) | [project](https://sourceforge.net/projects/voodoohda/), [source](https://sourceforge.net/p/voodoohda/code/) | none |
| JMicronSDHC (build of VoodooSDHCI) | 1.1d1 | VoodooSDHCI authors; dv5 port by the maintainer of this project | [GPL version 2 or later](licenses/GPL-2.0.txt) | [source](https://github.com/matti157/hp-dv5-jmicron-sdhc-osx), based on [VoodooSDHCI](https://github.com/coolstar/VoodooSDHCI) | dv5 port, [listed here](https://github.com/matti157/hp-dv5-jmicron-sdhc-osx/blob/main/MODIFICATIONS.md) |
| WiFiHpDV5Intel5XXXWithButton | 2.0.0, Lion build | OpenIntelWireless (itlwm), mercurysquad (Voodoo80211); dv5 port by the maintainer of this project | [GPL version 2](licenses/GPL-2.0.txt), with [BSD](licenses/Voodoo80211.txt) and [APSL 1.1](licenses/APSL-1.1.txt) parts and [Intel firmware](licenses/Intel-firmware.txt) | [source and release](https://github.com/matti157/hp-dv5-osx-intel-wifi-airport-with-touch-button/tree/v2.0.0), based on [itlwm](https://github.com/OpenIntelWireless/itlwm) | dv5 and Lion port, [listed here](https://github.com/matti157/hp-dv5-osx-intel-wifi-airport-with-touch-button/blob/v2.0.0/MODIFICATIONS.md); binary of the 2.0.0 release |

The Wi-Fi driver contains Intel's firmware for the card. It is redistributed unmodified under [Intel's terms](licenses/Intel-firmware.txt).

`acpi/DSDT-HP-dv5-1170el-F21.aml` is a derivative of HP's BIOS F.21 table (see [docs/ACPI.md](docs/ACPI.md)).

The package installation trick (`OSInstall.collection`) is the one of [createOSXinstallPkg](https://github.com/munki/createOSXinstallPkg) by Greg Neagle (Apache-2.0). Thank you.

### FakeSMC license notice

```
Copyright (c) 2009 netkas. All rights reserved.

Redistribution and use in binary form for direct or indirect commercial purposes, with or without
modification, is stricktly forbidden.
Redistributions in binary form for non-commercial purposes must reproduce the above license notice,
this list of conditions and the following disclaimer in the documentation and/or other materials
provided with the distribution.
Redistribution and use in source form for direct or indirect commercial purposes, with or without
modification, is stricktly forbidden.
Redistributions in source form for non-commercial purposes must reproduce the above license notice,
this list of conditions and the following disclaimer in the documentation and/or other materials
provided with the distribution.
Neither the names of fakesmc copyright owner nor the names of its contributors may be used to
endorse or promote products derived direct or indirect from this software.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND ANY EXPRESS OR
IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND
FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT OWNER OR
CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE,
DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER
IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT
OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
```

Apple, Mac OS X, OS X, Lion and other names are trademarks of their owners and are used only to identify compatibility. This project is not affiliated with or endorsed by them.

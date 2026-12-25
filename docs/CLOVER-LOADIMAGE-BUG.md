# The Clover driver that crashed with the log off

**Symptom.** On the test laptop, choosing *Macintosh HD* gave `X64 Exception 0E` in Clover when the debug log was off (`Debug=false`). With the log on it started.

**Cause.** Clover r5176 ships `OsxFatBinaryDrv.efi` in `drivers/off/`, that is, switched off. This project copied it into `drivers/BIOS/`. In `Protocols/OsxFatBinaryDrv/OsxFatBinaryDrv.c`, function `OvrLoadImage`:

```c
EFI_FILE_INFO *FileInfo;          /* never set if the caller passes SourceBuffer */
...
if (FileInfo) {
  gBS->FreePool(FileInfo);        /* frees whatever was on the stack */
}
```

`FileInfo` gets a value only inside `while (SourceBuffer == NULL)`. OpenCore, built into `CLOVERX64.efi`, reads `boot.efi` itself and passes it as `SourceBuffer`. The leftover value on the stack was then freed: a small number such as `0x0C` means a page fault in the memory manager. What is left there depends on the code that ran before, which is why turning the log on (or starting the installer) hid it.

**Fix.** The driver is not needed: OpenCore already handles Apple's "fat" binaries. The scripts no longer copy it, and `tools/checkimage.py` and `tools/checkpkg.py` fail if it comes back. Clover's files are unmodified.

**Tested.** On the laptop (internal disk, log off): three starts out of three with the driver removed. In QEMU: with the driver it crashed every time, without it never. With a stick made by these scripts, a complete installation then worked on the laptop, and *Boot Mac OS X from Macintosh HD* in the stick's menu started the installed system with no exception.

**Upstream.** Anyone who enables the driver can hit this. The one-line fix is to initialise the variable: `EFI_FILE_INFO *FileInfo = NULL;`. To report it: <https://github.com/CloverHackyColor/CloverBootloader/issues>, with the file, the function and the lines above.

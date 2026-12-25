#!/usr/bin/env bash
# clover_files.sh - shared by makeusb.sh and postinstall-pkg/buildpkg.sh (meant to be sourced).
# The caller sets ROOT (repository folder). Verifies the bundled Clover files and assembles the
# folder that installclover.sh copies to the internal disk.

CLOVER_ZIP_SHA256=bb1949365a3d169ae416603bbba222e509a02509144fad46b2cfe03c39da7036
DSDT_NAME=DSDT-HP-dv5-1170el-F21.aml
DSDT_SHA256=ea2d89380b77fa8873eb0c89b3a7c2bea98f035223333429ac47b99895f4528a
INTERNAL_KEXTS="FakeSMC VoodooPS2Controller ACPISensors CPUSensors GPUSensors"

verify_repo_files() {
    echo "$CLOVER_ZIP_SHA256  $ROOT/clover/CloverV2-5176.zip" | sha256sum -c --status ||
        { echo "ERROR: clover/CloverV2-5176.zip is damaged or changed: download the repository again" >&2; return 1; }
    echo "$DSDT_SHA256  $ROOT/acpi/$DSDT_NAME" | sha256sum -c --status ||
        { echo "ERROR: acpi/$DSDT_NAME is damaged or changed: download the repository again" >&2; return 1; }
    (cd "$ROOT" && grep -v '^#' config/drivers.sha256 | sha256sum -c --quiet) || return 1
    (cd "$ROOT/config" && sha256sum -c --quiet configs.sha256) || return 1
    (cd "$ROOT/kexts" && grep -v '^#' "$ROOT/config/kexts.sha256" | sha256sum -c --quiet) || return 1
}

extract_clover() { # DEST -> sets CV
    mkdir -p "$1"
    unzip -q -o "$ROOT/clover/CloverV2-5176.zip" -d "$1"
    (cd "$1" && grep -v '^#' "$ROOT/config/clover-r5176.sha256" | grep -v VBoxHfs | sha256sum -c --quiet) ||
        { echo "ERROR: files from the Clover archive do not match config/clover-r5176.sha256" >&2; return 1; }
    CV=$1/CloverV2
}

# No OsxFatBinaryDrv.efi: its uninitialised pointer crashes Clover (docs/CLOVER-LOADIMAGE-BUG.md).
copy_drivers() { # DEST_EFI_CLOVER (needs CV)
    mkdir -p "$1/drivers/BIOS"
    cp "$CV/EFI/CLOVER/drivers/BIOS/EnglishDxe.efi" \
       "$CV/EFI/CLOVER/drivers/off/UEFI/HID/Ps2MouseDxe.efi" \
       "$ROOT/clover/drivers/HfsPlusLegacy.efi" "$1/drivers/BIOS/"
}

copy_kexts() { # DEST name... (contents only, no ownership or mode from the source)
    local d=$1 k; shift
    mkdir -p "$d"
    for k in "$@"; do cp -R --no-preserve=ownership "$ROOT/kexts/$k.kext" "$d/"; done
}

assemble_internal() { # DEST (needs CV): Clover for the internal disk plus an MD5 MANIFEST
    local d=$1 e=$1/EFI/CLOVER
    mkdir -p "$d/BootSectors" "$e/ACPI/patched" "$e/kexts/Other"
    cp "$CV/Bootloaders/x64/boot7" "$d/boot"
    cp "$CV/BootSectors/boot0af" "$CV/BootSectors/boot1f32" "$d/BootSectors/"
    cp "$CV/EFI/CLOVER/CLOVERX64.efi" "$e/"
    copy_drivers "$e"
    cp "$ROOT/config/clover-internal.plist" "$e/config.plist"
    cp "$ROOT/acpi/$DSDT_NAME" "$e/ACPI/patched/"
    # shellcheck disable=SC2086
    copy_kexts "$e/kexts/Other" $INTERNAL_KEXTS
    (cd "$d" && find . -type f ! -name MANIFEST | sed 's#^\./##' | LC_ALL=C sort | while IFS= read -r f; do
        printf '%s %s\n' "$(md5sum < "$f" | cut -d' ' -f1)" "$f"; done) > "$d/MANIFEST"
}

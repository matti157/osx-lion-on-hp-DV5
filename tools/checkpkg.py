#!/usr/bin/env python3
"""checkpkg.py - check that the committed dv5-postinstall.pkg matches the files of the repository.

The package is committed already built (building it needs bomutils), so this catches a source
file that was changed without rebuilding it. Run from anywhere; exit 1 on any difference.
"""
import gzip
import os
import struct
import sys
import xml.etree.ElementTree as ET
import zlib

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PKG = os.path.join(ROOT, 'postinstall-pkg', 'dv5-postinstall.pkg')
SHARE = 'usr/local/share/hp-dv5/'


def xar_files(path):
    with open(path, 'rb') as f:
        raw = f.read()
    _, header, _, toc_size, _, _ = struct.unpack('>4sHHQQI', raw[:28])
    toc = ET.fromstring(zlib.decompress(raw[header:header + toc_size]))
    heap = header + toc_size
    files = {}
    for entry in toc.find('toc').findall('file'):
        data = entry.find('data')
        start = heap + int(data.findtext('offset'))
        blob = raw[start:start + int(data.findtext('length'))]
        if 'gzip' in data.find('encoding').get('style'):
            blob = zlib.decompress(blob, 47)
        files[entry.findtext('name')] = blob
    return files


def cpio_files(blob):
    """Regular files of an odc cpio archive: {path: content}."""
    data, pos, files = gzip.decompress(blob), 0, {}
    while True:
        head = data[pos:pos + 76]
        if head[:6] != b'070707':
            sys.exit('bad cpio header')
        mode, namesize, size = int(head[18:24], 8), int(head[59:65], 8), int(head[65:76], 8)
        name = data[pos + 76:pos + 76 + namesize - 1].decode()
        pos += 76 + namesize
        if name == 'TRAILER!!!':
            return files
        if mode & 0o170000 == 0o100000:
            files[name[2:] if name.startswith('./') else name] = data[pos:pos + size]
        pos += size


def source_of(name):
    """Repository file that a payload file was copied from, or None for generated files."""
    if name.startswith('kexts/') and '.kext/' in name:
        return name
    if name in ('installclover.sh', 'nobtsetup.sh', 'atapi-lion-patch.sh'):
        return 'scripts/installer/' + name
    prefix = 'clover-internal/EFI/CLOVER/'
    if name.startswith(prefix):
        rest = name[len(prefix):]
        if rest == 'config.plist':
            return 'config/clover-internal.plist'
        if rest.startswith('ACPI/patched/'):
            return 'acpi/' + rest[len('ACPI/patched/'):]
        if rest.startswith('kexts/Other/'):
            return 'kexts/' + rest[len('kexts/Other/'):]
        if rest == 'drivers/BIOS/HfsPlusLegacy.efi':
            return 'clover/drivers/HfsPlusLegacy.efi'
    return None


def main():
    parts = xar_files(PKG)
    payload = cpio_files(parts['Payload'])
    scripts = cpio_files(parts['Scripts'])
    problems, checked = [], 0

    def compare(label, content, path):
        full = os.path.join(ROOT, path)
        if not os.path.isfile(full):
            problems.append('%s: no source %s' % (label, path))
            return
        with open(full, 'rb') as f:
            if f.read() != content:
                problems.append('%s differs from %s' % (label, path))

    compare('postinstall', scripts['postinstall'], 'postinstall-pkg/src/scripts/postinstall')
    for name, content in payload.items():
        if not name.startswith(SHARE):
            problems.append('unexpected file in the payload: ' + name)
            continue
        source = source_of(name[len(SHARE):])
        if source:
            compare(name, content, source)
            checked += 1
    # crashes Clover (docs/CLOVER-LOADIMAGE-BUG.md)
    problems += ['forbidden driver in the payload: ' + n for n in payload if 'osxfatbinarydrv' in n.lower()]
    for p in problems:
        print(p)
    if problems:
        print('Rebuild the package: postinstall-pkg/buildpkg.sh')
        return 1
    print('dv5-postinstall.pkg matches the repository (%d payload files compared)' % checked)
    return 0


if __name__ == '__main__':
    sys.exit(main())

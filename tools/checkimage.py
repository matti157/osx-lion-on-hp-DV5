#!/usr/bin/env python3
"""checkimage.py IMAGE [HFS_VOLUME] - structural checks of an image made with makeusb.sh --image.

Prints OK/FAIL lines, exit 1 on failure. With HFS_VOLUME (the install volume extracted from Apple's
installer) partition 1 is compared by size and volume geometry: its bytes legitimately differ,
because makeusb.sh adds the post-install package to it.
"""
import os
import struct
import subprocess
import sys
import zipfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
if len(sys.argv) not in (2, 3):
    sys.exit(__doc__)
image = sys.argv[1]
bad = 0


def ok(condition, message):
    global bad
    print(('OK   ' if condition else 'FAIL ') + message)
    bad += not condition


def chs(lba):
    c = lba // (255 * 63)
    if c > 1023:
        return bytes([0xFE, 0xFF, 0xFF])
    return bytes([(lba // 63) % 255, (lba % 63 + 1) | ((c >> 2) & 0xC0), c & 0xFF])


def read(offset, length):
    with open(image, 'rb') as f:
        f.seek(offset)
        return f.read(length)


clover = zipfile.ZipFile(os.path.join(ROOT, 'clover', 'CloverV2-5176.zip'))
mbr = read(0, 512)
ok(mbr[510:512] == b'\x55\xaa', 'MBR signature')
ok(mbr[:440] == clover.read('CloverV2/BootSectors/boot0af')[:440], 'MBR code is boot0af')
parts = []
for i in range(4):
    e = mbr[446 + 16 * i:462 + 16 * i]
    parts.append((e[0], e[4]) + struct.unpack_from('<II', e, 8) + (e,))
p1, p2, p3 = parts[:3]
ok((p1[:2], p2[0], p2[1] in (0xEF, 0x0C), p3[:2], parts[3][1]) == ((0, 0xAF), 0x80, True, (0, 0x0C), 0),
   'partitions: HFS+, CLOVER (active, type %02x), DV5DATA' % p2[1])
for n, (_, _, start, size, e) in enumerate(parts[:3], start=1):
    ok(start % 2048 == 0 and e[1:4] == chs(start) and e[5:8] == chs(start + size - 1),
       'P%d aligned to 1 MiB, CHS 255x63' % n)
ok(p2[2] >= p1[2] + p1[3] and p3[2] >= p2[2] + p2[3], 'partitions do not overlap')
ok(os.path.getsize(image) >= (p3[2] + p3[3]) * 512, 'image covers all partitions')
off, length = p1[2] * 512, p1[3] * 512
head, backup = read(off + 1024, 512), read(off + length - 1024, 512)
ok(head[:2] in (b'H+', b'HX') and backup[:2] in (b'H+', b'HX'), 'P1: HFS+ header and backup header')
ok(struct.unpack_from('>I', head, 40)[0] * struct.unpack_from('>I', head, 44)[0] == length,
   'P1: the HFS+ volume fills the partition exactly')
if len(sys.argv) == 3:
    with open(sys.argv[2], 'rb') as f:
        f.seek(1024)
        raw = f.read(512)
    ok(os.path.getsize(sys.argv[2]) == length and raw[40:48] == head[40:48], 'P1: same size and geometry as the source volume')
pbr = read(p2[2] * 512, 512)
boot1 = clover.read('CloverV2/BootSectors/boot1f32')
ok(pbr[:3] == boot1[:3] and pbr[90:] == boot1[90:] and pbr[82:90] == b'FAT32   ', 'P2 boot record is boot1f32 on FAT32')
ok(struct.unpack_from('<I', pbr, 28)[0] == p2[2], 'P2 hidden sectors')
data = p2[2] + struct.unpack_from('<H', pbr, 14)[0] + pbr[16] * struct.unpack_from('<I', pbr, 36)[0]
ok(data % 128 == 0, 'P2 data area starts on a 64 KiB boundary (sector %d)' % data)
pbr3 = read(p3[2] * 512, 512)
ok(pbr3[82:90] == b'FAT32   ' and struct.unpack_from('<I', pbr3, 28)[0] == p3[2], 'P3 is FAT32, hidden sectors')
# OsxFatBinaryDrv.efi crashes Clover (docs/CLOVER-LOADIMAGE-BUG.md): it must be nowhere (needs mtools)
for label, part, folder in (('P2', p2, '::/EFI/CLOVER/drivers'), ('CLOVER-INTERNAL', p3, '::/CLOVER-INTERNAL')):
    listing = subprocess.run(['mdir', '-/', '-b', '-i', '%s@@%d' % (image, part[2] * 512), folder],
                             stdout=subprocess.PIPE, universal_newlines=True, env=dict(os.environ, MTOOLS_SKIP_CHECK='1'))
    names = listing.stdout.lower()
    ok(listing.returncode == 0 and 'hfspluslegacy.efi' in names and 'osxfatbinarydrv' not in names,
       '%s: drivers present, no OsxFatBinaryDrv.efi' % label)
sys.exit(1 if bad else 0)

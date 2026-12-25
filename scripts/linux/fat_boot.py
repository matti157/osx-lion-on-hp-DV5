#!/usr/bin/env python3
"""FAT32 helpers for the Clover boot partition.

  fat_boot.py check-contiguous PARTITION        verify that /boot is one contiguous cluster chain
  fat_boot.py write-pbr PARTITION boot1f32 N     write Clover's boot1f32 into the partition boot
                                                 record, keeping the BPB, and set 'hidden sectors' to N
  fat_boot.py fix-mbr-chs DEVICE                 rewrite the CHS fields of the MBR partition table with the
                                                 classic 255-head / 63-sector geometry

sfdisk writes CHS values for a 64-head / 32-sector geometry, the geometry of USB-ZIP drives. The HP
dv5 BIOS (F.21) then does not boot the stick and falls through to the internal disk. With the 255 x 63
geometry (FE FF FF beyond cylinder 1023) the same stick boots. Only CHS bytes change: LBA values,
types, the active flag, the boot code and the signature are left untouched.

boot1f32 loads the file 'boot' from the root directory of the FAT32 partition, so that file must
be stored contiguously and the BPB must stay intact.
"""
import struct
import sys


def read_bpb(dev):
    with open(dev, 'rb') as f:
        h = f.read(512)
    if h[510:512] != b'\x55\xaa' or h[82:90] != b'FAT32   ':
        sys.exit('%s is not a FAT32 partition' % dev)
    return h


def check_contiguous(dev):
    h = read_bpb(dev)
    bps = struct.unpack_from('<H', h, 11)[0]
    spc = h[13]
    reserved = struct.unpack_from('<H', h, 14)[0]
    nfats = h[16]
    fatsz = struct.unpack_from('<I', h, 36)[0]
    root = struct.unpack_from('<I', h, 44)[0]
    with open(dev, 'rb') as f:
        f.seek(reserved * bps)
        fat = f.read(fatsz * bps)
        data_off = (reserved + nfats * fatsz) * bps
        csize = bps * spc

        def nxt(c):
            return struct.unpack_from('<I', fat, c * 4)[0] & 0x0FFFFFFF

        cluster, start, size = root, None, 0
        while cluster < 0x0FFFFFF8 and start is None:
            f.seek(data_off + (cluster - 2) * csize)
            block = f.read(csize)
            for o in range(0, len(block), 32):
                e = block[o:o + 32]
                if e[:11] == b'BOOT       ' and e[0] not in (0x00, 0xE5) and not e[11] & 0x08:
                    size = struct.unpack_from('<I', e, 28)[0]
                    start = (struct.unpack_from('<H', e, 20)[0] << 16) | struct.unpack_from('<H', e, 26)[0]
                    break
            cluster = nxt(cluster)
    if start is None:
        sys.exit('/boot not found in the root directory')
    chain = [start]
    while nxt(chain[-1]) < 0x0FFFFFF8:
        chain.append(nxt(chain[-1]))
        if len(chain) > 100000:
            sys.exit('/boot cluster chain is corrupt')
    if any(b != a + 1 for a, b in zip(chain, chain[1:])):
        sys.exit('/boot is NOT contiguous: boot1f32 would not be able to load it')
    if len(chain) * csize < size or (len(chain) - 1) * csize >= size:
        sys.exit('/boot cluster chain does not match its size')
    print('/boot is contiguous: clusters %d..%d (%d bytes)' % (chain[0], chain[-1], size))


def write_pbr(dev, boot1f32_path, hidden):
    new = open(boot1f32_path, 'rb').read()
    if len(new) != 512:
        sys.exit('boot1f32 must be exactly 512 bytes')
    old = read_bpb(dev)
    pbr = bytearray(new[:3] + old[3:90] + new[90:512])
    struct.pack_into('<I', pbr, 28, hidden)
    if pbr[510:512] != b'\x55\xaa':
        sys.exit('boot1f32 has no 0x55AA signature')
    with open(dev, 'r+b', buffering=0) as f:
        f.write(bytes(pbr))
        f.flush()
    with open(dev, 'rb') as f:
        back = f.read(512)
    if back != bytes(pbr):
        sys.exit('PBR read-back mismatch')
    print('boot1f32 written; BPB preserved; hidden sectors = %d' % hidden)


def fix_mbr_chs(dev):
    heads, sectors = 255, 63

    def chs(lba):
        c = lba // (heads * sectors)
        if c > 1023:
            return bytes([0xFE, 0xFF, 0xFF])
        h = (lba // sectors) % heads
        s = lba % sectors + 1
        return bytes([h, s | ((c >> 2) & 0xC0), c & 0xFF])

    with open(dev, 'rb') as f:
        old = f.read(512)
    if old[510:512] != b'\x55\xaa':
        sys.exit('%s has no MBR signature' % dev)
    new = bytearray(old)
    for i in range(4):
        o = 446 + 16 * i
        if old[o + 4] == 0:
            continue
        start, size = struct.unpack_from('<II', old, o + 8)
        new[o + 1:o + 4] = chs(start)
        new[o + 5:o + 8] = chs(start + size - 1)
    if any(old[i] != new[i] for i in list(range(446)) + [510, 511]):
        sys.exit('internal error: change outside the partition table')
    with open(dev, 'r+b', buffering=0) as f:
        f.write(bytes(new))
        f.flush()
    with open(dev, 'rb') as f:
        back = f.read(512)
    if back != bytes(new):
        sys.exit('MBR read-back mismatch')
    print('MBR partition table: CHS fields set for 255 heads x 63 sectors')


if __name__ == '__main__':
    a = sys.argv
    if len(a) == 3 and a[1] == 'check-contiguous':
        check_contiguous(a[2])
    elif len(a) == 5 and a[1] == 'write-pbr':
        write_pbr(a[2], a[3], int(a[4]))
    elif len(a) == 3 and a[1] == 'fix-mbr-chs':
        fix_mbr_chs(a[2])
    else:
        sys.exit(__doc__)

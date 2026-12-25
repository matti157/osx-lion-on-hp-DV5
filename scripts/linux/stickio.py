#!/usr/bin/env python3
"""Device listing, writing and verification for makeusb.sh.

  stickio.py list MIN_BYTES                          usable USB disks: path|bytes|model|serial|contents
  stickio.py manifest OUT HEAD P1:START P2:START P3:START     record the hashes of what will be written
  stickio.py write DEVICE HEAD P1:START P2:START P3:START --manifest M   write, then read back (O_DIRECT)
  stickio.py verify DEVICE_OR_IMAGE MANIFEST         read-only comparison with a manifest

HEAD is the first MiB of the stick (MBR with boot0af). Each partition is given as FILE:START_SECTOR.
verify exits 0 (identical), 3 (only partition 1 or 3 differ) or 1 (MBR or partition 2 differ).
"""
import hashlib
import json
import mmap
import os
import stat
import subprocess
import sys

MIB = 1 << 20
BLOCK = {'P1': MIB, 'P2': 32768, 'P3': MIB}
WINDOW_SECTORS = 128          # first 64 KiB of the data area of P2, where the corruption was seen (docs)
SYSTEM_MOUNTS = ('/', '/boot', '/boot/efi', '/efi', '/home', '/usr', '/var', '/opt', '/srv', '/nix', '/cdrom')
LIVE_PREFIXES = ('/run/archiso', '/run/live', '/run/initramfs', '/lib/live')


def run(*cmd):
    return subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, universal_newlines=True).stdout


# ------------------------------------------------------------------ list
def subtree(node):
    yield node
    for child in node.get('children', []):
        for item in subtree(child):
            yield item


def system_sources():
    """Disks behind the mounted system file systems and the swap areas."""
    sources = []
    with open('/proc/self/mounts') as f:
        for line in f:
            source, target = line.split()[:2]
            if target in SYSTEM_MOUNTS or target.startswith(LIVE_PREFIXES):
                sources.append(source)
    try:
        with open('/proc/swaps') as f:
            sources += [line.split()[0] for line in f.readlines()[1:]]
    except OSError:
        pass
    disks = set()
    for source in sources:
        if not source.startswith('/dev/'):
            continue
        for line in run('lsblk', '-snlpo', 'NAME,TYPE', source.split('[')[0]).splitlines():
            fields = line.split()
            if len(fields) == 2 and fields[1] == 'disk':
                disks.add(fields[0])
    return disks


def serial_of(path):
    for line in run('udevadm', 'info', '--query=property', '--name=' + path).splitlines():
        if line.startswith('ID_SERIAL_SHORT='):
            return line.split('=', 1)[1]
    return ''


def clean(text):
    return ''.join(c for c in (text or '') if c.isprintable() and c != '|').strip()


def list_disks(minimum):
    out = run('lsblk', '-J', '-b', '-p', '-o', 'NAME,TYPE,TRAN,SIZE,MODEL,VENDOR,LABEL,MOUNTPOINT')
    if not out:
        sys.exit('lsblk failed')
    protected = system_sources()
    for disk in json.loads(out)['blockdevices']:
        if disk.get('type') != 'disk' or disk.get('tran') != 'usb' or int(disk.get('size') or 0) < minimum:
            continue
        nodes = list(subtree(disk))
        mounts = [n.get('mountpoint') for n in nodes if n.get('mountpoint')]
        if disk['name'] in protected or any(
                m in SYSTEM_MOUNTS or m == '[SWAP]' or m.startswith(LIVE_PREFIXES) for m in mounts):
            continue
        labels = [clean(n.get('label')) for n in nodes[1:] if n.get('label')]
        contents = ', '.join(labels) if labels else '%d partition(s), no labels' % (len(nodes) - 1)
        model = ' '.join(x for x in (clean(disk.get('vendor')), clean(disk.get('model'))) if x)
        print('%s|%d|%s|%s|%s' % (disk['name'], int(disk['size']), model or 'unknown model',
                                  clean(serial_of(disk['name'])) or 'unknown', contents))


# ------------------------------------------------------------------ manifests
def split_parts(args):
    parts = []
    for number, arg in enumerate(args, start=1):
        path, start = arg.rsplit(':', 1)
        parts.append(('P%d' % number, path, int(start)))
    return parts


def progress(label, done, total, state={}):
    percent = done * 100 // total
    if state.get(label) != percent:
        state[label] = percent
        print('\r    %s: %3d%%' % (label, percent), end='', file=sys.stderr, flush=True)
        if done >= total:
            print(file=sys.stderr)


class Reader:
    """Aligned reads, with O_DIRECT when the target is a block device (bypasses the page cache)."""

    def __init__(self, path):
        block = stat.S_ISBLK(os.stat(path).st_mode)
        self.fd = os.open(path, os.O_RDONLY | (os.O_DIRECT if block else 0))
        self.buffer = mmap.mmap(-1, 4 * MIB)

    def read(self, offset, length):
        view = memoryview(self.buffer)
        got = os.preadv(self.fd, [view[:length]], offset)
        if got != length:
            sys.exit('short read at byte %d (%d of %d): the stick is too small or failing' % (offset, got, length))
        return bytes(view[:length])

    def close(self):
        os.close(self.fd)


def data_start(boot_sector):
    """First sector of the FAT32 data area, relative to the partition (from the BPB)."""
    reserved = int.from_bytes(boot_sector[14:16], 'little')
    return reserved + boot_sector[16] * int.from_bytes(boot_sector[36:40], 'little')


def hashes(reader, base, size, block, label, window_start=None):
    """Hashes of the blocks, plus the hash of the window starting at sector window_start."""
    result, window = [], None
    for offset in range(0, size, 4 * MIB):
        chunk = reader.read(base + offset, min(4 * MIB, size - offset))
        for i in range(0, len(chunk), block):
            result.append(hashlib.sha256(chunk[i:i + block]).hexdigest()[:32])
        if offset == 0 and window_start is not None:
            window = hashlib.sha256(chunk[window_start * 512:(window_start + WINDOW_SECTORS) * 512]).hexdigest()
        progress(label, offset + len(chunk), size)
    return result, window


def make_manifest(out, head, parts):
    with open(head, 'rb') as f:
        first = f.read()
    data = {'format': 1, 'head': hashlib.sha256(first).hexdigest(), 'head_bytes': len(first), 'partitions': []}
    for name, path, start in parts:
        size = os.path.getsize(path)
        reader = Reader(path)
        first = data_start(reader.read(0, 512)) if name == 'P2' else None
        digests, window = hashes(reader, 0, size, BLOCK[name], name, first)
        reader.close()
        entry = {'name': name, 'start': start, 'bytes': size, 'block': BLOCK[name], 'hashes': digests}
        if window:
            entry['window'] = window
            entry['window_start'] = first
        data['partitions'].append(entry)
    with open(out, 'w') as f:
        json.dump(data, f)


def ranges(indexes, sectors):
    out = []
    for i in indexes:
        first, last = i * sectors, (i + 1) * sectors - 1
        if out and out[-1][1] + 1 == first:
            out[-1][1] = last
        else:
            out.append([first, last])
    text = ', '.join('%d..%d' % tuple(r) for r in out[:8])
    return text + (' ...' if len(out) > 8 else '')


def verify(target, manifest):
    with open(manifest) as f:
        data = json.load(f)
    reader = Reader(target)
    bad = set()
    head_ok = hashlib.sha256(reader.read(0, data['head_bytes'])).hexdigest() == data['head']
    print('    MBR and first MiB: %s' % ('OK' if head_ok else 'DIFFERENT'))
    if not head_ok:
        bad.add('MBR')
    for part in data['partitions']:
        name, block = part['name'], part['block']
        # window position from the manifest: the boot sector of a damaged stick is not trusted
        digests, window = hashes(reader, part['start'] * 512, part['bytes'], block, name, part.get('window_start'))
        different = [i for i, (a, b) in enumerate(zip(digests, part['hashes'])) if a != b]
        if different:
            bad.add(name)
            print('    %s: DIFFERENT in %d of %d blocks, sectors (from the start of the partition) %s'
                  % (name, len(different), len(digests), ranges(different, block // 512)))
        else:
            print('    %s: OK' % name)
        if name == 'P2':
            ok = window == part['window']
            first = part['window_start']
            print('    P2 sectors %d..%d (where the known corruption strikes): %s'
                  % (first, first + WINDOW_SECTORS - 1, 'OK' if ok else 'DIFFERENT'))
            if not ok:
                bad.add('P2')
    reader.close()
    if bad & {'MBR', 'P2'}:
        return 1
    return 3 if bad else 0


# ------------------------------------------------------------------ write
def dd(source, device, offset):
    subprocess.check_call(['dd', 'if=' + source, 'of=' + device, 'bs=4M', 'oflag=direct,seek_bytes',
                           'seek=%d' % offset, 'conv=notrunc,fsync', 'status=progress'])


def write(device, head, parts, manifest):
    if not stat.S_ISBLK(os.stat(device).st_mode):
        sys.exit('%s is not a block device' % device)
    try:
        # exclusive claim: nothing can mount a partition of the stick until we close it
        lock = os.open(device, os.O_RDWR | os.O_EXCL)
    except OSError as e:
        sys.exit('%s is in use (%s). Close file managers, unmount the stick and run again.' % (device, e.strerror))
    end = os.lseek(lock, 0, os.SEEK_END)
    zero = mmap.mmap(-1, MIB)
    # remove old signatures: start of the disk and a possible backup GPT at its end
    for offset in [i * MIB for i in range(16)] + [end - MIB]:
        os.pwrite(lock, zero, offset)
    os.fsync(lock)
    for name, path, start in parts:
        print('    writing partition %s (%d MiB)' % (name[1], os.path.getsize(path) // MIB), file=sys.stderr)
        dd(path, device, start * 512)
    dd(head, device, 0)          # the partition table goes last
    os.fsync(lock)
    subprocess.call(['blockdev', '--flushbufs', device])
    print('    reading everything back', file=sys.stderr)
    result = verify(device, manifest)
    os.close(lock)
    return result


def main(argv):
    if len(argv) == 3 and argv[1] == 'list':
        list_disks(int(argv[2]))
    elif len(argv) == 7 and argv[1] == 'manifest':
        make_manifest(argv[2], argv[3], split_parts(argv[4:7]))
    elif len(argv) == 9 and argv[1] == 'write' and argv[7] == '--manifest':
        return 0 if write(argv[2], argv[3], split_parts(argv[4:7]), argv[8]) == 0 else 1
    elif len(argv) == 4 and argv[1] == 'verify':
        return verify(argv[2], argv[3])
    else:
        sys.exit(__doc__)
    return 0


if __name__ == '__main__':
    try:
        sys.exit(main(sys.argv))
    except KeyboardInterrupt:
        sys.exit(130)
    except subprocess.CalledProcessError as e:
        sys.exit('command failed: %s' % ' '.join(e.cmd))

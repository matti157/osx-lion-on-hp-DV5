#!/usr/bin/env python3
"""xar_extract.py PACKAGE OUTDIR NAME - extract one file from a flat installer package (xar).

The data is streamed (InstallESD.dmg is several GB), a percentage is printed, and the file is
checked against the SHA-1 that the package records for it. Exit 1 if it does not match.
"""
import bz2
import hashlib
import os
import struct
import sys
import xml.etree.ElementTree as ET
import zlib


def walk(node, prefix=''):
    for entry in node.findall('file'):
        name = prefix + entry.findtext('name')
        yield name, entry
        for item in walk(entry, name + '/'):
            yield item


def main(package, outdir, wanted):
    with open(package, 'rb') as f:
        magic, header_size, _, toc_size, _, _ = struct.unpack('>4sHHQQI', f.read(28))
        if magic != b'xar!':
            sys.exit('not a xar package: %s' % package)
        f.seek(header_size)
        root = ET.fromstring(zlib.decompress(f.read(toc_size)))
        heap = header_size + toc_size
        for name, entry in walk(root.find('toc')):
            data = entry.find('data')
            if name != wanted or data is None:
                continue
            encoding = data.find('encoding')
            style = encoding.get('style', '') if encoding is not None else ''
            if 'gzip' in style or 'zlib' in style:
                decoder = zlib.decompressobj(47)
            elif 'bzip2' in style:
                decoder = bz2.BZ2Decompressor()
            else:
                decoder = None
            length = int(data.findtext('length'))
            f.seek(heap + int(data.findtext('offset')))
            destination = os.path.join(outdir, os.path.basename(name))
            os.makedirs(outdir, exist_ok=True)
            digest = hashlib.sha1()
            done, shown = 0, -1
            with open(destination, 'wb') as out:
                while done < length:
                    block = f.read(min(length - done, 1 << 23))
                    if not block:
                        sys.exit('the package is truncated')
                    done += len(block)
                    if decoder:
                        block = decoder.decompress(block)
                    digest.update(block)
                    out.write(block)
                    percent = done * 100 // length
                    if percent != shown and percent % 5 == 0:
                        print('\r    %3d%%' % percent, end='', file=sys.stderr, flush=True)
                        shown = percent
            print(file=sys.stderr)
            expected = data.find('extracted-checksum')
            if expected is None or expected.text != digest.hexdigest():
                sys.exit('checksum of %s does not match the package: the download is damaged' % wanted)
            print('    %s: SHA-1 matches the package' % os.path.basename(name))
            return
    sys.exit('%s not found in %s' % (wanted, package))


if __name__ == '__main__':
    if len(sys.argv) != 4:
        sys.exit(__doc__)
    try:
        main(*sys.argv[1:])
    except KeyboardInterrupt:
        sys.exit(130)

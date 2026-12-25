#!/usr/bin/env python3
"""Write a flat installer package (xar archive) without Apple tools.
usage: make_xar.py OUT.pkg FILE [FILE ...]   (files are stored at the top level, by basename)
Deterministic: fixed timestamps/ownership, so the same inputs give the same package."""
import sys, os, zlib, struct, hashlib
from xml.sax.saxutils import escape

def main(out, files):
    heap = b""
    entries = []
    for i, path in enumerate(files, start=1):
        raw = open(path, "rb").read()
        # like Apple's pkgbuild: Payload/Scripts are already gzip'd cpio -> stored as-is
        stored = os.path.basename(path) in ("Payload", "Scripts")
        comp = raw if stored else zlib.compress(raw, 9)
        entries.append((i, os.path.basename(path), len(heap), len(comp), len(raw),
                        hashlib.sha1(raw).hexdigest(), hashlib.sha1(comp).hexdigest(), stored))
        heap += comp
    # heap begins with the TOC checksum (sha1, 20 bytes)
    toc = ['<?xml version="1.0" encoding="UTF-8"?>\n<xar><toc>',
           '<creation-time>2026-12-21T00:00:00</creation-time>',
           '<checksum style="sha1"><offset>0</offset><size>20</size></checksum>']
    for i, name, off, clen, rlen, rsum, csum, stored in entries:
        toc.append(
            '<file id="%d"><name>%s</name><type>file</type><mode>0644</mode><uid>0</uid><gid>0</gid>'
            '<user>root</user><group>wheel</group><mtime>2026-12-21T00:00:00Z</mtime>'
            '<data><length>%d</length><offset>%d</offset><size>%d</size>'
            '<encoding style="%s"/>'
            '<extracted-checksum style="sha1">%s</extracted-checksum>'
            '<archived-checksum style="sha1">%s</archived-checksum></data></file>'
            % (i, escape(name), clen, 20 + off, rlen,
               "application/octet-stream" if stored else "application/x-gzip", rsum, csum))
    toc.append('</toc></xar>')
    tocraw = "".join(toc).encode()
    tocz = zlib.compress(tocraw, 9)
    hdr = struct.pack(">4sHHQQI", b"xar!", 28, 1, len(tocz), len(tocraw), 1)
    with open(out, "wb") as f:
        f.write(hdr + tocz + hashlib.sha1(tocz).digest() + heap)

if __name__ == "__main__":
    if len(sys.argv) < 3:
        sys.exit(__doc__)
    main(sys.argv[1], sys.argv[2:])

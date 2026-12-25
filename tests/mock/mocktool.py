#!/usr/bin/env python3
"""Linux stand-ins for the OS X tools used by installclover.sh (test harness only).

Called through symlinks named diskutil, PlistBuddy, md5, newfs_msdos, mount_msdos, fdisk, gpt.
The fake disk is "disk9": $DV5_DEVDIR/disk9 -> loop device, disk9s1/s2 -> its partitions.
"""
import hashlib
import json
import os
import plistlib
import subprocess
import sys

DEV = os.environ.get('DV5_DEVDIR', '')
name = os.path.basename(sys.argv[0])
args = sys.argv[1:]


def partitions():
    out = subprocess.check_output(['sfdisk', '-J', os.path.realpath(DEV + '/disk9')])
    return json.loads(out.decode())['partitiontable']['partitions']


def diskutil():
    if args[0] == 'unmount':
        return 0
    if args[:2] != ['info', '-plist']:
        return 1
    what = args[2]
    env = os.environ.get
    if what == env('MOCK_VOLUME', ''):
        data = {'DeviceIdentifier': 'disk9s2', 'ParentWholeDisk': 'disk9'}
    elif what == 'disk9':
        data = {'Content': env('MOCK_SCHEME', 'GUID_partition_scheme'), 'BusProtocol': env('MOCK_BUS', 'SATA'),
                'Internal': env('MOCK_INTERNAL', '1') == '1', 'Ejectable': env('MOCK_EJECT', '0') == '1'}
    elif what.startswith('disk9s'):
        number = int(what[6:])
        table = partitions()
        if number > len(table):
            return 1
        efi = table[number - 1]['type'].upper() == 'C12A7328-F81F-11D2-BA4B-00A0C93EC93B'
        content = env('MOCK_EFI_CONTENT', 'EFI') if efi else 'Apple_HFS'
        data = {'Content': content, 'DeviceIdentifier': what}
    else:
        return 1
    sys.stdout.buffer.write(plistlib.dumps(data))
    return 0


def plistbuddy():
    key = args[1].split()[1].lstrip(':')
    with open(args[2], 'rb') as f:
        value = plistlib.load(f)
    if key not in value:
        return 1
    v = value[key]
    print(('true' if v else 'false') if isinstance(v, bool) else v)
    return 0


def main():
    if name == 'diskutil':
        return diskutil()
    if name == 'PlistBuddy':
        return plistbuddy()
    if name == 'md5':
        with open(args[-1], 'rb') as f:
            print(hashlib.md5(f.read()).hexdigest())
        return 0
    if name == 'newfs_msdos':
        return subprocess.call(['mkfs.fat', '-F', '32', '-h', str(partitions()[0]['start']), '-n', 'EFI', args[-1]],
                               stdout=subprocess.DEVNULL)
    if name == 'mount_msdos':
        ro = ['-o', 'ro'] if 'rdonly' in args else []
        return subprocess.call(['mount', '-t', 'vfat'] + ro + args[-2:])
    if name == 'fdisk':                      # fdisk -f BOOTFILE -u -y DEVICE
        if os.environ.get('MOCK_FDISK') == 'fail':
            return 1
        return subprocess.call(['dd', 'if=' + args[1], 'of=' + args[-1], 'bs=512', 'count=1', 'conv=notrunc'],
                               stderr=subprocess.DEVNULL)
    if name == 'gpt':
        for i, p in enumerate(partitions(), start=1):
            print('%9d %9d %5d  GPT part - %s' % (p['start'], p['size'], i, p['type'].upper()))
        return 0
    return 1


sys.exit(main())

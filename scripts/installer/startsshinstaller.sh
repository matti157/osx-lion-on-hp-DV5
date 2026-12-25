#!/bin/bash
# startsshinstaller.sh (OPTIONAL, remote assistance) for the OS X Lion installer Terminal (root):
# starts a temporary sshd living in RAM. Root login with a public key only
# (DV5DATA/dv5-ssh/authorized_keys), no password. Disappears at reboot.
DATA=/Volumes/DV5DATA
TARGET="/Volumes/Macintosh HD"
# HYPOTHESIS: /Volumes is writable in the Lion installer (as on Snow Leopard); fall back to /tmp
D=/Volumes/dv5ssh
mkdir -p $D 2>/dev/null || D=/tmp/dv5ssh
mkdir -p $D && chmod 700 $D
TMPDIR=${D%/*}; export TMPDIR
pick() { # pick <relative path>: installer first, then the installed system
  if [ -x "/$1" ]; then echo "/$1"; elif [ -x "$TARGET/$1" ]; then echo "$TARGET/$1"; fi
}
SSHD=$(pick usr/sbin/sshd); KEYGEN=$(pick usr/bin/ssh-keygen)
[ -n "$SSHD" ] && [ -n "$KEYGEN" ] || { echo "ERROR: sshd/ssh-keygen not found"; exit 1; }
[ -f "$DATA/dv5-ssh/authorized_keys" ] || { echo "ERROR: $DATA/dv5-ssh/authorized_keys missing"; exit 1; }
echo "sshd: $SSHD"
[ -f $D/host_rsa ] || "$KEYGEN" -q -t rsa -b 2048 -N '' -f $D/host_rsa || { echo "ERROR: ssh-keygen failed"; exit 1; }
cp "$DATA/dv5-ssh/authorized_keys" $D/authorized_keys && chmod 600 $D/authorized_keys
cat > $D/sshd_config <<CFG
Port 22
Protocol 2
HostKey $D/host_rsa
PidFile $D/sshd.pid
PermitRootLogin yes
PubkeyAuthentication yes
AuthorizedKeysFile $D/authorized_keys
PasswordAuthentication no
ChallengeResponseAuthentication no
UsePAM no
UsePrivilegeSeparation no
StrictModes no
UseDNS no
CFG
[ -f $D/sshd.pid ] && kill "$(cat $D/sshd.pid)" 2>/dev/null
"$SSHD" -f $D/sshd_config || { echo "ERROR: sshd failed to start; try: $SSHD -d -f $D/sshd_config"; exit 1; }
sleep 1
[ -f $D/sshd.pid ] && echo "SSH RUNNING (pid $(cat $D/sshd.pid))" || echo "WARNING: sshd does not appear to be running"
echo "IP addresses of the laptop:"
/sbin/ifconfig | grep "inet " | grep -v 127.0.0.1

#!/bin/sh
set -eu

if [ -f /tmp/authorized_keys.pub ]; then
  cp /tmp/authorized_keys.pub /home/demo/.ssh/authorized_keys
  chown demo:demo /home/demo/.ssh/authorized_keys
  chmod 600 /home/demo/.ssh/authorized_keys
fi

if [ ! -d /home/demo/.local/share/ble.sh ]; then
  su demo -c "git clone --depth 1 https://github.com/akinomyoga/ble.sh.git /home/demo/.local/share/ble.sh"
fi

passwd -u demo >/dev/null 2>&1 || true

cat >/etc/ssh/sshd_config <<'EOF'
Port 22
Protocol 2
HostKey /etc/ssh/ssh_host_rsa_key
HostKey /etc/ssh/ssh_host_ecdsa_key
HostKey /etc/ssh/ssh_host_ed25519_key
PermitRootLogin no
PasswordAuthentication no
PubkeyAuthentication yes
AuthorizedKeysFile .ssh/authorized_keys
ChallengeResponseAuthentication no
X11Forwarding no
PrintMotd no
Subsystem sftp /usr/lib/ssh/sftp-server
EOF

exec /usr/sbin/sshd -D -e


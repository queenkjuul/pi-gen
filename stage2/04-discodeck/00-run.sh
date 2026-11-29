cp files/comitup.deb "${ROOTFS_DIR}/comitup.deb"

install -m 644 files/discodeck.service "${ROOTFS_DIR}/usr/lib/systemd/system/discodeck.service"
install -m 755 files/discodeck "${ROOTFS_DIR}/usr/bin/discodeck"

on_chroot <<- \EOF
  dpkg -i /comitup.deb
  apt-get update
  apt-get install -y comitup caddy
  rm /comitup.deb
  systemctl disable caddy
  systemctl enable discodeck
EOF

install -m 644 files/Caddyfile "${ROOTFS_DIR}/etc/caddy/Caddyfile"
install -m 644 files/comitup.conf "${ROOTFS_DIR}/etc/comitup.conf"

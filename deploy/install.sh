#!/usr/bin/env bash
# Publishes the parody page at https://example.com/free-robux/.
# Run with: bash ~/free-robux-generator/deploy/install.sh   (asks for your sudo password)
set -euo pipefail

SRC="$HOME/free-robux-generator"
CONF=/etc/httpd/conf.d/server.example.com-le-ssl.conf
INC=/etc/httpd/conf.d/free-robux.inc
STAMP=$(date +%Y%m%d-%H%M%S)

sudo mkdir -p /var/www/free-robux
sudo cp "$SRC/index.html" /var/www/free-robux/index.html
sudo chmod 755 /var/www/free-robux
sudo chmod 644 /var/www/free-robux/index.html
sudo restorecon -R /var/www/free-robux 2>/dev/null || true

sudo cp "$SRC/deploy/free-robux.inc" "$INC"
sudo cp "$CONF" "$CONF.bak-$STAMP"

if ! sudo grep -q 'free-robux.inc' "$CONF"; then
  sudo sed -i '\#Include /etc/httpd/conf.d/cubeland-proxy.inc#i\    Include /etc/httpd/conf.d/free-robux.inc' "$CONF"
fi

if sudo apachectl configtest; then
  sudo systemctl reload httpd
  echo "OK: https://example.com/free-robux/"
else
  echo "configtest failed; restoring previous config" >&2
  sudo cp "$CONF.bak-$STAMP" "$CONF"
  sudo rm -f "$INC"
  exit 1
fi

#!/usr/bin/env bash
# Installs Apache on Rocky Linux / RHEL and deploys the clinic website.
# Usage: sudo ./scripts/setup_webserver.sh
set -euo pipefail

SITE_SRC="$(cd "$(dirname "$0")/.." && pwd)/site"
WEBROOT="/var/www/html"

[[ $EUID -eq 0 ]] || { echo "Run as root (use sudo)." >&2; exit 1; }

echo "[1/6] Installing Apache (httpd)..."
dnf install -y httpd

echo "[2/6] Enabling and starting httpd..."
systemctl enable --now httpd

echo "[3/6] Opening HTTP and HTTPS in firewalld..."
systemctl enable --now firewalld
firewall-cmd --permanent --add-service=http
firewall-cmd --permanent --add-service=https
firewall-cmd --reload

echo "[4/6] Deploying site to ${WEBROOT}..."
cp -r "${SITE_SRC}/." "${WEBROOT}/"
chown -R apache:apache "${WEBROOT}"
find "${WEBROOT}" -type d -exec chmod 755 {} \;
find "${WEBROOT}" -type f -exec chmod 644 {} \;

echo "[5/6] Restoring SELinux contexts and checking config..."
restorecon -R "${WEBROOT}"
apachectl configtest
systemctl reload httpd

echo "[6/6] Testing locally..."
curl -sI http://localhost | head -n 1
echo "Done. Open http://<server-ip> in a browser."

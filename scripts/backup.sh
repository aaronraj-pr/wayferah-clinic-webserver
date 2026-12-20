#!/usr/bin/env bash
# Backs up the website and Apache config; keeps the last 7 days.
# Cron example (as root): 0 2 * * * /path/to/scripts/backup.sh
set -euo pipefail
umask 077

BACKUP_DIR="/var/backups/clinic-site"
KEEP_DAYS=7
STAMP="$(date +%F_%H%M)"
FILE="site_${STAMP}.tar.gz"

mkdir -p "${BACKUP_DIR}"
tar -czf "${BACKUP_DIR}/${FILE}" /var/www/html /etc/httpd/conf /etc/httpd/conf.d
find "${BACKUP_DIR}" -name 'site_*.tar.gz' -mtime +"${KEEP_DAYS}" -delete
echo "$(date '+%F %T') backup ok: ${FILE}" >> /var/log/clinic-backup.log
echo "Backup created: ${BACKUP_DIR}/${FILE}"

#!/usr/bin/env bash
# Quick health check: service state, HTTP status, disk usage.
# Usage: ./scripts/healthcheck.sh [url]
URL="${1:-http://localhost}"

if systemctl is-active --quiet httpd; then echo "httpd: running"; else echo "httpd: DOWN"; fi
code="$(curl -s -o /dev/null -w '%{http_code}' "${URL}" || true)"
echo "HTTP status for ${URL}: ${code}"
df -h / | awk 'NR==2 {print "Disk used on /: " $5}'
[[ "${code}" == "200" ]]

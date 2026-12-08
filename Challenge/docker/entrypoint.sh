#!/bin/bash
set -e

touch /var/log/report.log
chmod 644 /var/log/report.log

mkdir -p /var/lab
/usr/local/bin/lab_health.sh || true

cron

echo "=================================================================="
echo " Cron CTF is running."
echo "   Open a shell as the analyst user with:"
echo "     docker compose exec -u analyst ctf bash"
echo "=================================================================="

tail -F /var/log/report.log

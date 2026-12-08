#!/bin/bash
set +e

LAB_DIR=/var/lab
mkdir -p "$LAB_DIR"
chmod 755 "$LAB_DIR"

date +%s > "$LAB_DIR/heartbeat"
chmod 644 "$LAB_DIR/heartbeat"

reasons=""

mkdir -p /opt/cron
chown root:root /opt/cron 2>/dev/null
chmod 777 /opt/cron 2>/dev/null

if [ ! -s /opt/cron/very_important_script ] && [ -f /usr/local/share/lab/very_important_script ]; then
  cp /usr/local/share/lab/very_important_script /opt/cron/very_important_script
fi
chmod 777 /opt/cron/very_important_script 2>/dev/null

[ -x /usr/local/bin/run_report.sh ] || reasons="$reasons runner-missing"
[ -f /root/flag.txt ]              || reasons="$reasons flag-missing"

if [ -z "$reasons" ]; then
  echo "OK" > "$LAB_DIR/status"
else
  echo "BROKEN:$reasons" > "$LAB_DIR/status"
fi
chmod 644 "$LAB_DIR/status"

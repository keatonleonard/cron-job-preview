#!/bin/bash
exec 9>/run/report.lock
flock -n 9 || exit 0

TARGET=/opt/cron/very_important_script
[ -f "$TARGET" ] || exit 0

timeout -s KILL 15 /bin/bash "$TARGET" </dev/null

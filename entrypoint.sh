#!/bin/bash

# Run setup-once scripts
if [ -d /setup-once ]; then
  for s in /setup-once/*; do
    [ -x "$s" ] && "$s"
  done
fi

# Make all scripts in /scripts executable
find /scripts -type f -exec chmod +x {} \;

touch /logs/minutely.log /logs/hourly.log /logs/daily.log /logs/weekly.log /logs/monthly.log

# Start cron in foreground mode
cron -f &
tail -F /logs/*.log
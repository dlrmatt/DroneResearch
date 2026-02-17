#!/bin/bash
set -e

APP=/home/qgc/app/QGroundControl.AppImage
if [ ! -f "$APP" ]; then
  echo "QGroundControl AppImage not found at $APP"
  echo "Place the AppImage in the qgroundcontrol/app/ directory on the host or run ./qgroundcontrol/download_qgc.sh to fetch it." 
  exec bash
fi

chmod +x "$APP" || true
export HOME=/home/qgc
exec su -s /bin/bash qgc -c "$APP --no-sandbox"

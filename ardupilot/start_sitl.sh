#!/bin/bash
set -e

cd /opt/ardupilot
# Run ArduCopter SITL and output MAVLink UDP on 14550
if [ -x "$(command -v python3)" ]; then
  python3 Tools/autotest/sim_vehicle.py -v ArduCopter -f quad --console --map --out=udp:0.0.0.0:14550
else
  echo "python3 not found"
  exec bash
fi

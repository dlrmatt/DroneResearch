#!/bin/bash
set -e

# Helper to download the QGroundControl AppImage into ./app
mkdir -p app
echo "Downloading QGroundControl AppImage into ./app (this URL may be updated)..."
URL=https://s3-us-west-2.amazonaws.com/qgroundcontrol/latest/QGroundControl.AppImage
echo "Attempting to download from: $URL"
curl -L --retry 3 -o app/QGroundControl.AppImage "$URL" || {
  echo "Download failed. Please manually download a QGroundControl AppImage from https://qgroundcontrol.com/ and place it in ./app/";
  exit 1;
}
chmod +x app/QGroundControl.AppImage
echo "Saved to ./app/QGroundControl.AppImage"

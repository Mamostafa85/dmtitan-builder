#!/bin/sh
# Rebuild dist/dmtitan-builder.zip from skills/dmtitan-builder
set -e
cd "$(dirname "$0")"
mkdir -p dist
rm -f dist/dmtitan-builder.zip
(cd skills && zip -qrX ../dist/dmtitan-builder.zip dmtitan-builder)
echo "Built dist/dmtitan-builder.zip"

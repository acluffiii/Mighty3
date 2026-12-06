#!/usr/bin/env bash
# Builds sunovabit-site-YYYY-MM-DD.zip (today's date): everything the web host needs in
# public_html, nothing it doesn't. Older zips are removed, so the newest one is the one to upload.
#   bash site/build-zip.sh
set -euo pipefail
cd "$(dirname "$0")"
out="sunovabit-site-$(date +%F).zip"
rm -f sunovabit-site*.zip
zip -r -X -q "$out" . \
  -x 'README.md' 'CNAME.example' 'build-zip.sh' 'sunovabit-site*.zip' '*.DS_Store'
echo "Built site/$out ($(unzip -l "$out" | tail -1 | awk '{print $2}') files)"

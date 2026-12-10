#!/bin/sh
# Rebuild the power analysis page and push it to GitHub Pages.
set -e
cd "$(dirname "$0")"
( cd ../wiring-redraw && for c in ac 24v 12v vision; do CIRCUIT=$c python3 build_drawio.py >/dev/null; done && COLOR=1 python3 build_drawio.py >/dev/null && python3 build_power_html.py )
cp ../ConVision-power-by-circuit.html index.html
rm -rf sheets && cp -r ../sheets sheets
git add index.html sheets && git commit -qm "Update power analysis $(date +%F)" && git push -q || echo "no changes"

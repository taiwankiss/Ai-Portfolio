#!/bin/bash
# Small copies of the cover screenshots for the home ring (media/s/): desktop <key>-N 1200 px, mobile <key>-mN 640 px wide.
# Run after replacing or adding a cover screenshot. Without a small copy the page falls back to the full picture.
cd "$(dirname "$0")/.." || exit 1
mkdir -p media/s
node -e 'global.window={};require("./data.js");for(const p of window.PROJECTS)console.log(p.shots[0],1200+"\n"+p.mobile,640)' |
while read -r n w; do cwebp -quiet -q 80 -resize "$w" 0 "media/$n.webp" -o "media/s/$n.webp"; done

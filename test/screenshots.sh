#!/bin/bash
# README screenshots (English, mock hass, recipe images from the demo Mealie) -> ../images/
cd "$(dirname "$0")"
H="file://$PWD/harness.html"
IMG="$PWD/../images"
CFG='%7B%22url%22%3A%22https%3A%2F%2Frezepte.andrelung.de%22%2C%22tile_min_height%22%3A140%7D'
shot() { # name query height
  chromium --headless=new --no-sandbox --disable-gpu --hide-scrollbars --force-device-scale-factor=2 \
    --virtual-time-budget=8000 --window-size=760,$3 --screenshot="$IMG/$1.png" "$H?lang=en&img=1&$2&cfg=$CFG" >/dev/null 2>&1
  echo "$1.png"
}
shot card "step=card" 770
shot picker "step=picker" 940
shot details "step=details" 790

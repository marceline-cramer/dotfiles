#!/bin/ksh

BG_PATH=/usr/local/share/openbsd-backgrounds
BG_FILE=$(cat "$BG_PATH/landscape.list" | sort -R | head -n1)
BG_NAME="${BG_FILE#landscape/}"
BG_NAME="${BG_NAME%%.*}"
echo "$BG_NAME" | tee /tmp/background
swaybg -m fill -i "$BG_PATH/$BG_FILE"

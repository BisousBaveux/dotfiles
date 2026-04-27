#!/bin/bash
# ~/.config/rofi/scripts/powermenu.sh

THEME="$HOME/.config/rofi/nerv.rasi"

chosen=$(printf "SHUTDOWN\nREBOOT\nLOCK\nSUSPEND\nLOGOUT" \
  | rofi -dmenu \
    -p "SYS:POWER" \
    -theme "$THEME" \
    -theme-str 'window { width: 220px; }' \
    -theme-str 'listview { lines: 5; }')

case "$chosen" in
  "SHUTDOWN") systemctl poweroff ;;
  "REBOOT")   systemctl reboot ;;
  "LOCK")     i3lock -c 0d0d0d ;;
  "SUSPEND")  systemctl suspend ;;
  "LOGOUT")   bspc quit ;;
esac

#!/bin/bash
# ~/.config/polybar/scripts/vol.sh — pipewire-pulse compatible

case $1 in
  up)   pactl set-sink-volume @DEFAULT_SINK@ +2% ;;
  down) pactl set-sink-volume @DEFAULT_SINK@ -2% ;;
  mute) pactl set-sink-mute @DEFAULT_SINK@ toggle ;;
esac

VOL=$(pactl get-sink-volume @DEFAULT_SINK@ 2>/dev/null | grep -oP '\d+(?=%)' | head -1)
MUTE=$(pactl get-sink-mute @DEFAULT_SINK@ 2>/dev/null | grep -oP '(?<=Mute: )\w+')

[[ "$MUTE" == "yes" ]] && MSG="MUTED" || MSG="VOL ${VOL}%"
dunstify -a "NERV-AUDIO" -r 9993 -u low \
  -h string:x-dunst-stack-tag:vol \
  "SYS:AUDIO" "$MSG" 2>/dev/null

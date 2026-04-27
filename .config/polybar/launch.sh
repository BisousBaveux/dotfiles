#!/bin/bash
export DISPLAY=:0
killall -q polybar
while pgrep -u $UID -x polybar >/dev/null; do sleep 1; done
polybar nerv 2>&1 | tee /tmp/polybar.log &

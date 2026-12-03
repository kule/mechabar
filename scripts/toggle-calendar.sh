#!/usr/bin/env bash
#
# Toggle the calendar popup in hyprland
#
# Requirements:
# - cal (util-linux)
#

if hyprctl clients -j | jq -e '.[] | select(.class=="calendar-popup")' > /dev/null; then
  pkill -f 'kitty.*calendar-popup'
else
  kitty --class calendar-popup -e ~/.config/waybar/scripts/calendar.sh
fi

#!/usr/bin/env bash
#
# Toggle the bluetooth popup in hyprland
#
# Requirements:
# - bluetui
#

if hyprctl clients -j | jq -e '.[] | select(.class=="bluetooth-popup")' >/dev/null; then
  # hyprctl dispatch closewindow class:bluetooth-popup
  pkill -f 'kitty.*bluetooth-popup'
else
  kitty --class bluetooth-popup -e ~/.cargo/bin/bluetui
fi


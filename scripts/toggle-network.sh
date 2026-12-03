#!/usr/bin/env bash
#
# Toggle the network popup in hyprland
#
# Requirements:
# - wifitui
#

if hyprctl clients -j | jq -e '.[] | select(.class=="network-popup")' >/dev/null; then
  # hyprctl dispatch closewindow class:network-popup
  pkill -f 'kitty.*network-popup'
else
  kitty --class network-popup -e wifitui
fi


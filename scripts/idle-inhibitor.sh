#!/usr/bin/env bash
#
# Report idle inhibitor state for waybar (set by ~/.config/hypr/scripts/toggle-idle-inhibitor.sh)
#

PIDFILE="$HOME/.cache/idle-inhibit.pid"

if [ -f "$PIDFILE" ] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
	echo '{"text":"󱠂","class":"activated","tooltip":"<b>Idle Inhibitor</b>: Activated"}'
else
	echo '{"text":"󱠃","class":"deactivated","tooltip":"<b>Idle Inhibitor</b>: Deactivated"}'
fi

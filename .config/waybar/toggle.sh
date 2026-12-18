#!/usr/bin/env bash
# Toggle waybar: running -> stop, stopped -> start.

if pgrep -x waybar >/dev/null; then
    pkill -x waybar
else
    "$HOME/.config/waybar/launch.sh"
fi

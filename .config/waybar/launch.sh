#!/usr/bin/env bash
# Restart waybar with the config in this folder.

killall waybar 2>/dev/null
sleep 0.3

HYPRLAND_SIGNATURE=$(hyprctl instances -j | jq -r '.[0].instance')
HYPRLAND_INSTANCE_SIGNATURE="$HYPRLAND_SIGNATURE" waybar \
    -c "$HOME/.config/waybar/config.jsonc" \
    -s "$HOME/.config/waybar/style.css" >/dev/null 2>&1 &

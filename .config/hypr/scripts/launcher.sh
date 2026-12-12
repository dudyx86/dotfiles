#!/usr/bin/env bash

# -----------------------------------------------------
# Load Launcher
# -----------------------------------------------------
launcher=$(cat $HOME/.config/dotfiles-settings/settings/launcher)

# Use Rofi
_launch_rofi() {
    pkill rofi || rofi -show drun -replace -i  
}

_launch_rofi

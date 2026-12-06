#!/usr/bin/env bash
#                                      __
#   ___ ____ ___ _  ___ __ _  ___  ___/ /__
#  / _ `/ _ `/  ' \/ -_)  ' \/ _ \/ _  / -_)
#  \_, /\_,_/_/_/_/\__/_/_/_/\___/\_,_/\__/
# /___/

# Notifications
source "$HOME/.config/dotfiles-settings/scripts/dot-notification-handler"

if [ -f "$HOME/.config/dotfiles-settings/settings/gamemode-enabled" ]; then
    hyprctl eval "activate_gamemode()"
    notify_user --a "System" \
        --i "joystick" \
        --s "Gamemode activated" \
        --m "Animations and blur are now disabled."
fi

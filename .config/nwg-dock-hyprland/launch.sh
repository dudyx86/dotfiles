#!/usr/bin/env bash
#    ___           __
#   / _ \___  ____/ /__
#  / // / _ \/ __/  '_/
# /____/\___/\__/_/\_\
#

echo ":: Using Dock Theme glass"
if [ ! -f $HOME/.config/dotfiles-settings/settings/dock-disabled ]; then
    killall nwg-dock-hyprland
    sleep 0.5
    if [ -f $HOME/.config/dotfiles-settings/settings/dock-autohide ]; then
        nwg-dock-hyprland -d -i 32 -w 5 -mb 10 -x -s themes/glass/style.css -c "$HOME/.config/hypr/scripts/launcher.sh"
    else
        nwg-dock-hyprland -i 32 -w 5 -mb 10 -x -s themes/glass/style.css -c "$HOME/.config/hypr/scripts/launcher.sh"
    fi
else
    killall nwg-dock-hyprland
    echo ":: Dock disabled"
fi
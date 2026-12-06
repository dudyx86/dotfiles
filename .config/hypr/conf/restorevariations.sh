#!/bin/bash
clear
cat <<"EOF"
   ___          __
  / _ \___ ___ / /____  _______
 / , _/ -_|_-</ __/ _ \/ __/ -_)
/_/|_|\__/___/\__/\___/_/  \__/

EOF
echo "You can restore to the default App variations."
echo "PLEASE NOTE: You can reactivate to a customized variation or selection in the settings script."
echo "Your customized variation will not be overwritten or deleted."

restore_variant() {
    local file="$1"
    local variant="$2"
    local folder="$3"
    printf 'local name = "%s.lua"\nload_variant(name,"%s")\n' "$variant" "$folder" >"$HOME/.config/hypr/conf/$file.lua"
}

if gum confirm "Do you want to restore all variations to the default values?"; then
    echo

    restore_variant keybinding default keybindings
    echo "Hyprland keybinding.lua restored!"

    restore_variant environment default environments
    echo "Hyprland environment.lua restored!"

    restore_variant windowrule default windowrules
    echo "Hyprland windowrule.lua restored!"

    restore_variant animation default animations
    echo "Hyprland animation.lua restored!"

    restore_variant decoration default decorations
    echo "Hyprland decoration.lua restored!"

    restore_variant window default windows
    echo "Hyprland window.lua restored!"

    restore_variant monitor default monitors
    echo "Hyprland monitor.lua restored!"

    echo
    echo ":: Restore done!"
else
    echo ":: Restore canceled!"
    exit
fi

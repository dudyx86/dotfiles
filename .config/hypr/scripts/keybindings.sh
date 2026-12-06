#!/usr/bin/env bash
# Show the keybindings registered in the running Hyprland instance.
# Works regardless of whether the config is hyprlang or lua.

launcher=$(cat "$HOME/.config/dotfiles-settings/settings/launcher" 2>/dev/null || echo rofi)

keys=$(hyprctl binds -j | jq -c '.[] | select(.description != "")' | awk '
BEGIN {
    # Modifier bits (libxkbcommon)
    mod_map[64] = "SUPER"
    mod_map[8]  = "ALT"
    mod_map[4]  = "CTRL"
    mod_map[1]  = "SHIFT"
}
{
    match($0, /"modmask":([0-9]+)/, m)
    modmask = m[1]

    match($0, /"key":"([^"]+)"/, k)
    key = toupper(k[1])

    match($0, /"description":"([^"]+)"/, d)
    desc = d[1]

    mods = ""
    for (bit in mod_map) {
        if (and(modmask, bit)) {
            mods = (mods == "" ? mod_map[bit] : mods " + " mod_map[bit])
        }
    }

    if (mods != "" && key != "") {
        combo = mods " + " key
    } else {
        combo = (mods != "" ? mods : key)
    }

    printf "%s\t%s\n", combo, desc
}')

if [ "$launcher" == "walker" ] && command -v walker >/dev/null 2>&1; then
    printf "%s\n" "$keys" | awk -F'\t' '{ printf "%s  ➔ %s\n", $1, $2 }' | walker --dmenu -p "Keybinds"
else
    printf "%s\n" "$keys" | awk -F'\t' '{ printf "%s\n➔ %s\0", $1, $2 }' | rofi -dmenu -i -replace -p "Keybinds" -sep '\0' -eh 2 -config ~/.config/rofi/config-compact.rasi
fi

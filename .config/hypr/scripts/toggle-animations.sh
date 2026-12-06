#!/usr/bin/env bash
cache_file="$HOME/.cache/toggle_animation"
if grep -q "disabled" "$HOME/.config/hypr/conf/animation.lua" 2>/dev/null; then
    echo ":: Toggle blocked by the disabled animation variation."
else
    if [ -f $cache_file ]; then
        hyprctl eval 'hl.config({ animations = { enabled = true } })'
        rm $cache_file
    else
        hyprctl eval 'hl.config({ animations = { enabled = false } })'
        touch $cache_file
    fi
fi

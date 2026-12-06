#!/usr/bin/env bash
#     _    _ _  __ _             _
#    / \  | | |/ _| | ___   __ _| |_
#   / _ \ | | | |_| |/ _ \ / _` | __|
#  / ___ \| | |  _| | (_) | (_| | |_
# /_/   \_\_|_|_| |_|\___/ \__,_|\__|
#

ws_id=$(hyprctl activeworkspace -j | jq -r '.id')
mapfile -t addresses < <(hyprctl clients -j | jq -r --argjson ws "$ws_id" '.[] | select(.workspace.id == $ws) | .address')
for addr in "${addresses[@]}"; do
    hyprctl dispatch "hl.dsp.window.float({ action = 'toggle', window = 'address:$addr' })" >/dev/null
done

# Notifications
source "$HOME/.config/dotfiles-settings/scripts/dot-notification-handler"

notify_user \
        --a "System" \
        --m "Windows on this workspace toggled to floating/tiling"

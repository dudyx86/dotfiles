--    ___       __           __           __
--   / _ |__ __/ /____  ___ / /____ _____/ /_
--  / __ / // / __/ _ \(_-</ __/ _ `/ __/ __/
-- /_/ |_\_,_/\__/\___/___/\__/\_,_/_/  \__/
--

hl.on("hyprland.start", function()
    -- Export variables to systemd / portals
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")

    -- Start OSD server
    hl.exec_cmd("swayosd-server")

    -- Start listeners
    hl.exec_cmd("~/.config/dotfiles-settings/listeners.sh --startall")

    -- Start polkit
    hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")

    -- Restore wallpaper
    hl.exec_cmd("~/.config/dotfiles-settings/scripts/dot-wallpaper-app --restore")

    -- Autostart script
    hl.exec_cmd("~/.config/dotfiles-settings/scripts/dot-autostart")

    -- Load GTK settings
    hl.exec_cmd("~/.config/hypr/scripts/gtk.sh")

    -- Load notification daemon
    hl.exec_cmd("swaync")

    -- Using hypridle to start hyprlock
    hl.exec_cmd("hypridle")

    -- Load cliphist history
    hl.exec_cmd("wl-paste --watch cliphist store")

    -- Start autostart cleanup
    hl.exec_cmd("~/.config/hypr/scripts/cleanup.sh")
end)

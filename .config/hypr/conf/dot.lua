--    __  _____  _____      __  _____          ___
--   /  |/  / / / / / | /| / / / ___/__  ___  / _/
--  / /|_/ / /_/_  _/ |/ |/ / / /__/ _ \/ _ \/ _/
-- /_/  /_/____//_/ |__/|__/  \___/\___/_//_/_/
--

-- SwayNC
hl.layer_rule({ match = { namespace = "swaync-control-center" }, blur = true, ignore_alpha = 0.5 })
hl.layer_rule({ match = { namespace = "swaync-notification-window" }, blur = true, ignore_alpha = 0.5 })

-- Pavucontrol
hl.window_rule({
    name = "pavucontrol",
    match = { class = ".*org.pulseaudio.pavucontrol.*" },
    float = true,
    center = true,
    pin = true,
    size = "700 600",
})

-- Waypaper
hl.window_rule({
    name = "waypaper",
    match = { class = ".*waypaper.*" },
    float = true,
    center = true,
    pin = true,
    size = "900 700",
})

-- Newelle
hl.window_rule({
    name = "newelle",
    match = { class = "io.github.qwersyk.Newelle" },
    float = true,
    center = true,
    pin = true,
    size = "1000 700",
})

-- App Calendar
hl.window_rule({
    name = "dot-calendar",
    match = { class = "com.dotfiles.calendar" },
    float = true,
    move = "21 76",
    pin = true,
    size = "400 400",
})

-- App Sidebar
hl.window_rule({
    name = "dot-sidebar",
    match = { class = "com.dotfiles.sidebar" },
    float = true,
    move = "monitor_w-window_w-21 76",
    pin = true,
    size = "400 660",
})

-- App Welcome
hl.window_rule({
    name = "dot-welcome",
    match = { class = "com.dotfiles.welcome" },
    float = true,
    center = true,
    pin = true,
    size = "700 600",
})

hl.window_rule({
    name = "dot-welcome-app",
    match = { title = "App Welcome" },
    float = true,
    center = true,
    pin = true,
    size = "700 600",
})

-- App Settings
hl.window_rule({
    name = "dot-settings",
    match = { class = "com.dotfiles.settings" },
    float = true,
    move = "monitor_w*0.5-window_w*0.5 86",
    pin = true,
    size = "900 600",
})

hl.window_rule({
    name = "dot-settings-app",
    match = { title = "App Dotfiles Settings" },
    float = true,
    move = "monitor_w*0.5-window_w*0.5 86",
    pin = true,
    size = "900 600",
})

-- Blueman Manager
hl.window_rule({
    name = "blueman-manager",
    match = { class = "blueman-manager" },
    float = true,
    center = true,
    size = "800 600",
})

-- nwg-look
hl.window_rule({
    name = "nwg-look",
    match = { class = "nwg-look" },
    float = true,
    center = true,
    size = "700 600",
})

-- nwg-displays
hl.window_rule({
    name = "nwg-displays",
    match = { class = "nwg-displays" },
    float = true,
    center = true,
    size = "900 600",
})

-- System Mission Center
hl.window_rule({
    name = "missioncenter",
    match = { class = "io.missioncenter.MissionCenter" },
    float = true,
    center = true,
    pin = true,
    size = "900 600",
})

-- Gnome Calculator
hl.window_rule({
    name = "gnome-calculator",
    match = { class = "org.gnome.Calculator" },
    float = true,
    center = true,
    size = "700 600",
})

-- Hyprland Share Picker
hl.window_rule({
    name = "hyprland-share-picker",
    match = { class = "hyprland-share-picker" },
    float = true,
    pin = true,
    center = true,
    size = "600 400",
})

-- nm-connection-editor
hl.window_rule({
    name = "nm-connection-editor",
    match = { class = "nm-connection-editor" },
    float = true,
    center = true,
    size = "800 700",
})

-- Picture-in-Picture
hl.window_rule({
    name = "Picture-in-Picture",
    match = { title = [[^([Pp]icture[-\s]?[Ii]n[-\s]?[Pp]icture)(.*)$]] },
    float = true,
    pin = true,
    center = true,
})

-- General floating
hl.window_rule({
    name = "dotfiles-floating",
    match = { class = "dotfiles-floating" },
    float = true,
    center = true,
    size = "1000 700",
})

-- Dotfiles Sidepad
hl.window_rule({
    name = "dotfiles-sidepad",
    match = { class = "dotfiles-sidepad" },
    float = true,
    pin = true,
    center = true,
    size = "1000 700",
})

-- PATHS
local HOME = os.getenv("HOME")
hl.env("PATH", os.getenv("PATH") .. ":" .. HOME .. "/.cargo/bin:" .. HOME .. "/.local/bin")

-- XDG Desktop Portal
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- QT
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")

-- GDK
hl.env("GDK_SCALE", "1")

-- Toolkit Backend
hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("CLUTTER_BACKEND", "wayland")

-- Mozilla
hl.env("MOZ_ENABLE_WAYLAND", "1")

-- Cursor size
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Ozone
hl.env("OZONE_PLATFORM", "wayland")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "wayland")

-- XWayland
hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})

-- SDL version
hl.env("SDL_VIDEODRIVER", "wayland")

-- Quickshell debug
hl.env("QS_NO_RELOAD_POPUP", "1")

--    __  _____  _____      __  ____  ____
--   /  |/  / / / / / | /| / / / __ \/ __/
--  / /|_/ / /_/_  _/ |/ |/ / / /_/ /\ \
-- /_/  /_/____//_/ |__/|__/  \____/___/
--
-- Advanced configuration for Hyprland

-- FUNCTIONS
require("functions")

-- MONITORS
require("monitors")
require("conf.monitor")

-- CURSOR
require("conf.cursor")

-- ENVIRONMENT
require("conf.environment")

-- INPUT / KEYBOARD
require("input")

-- COLORS
require("colors")

-- AUTOSTART
require("conf.autostart")

-- CONFIGURATION
require("conf.window")
require("conf.decoration")
require("conf.layout")
require("conf.workspace")
require("conf.misc")
require("conf.keybinding")
require("conf.windowrule")
require("conf.animation")

-- APP CONFIGURATION
require("conf.dot")

-- CUSTOM
-- Loaded last so custom.lua can override everything above.
local f = io.open(os.getenv("HOME") .. "/.config/hypr/custom.lua", "r")
if f then
    f:close()
    require("custom")
end

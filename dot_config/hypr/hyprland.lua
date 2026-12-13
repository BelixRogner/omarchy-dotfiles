-- Learn how to configure Hyprland: https://wiki.hypr.land/Configuring/Start/

-- Omarchy's bootstrap keeps path setup out of this user config.
dofile((os.getenv("OMARCHY_PATH") or "/usr/share/omarchy") .. "/default/hypr/bootstrap.lua")

-- Disable all Omarchy default bindings. Add your own in hypr/bindings.lua.
-- omarchy_default_bindings = false
--
-- Or disable only bindings for Omarchy's preinstalled apps/web apps while
-- keeping core window-manager bindings:
-- omarchy_preinstalled_bindings = false

-- Load Omarchy defaults.
require("default.hypr.omarchy")

-- Put your personal overrides in these files. They're loaded after Omarchy's
-- defaults so package updates can improve the defaults without rewriting your
-- ~/.config/hypr files.
require("hypr.monitors")
require("hypr.input")
require("hypr.bindings")
require("hypr.looknfeel")
require("hypr.autostart")

-- Toggle config flags dynamically.
require("default.hypr.toggles")

-- Add any other personal Hyprland configuration below.

-- No screensaver/lock while gaming. Controller input doesn't count as activity,
-- so keep the screen awake whenever a game window is open, and whenever any
-- window is fullscreen (videos, other games).
o.window(".*", { idle_inhibit = "fullscreen" })
o.window("(steam_app_.*|Liftoff.*|gamescope)", { idle_inhibit = "always" })
-- o.window("qemu", { workspace = "5" })

-- Keep browser video fullscreen inside its tile when sharing the workspace.
-- A sole tile uses true fullscreen instead, covering the bar and screen edge.
-- SUPER+F still gives true whole-monitor fullscreen with any number of tiles.
local browser_classes = "((google-)?[cC]hrom(e|ium)|[bB]rave-browser|[mM]icrosoft-edge|Vivaldi-stable|helium)"
o.window(browser_classes, { sync_fullscreen = false })
o.window({ class = browser_classes, float = false, workspace = "w[tv1]" }, { sync_fullscreen = true })

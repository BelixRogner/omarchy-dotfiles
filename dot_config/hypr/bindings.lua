-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding by unbinding it first, then binding the key again.
-- This example changes SUPER+SPACE from the launcher to the Omarchy root menu.
-- hl.unbind("SUPER + SPACE")
-- o.bind("SUPER + SPACE", "Omarchy menu", "omarchy-menu toggle root")

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + SHIFT + S", nil, "omarchy-capture-screenshot")
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, "omarchy-shell shell toggle omarchy.emojis")

-- Move the focused window into the neighbouring column/row (changes the layout,
-- unlike SUPER + SHIFT + arrows, which only swaps two windows' places).
o.bind("SUPER + SHIFT + CTRL + LEFT", "Move window left", hl.dsp.window.move({ direction = "l" }))
o.bind("SUPER + SHIFT + CTRL + RIGHT", "Move window right", hl.dsp.window.move({ direction = "r" }))
o.bind("SUPER + SHIFT + CTRL + UP", "Move window up", hl.dsp.window.move({ direction = "u" }))
o.bind("SUPER + SHIFT + CTRL + DOWN", "Move window down", hl.dsp.window.move({ direction = "d" }))

-- Wake the monitor after a failed DPMS wake (NVIDIA black screen); press it blind. See ~/.local/bin/screen-wake
-- (was: Omawrite, the Omarchy default on this key)
hl.unbind("SUPER + SHIFT + W")
o.bind("SUPER + SHIFT + W", "Wake screen", os.getenv("HOME") .. "/.local/bin/screen-wake")

-- SUPER+F: true fullscreen that also tells the window it is fullscreen. Browser
-- windows have sync_fullscreen = false (hyprland.lua), so the stock dispatcher
-- would leave Chrome's tab bar visible. See ~/.local/bin/hypr-fullscreen-toggle
hl.unbind("SUPER + F")
o.bind("SUPER + F", "Full screen", os.getenv("HOME") .. "/.local/bin/hypr-fullscreen-toggle")

-- Dictation keys from before Alt + Space and Right Alt became the defaults.
-- Remove these lines to give the keys back to applications.
if o.dictation_installed and o.dictation_installed() then
  o.rebind("SUPER + CTRL + X", "Toggle dictation", "omarchy-dictation toggle")
  o.bind_hold("F9", "Start dictation (push-to-talk)", "omarchy-dictation start", "Stop dictation (push-to-talk)", "omarchy-dictation stop")
end

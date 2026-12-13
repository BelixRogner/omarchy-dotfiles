-- Change the default Omarchy look'n'feel.

-- No gaps between tiles or around the screen edge, but a clear border on the
-- focused window and slightly dimmed unfocused windows, so focus is easy to see.
hl.config({
  general = {
    gaps_in = 0,
    gaps_out = 0,
    border_size = 3,
  },
  decoration = {
    dim_inactive = true,
    dim_strength = 0.15,
  },
})

-- Hide the focus border in fullscreen, including browser videos that stay
-- inside their tile with sync_fullscreen disabled. Restore it on exit.
o.window({ fullscreen = true }, { border_size = 0 })
o.window({ fullscreen_state_client = 2 }, { border_size = 0 })
o.window({ fullscreen_state_client = 3 }, { border_size = 0 })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#general
-- hl.config({
--   general = {
--     -- No gaps between windows or borders.
--     gaps_in = 0,
--     gaps_out = 0,
--     border_size = 0,
--
--     -- Change to niri-like side-scrolling layout.
--     layout = "scrolling",
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#decoration
-- hl.config({
--   decoration = {
--     -- Use round window corners.
--     rounding = 8,
--
--     -- Dim unfocused windows (0.0 = no dim, 1.0 = fully dimmed).
--     dim_inactive = true,
--     dim_strength = 0.15,
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#animations
-- hl.config({
--   animations = {
--     -- Disable all animations.
--     enabled = false,
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#layout
-- hl.config({
--   layout = {
--     -- Avoid overly wide single-window layouts on wide screens.
--     single_window_aspect_ratio = { 1, 1 },
--   },
-- })

-- https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/
-- hl.config({
--   scrolling = {
--     -- See only one column per screen instead of two.
--     column_width = 0.97,
--   },
-- })

-- Opt another application in to Omarchy's standard transparency.
-- Find its class with: hyprctl clients
-- o.transparent_window("my-app")
-- o.transparent_window("my-app", "0.9 0.85") -- Custom active/inactive opacity.

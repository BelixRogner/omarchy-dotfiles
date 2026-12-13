-- Extra autostart processes.
-- o.launch_on_start("my-service")

-- No screensaver/lock while a game is open (see ~/.local/bin/game-stay-awake).
o.launch_on_start("game-stay-awake")

-- Hide the bar while a tile is client-fullscreen at the top (see ~/.local/bin/hypr-bar-autohide).
o.launch_on_start("hypr-bar-autohide")

# omarchy-dotfiles

My changes on top of [Omarchy](https://omarchy.org/) (Arch + Hyprland), managed with
[chezmoi](https://www.chezmoi.io/). Only what differs from Omarchy's defaults is here. Omarchy loads these
files after its own, so its updates keep improving everything else.

Set up for one 7680×2160 super-ultrawide (Samsung Odyssey Neo G9 57", i.e. two 4K screens side by side) on
an NVIDIA card, with a lot of coding agents running in the background.

## Install

On a fresh Omarchy install:

```bash
omarchy pkg add chezmoi
chezmoi init --apply BelixRogner/omarchy-dotfiles   # asks for your name and email once
```

Then `chezmoi update` pulls and applies later changes. `chezmoi diff` shows what would change first.

## What's different

### Video fullscreen stays in its tile
`hypr/hyprland.lua`, `.local/bin/hypr-fullscreen-toggle`, `.local/bin/hypr-bar-autohide`

On a screen this wide, full screen is rarely what you want. Pressing `f` in YouTube (or any browser
fullscreen) fills only the browser's tile, such as the left half, and the rest stays usable. The browser
still believes it is fullscreen, so its tab bar and the page's controls disappear.
- When the browser is the only tile on the workspace, it goes truly fullscreen as usual.
- **SUPER+F** still gives whole-monitor fullscreen, and tells the browser so its tab bar hides too.
- The top bar hides while a tile at the top of the screen is in fullscreen video, and comes back after.

Pitfall worth knowing: Hyprland's `fullscreen_state` dispatcher pins the window's `sync_fullscreen` to
`internal == client` at set-prop priority, which silently overrides your window rules from then on. The
toggle script clears that pin (`set_prop ... value = "unset"`) when leaving fullscreen.

### Look and input
- `hypr/looknfeel.lua`: no gaps, a 3px focus border, unfocused windows slightly dimmed; no border in fullscreen.
- `hypr/input.lua`: natural scrolling for mouse and touchpad.
- `hypr/monitors.lua`: the G9 at 7680×2160@240, scale 1.25, VRR in fullscreen only, matched by its
  description because the DP-N port name changes between boots. Change this to your monitor.
- `hypr/bindings.lua`: SUPER+SHIFT+CTRL+arrows move a window into the neighbouring column/row.
- `omarchy/shell.json`: bar layout and a world clock (Zurich, San Francisco, New York, Dubai, Tokyo).
- `foot/foot.ini`: `workers=0`.
- `chrome-flags.conf`, `chromium-flags.conf`: hardware video decode on NVIDIA (`VaapiOnNvidiaGPUs`).

### Fixes for this hardware
- `.local/bin/screen-wake` (**SUPER+SHIFT+W**): brings the monitor back when it stays black after the idle
  screen-off (NVIDIA + DSC on the G9 sometimes fail to power the display back up). Press it blind.
- `.local/bin/game-stay-awake`: no screensaver or lock while a game window is open (controller input doesn't
  count as activity). Started from `hypr/autostart.lua`.

### Living with background agents
- `.local/bin/agent-window-mover` (user service): every window opened by a coding agent or its test runs
  (processes carrying `CLAUDECODE=1` or `RADIX_AGENT_ID`) is moved to workspace 9 without switching to it,
  so nothing pops up on the screen you're working on.
- `.local/bin/tmux`: a guard in front of `/usr/bin/tmux` that refuses only `kill-server` on the live default
  socket (an agent once ended every session on the machine that way). Delete it to turn it off.
- `.local/bin/xdg-open`: no process may open a Google sign-in page in a browser on its own.

### Dictation and the rest
- Dictation with [voxtype](https://voxtype.io) (`omarchy/defaults/dictation`, `voxtype/config.toml`).
- `omarchy/defaults/agent`: the default coding agent.
- `git/config`: Omarchy's git defaults plus `gh` as credential helper and Git LFS; name and email come
  from chezmoi's prompt. `.XCompose`: compose+space+n / e type your name / email.
- `.bashrc`: sources `~/.config/secrets.env` if present, for API tokens kept out of this repo.

## Not in here
Project services and their helper scripts live in each project's own repo, installed by that project's
`ops/install`. Secrets live in `~/.config/secrets.env`, which is never committed.

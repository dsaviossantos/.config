local wezterm = require("wezterm")
local config = {}
config.color_scheme = "Bamboo Multiplex"
config.font_size = 20
config.font = wezterm.font("JetBrains Mono")
config.enable_tab_bar = false
config.hide_tab_bar_if_only_one_tab = false
config.use_fancy_tab_bar = false
config.window_decorations = "RESIZE"
config.window_background_opacity = 0.9
config.keys = {
	{ key = "w", mods = "CMD", action = wezterm.action.CloseCurrentPane({ confirm = true }) },
}
config.default_prog = { "/opt/homebrew/bin/tmux", "new", "-As", "main" }
return config

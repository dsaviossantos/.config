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

local function find_tmux()
	local candidates = {
		"/opt/homebrew/bin/tmux", -- macOS, Apple Silicon (Homebrew)
		"/usr/local/bin/tmux", -- macOS, Intel (Homebrew)
		"/home/linuxbrew/.linuxbrew/bin/tmux", -- Linux (Linuxbrew)
		"/usr/bin/tmux", -- Linux (apt/dnf/pacman)
	}
	for _, path in ipairs(candidates) do
		if wezterm.glob(path)[1] then
			return path
		end
	end
	return nil -- tmux not found; fall back to the default shell
end

local tmux = find_tmux()
if tmux then
	config.default_prog = { tmux, "new", "-As", "main" }
end

return config

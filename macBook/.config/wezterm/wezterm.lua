local wezterm = require("wezterm")
local config = wezterm.config_builder()

-- Window
-- config.window_decorations = "NONE"
config.window_background_opacity = 1.0

-- ChatGPT-like dark gray
config.colors = {
	background = "#212121",
	foreground = "#ECECEC",

	cursor_bg = "#ECECEC",
	cursor_fg = "#212121",
	cursor_border = "#ECECEC",

	selection_bg = "#3A3A3A",
	selection_fg = "#FFFFFF",
}

-- Remove extra space around terminal content
config.window_padding = {
	left = 5,
	right = 5,
	top = 5,
	bottom = 5,
}

-- No tab bar, since you're using tmux anyway
-- config.enable_tab_bar = false

-- Font
config.font_dirs = { wezterm.home_dir .. "/Library/Fonts" }
config.font = wezterm.font("ComicShannsMono Nerd Font")
config.font_size = 15.0

-- Cursor
config.default_cursor_style = "SteadyBlock"

-- Misc
config.window_close_confirmation = "NeverPrompt"
config.exit_behavior_messaging = "None"

return config

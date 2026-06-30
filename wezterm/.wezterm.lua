-- Pull in the wezterm API
local wezterm = require("wezterm")

--- This will hold the configuration.
local config = wezterm.config_builder()

config.font = wezterm.font("MesloLGM Nerd Font Mono")
config.font_size = 16

--- window configuration
config.enable_tab_bar = false
config.window_decorations = "TITLE | RESIZE"

config.color_scheme = "Dracula (Official)"

config.send_composed_key_when_right_alt_is_pressed = false

--- keybindings
local act = wezterm.action
config.keys = {
	{
		key = "k",
		mods = "CMD",
		action = act.Multiple({
			act.SendKey({ key = "a", mods = "CTRL" }),
			act.SendKey({ key = "K" }),
		}),
	},
}

return config

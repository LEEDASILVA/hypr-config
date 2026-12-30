hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Qt apps (dolphin) follow the system dark/light setting, change that with:
-- gsettings set org.gnome.desktop.interface color-scheme prefer-dark   (or prefer-light)
hl.env("QT_QPA_PLATFORMTHEME", "xdgdesktopportal")

hl.config({
	general = {
		gaps_in = 3,
		gaps_out = 6,
		border_size = 2,
		col = {
			active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
			inactive_border = "rgba(595959aa)",
		},
		resize_on_border = true,
		layout = "dwindle",
	},

	decoration = {
		rounding = 6,
		-- shadow and blur off: saves battery
		shadow = { enabled = false },
		blur = { enabled = false },
	},

	dwindle = {
		preserve_split = true,
	},

	misc = {
		-- hyprpaper sets the wallpaper
		disable_hyprland_logo = true,
		-- links opened from the terminal focus the browser
		focus_on_activate = true,
	},
})

-- no gaps or border when a workspace has a single tiled window
hl.workspace_rule({ workspace = "w[tv1]s[false]", gaps_out = 0, gaps_in = 0 })
hl.window_rule({
	name = "single-window-no-border",
	match = { float = false, workspace = "w[tv1]s[false]" },
	border_size = 0,
	rounding = 0,
})

-- short animations. speed is in units of 100 ms
hl.curve("snappy", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.animation({ leaf = "global", enabled = true, speed = 2, bezier = "snappy" })
hl.animation({ leaf = "windows", enabled = true, speed = 2, bezier = "snappy", style = "popin 90%" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 1.5, bezier = "snappy", style = "fade" })

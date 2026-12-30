-- find a window's class with: hyprctl clients

-- always open an app on a given workspace: class = workspace
local appWorkspaces = {
	-- firefox = 2,
	-- Slack   = 4,
}
for class, ws in pairs(appWorkspaces) do
	hl.window_rule({ match = { class = "^" .. class .. "$" }, workspace = tostring(ws) })
end

-- dropdown terminal (SUPER + grave)
hl.window_rule({
	name = "dropterm",
	match = { class = "^dropterm$" },
	workspace = "special:term",
	float = true,
	size = { "monitor_w * 0.8", "monitor_h * 0.7" },
	center = true,
})

-- btop, opened by clicking the stats in Waybar
hl.window_rule({
	name = "btop",
	match = { class = "^btop$" },
	float = true,
	size = { "monitor_w * 0.75", "monitor_h * 0.75" },
	center = true,
})

-- bluetooth manager, opened from Waybar
hl.window_rule({
	name = "blueman",
	match = { class = "^blueman-manager$" },
	float = true,
	size = { 700, 500 },
	center = true,
})

-- small utility windows float
hl.window_rule({
	name = "float-dialogs",
	match = { class = "^(nm-connection-editor|hyprpolkitagent|org.kde.polkit-kde-authentication-agent-1)$" },
	float = true,
	center = true,
})

hl.window_rule({
	name = "picture-in-picture",
	match = { title = "^Picture-in-Picture$" },
	float = true,
	pin = true,
})

-- flameshot: draw its editor over the whole monitor
hl.window_rule({
	name = "flameshot",
	match = { class = "^flameshot$" },
	float = true,
	pin = true,
	decorate = false,
	no_anim = true,
	no_blur = true,
	no_shadow = true,
})
hl.window_rule({
	name = "flameshot-editor",
	match = { class = "^flameshot$", title = "^flameshot$" },
	move = { 0, 0 },
})
hl.window_rule({
	name = "flameshot-pin",
	match = { class = "^flameshot$", title = "^flameshot-pin$" },
	move = { "cursor_x - (window_w * 0.5)", "cursor_y - (window_h * 0.5)" },
})

-- keep the screen awake while something is fullscreen
hl.window_rule({
	name = "awake-fullscreen",
	match = { class = ".*" },
	idle_inhibit = "fullscreen",
})

-- from the default config
hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})
hl.window_rule({
	name = "fix-xwayland-drags",
	match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
	no_focus = true,
})

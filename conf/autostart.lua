local p = require("conf.programs")

-- Runs once at login, not on config reload.
hl.on("hyprland.start", function()
	hl.exec_cmd("hyprpaper")
	hl.exec_cmd("waybar")
	hl.exec_cmd("mako")
	hl.exec_cmd("nm-applet")
	hl.exec_cmd("blueman-applet")
	hl.exec_cmd("systemctl --user start hyprpolkitagent")
	-- needs package: hypridle
	hl.exec_cmd("hypridle")
	-- needs package: cliphist
	hl.exec_cmd("wl-paste --watch cliphist store")
	hl.exec_cmd(p.terminal)
end)

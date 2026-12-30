local p = require("conf.programs")
local dsp = hl.dsp
local mod = p.mod .. " + "

-- bind() also records a description for the cheat sheet (SUPER + slash)
local help = {}
local function bind(keys, desc, action, opts)
	opts = opts or {}
	opts.description = desc
	help[#help + 1] = string.format("%-28s %s", keys, desc)
	return hl.bind(keys, action, opts)
end
local function run(cmd)
	return dsp.exec_cmd(cmd)
end

-- apps
bind(mod .. "Return", "Terminal", run(p.terminal))
bind(mod .. "B", "Browser", run(p.browser))
bind(mod .. "E", "File manager", run(p.fileManager))
bind(mod .. "D", "App launcher", run(p.menu))
bind(mod .. "Escape", "Lock screen", run(p.lock))
bind(
	mod .. "V",
	"Clipboard history",
	run(
		[[sel=$(cliphist list | wofi --dmenu --prompt Clipboard) && [ -n "$sel" ] && printf '%s' "$sel" | cliphist decode | wl-copy]]
	)
)
bind(
	mod .. "SHIFT + N",
	"Do not disturb on/off",
	run([[makoctl mode -t dnd; makoctl mode | grep -q dnd || notify-send "Notifications on"]])
)

bind(mod .. "grave", "Dropdown terminal (tmux)", function()
	if #hl.get_windows({ class = "dropterm" }) == 0 then
		hl.exec_cmd("kitty --class dropterm tmux new-session -A -s drop")
	else
		hl.dispatch(dsp.workspace.toggle_special("term"))
	end
end)

-- screenshots
-- flameshot edits the monitor you are on, its window rules are in rules.lua
bind("Print", "Screenshot with flameshot", function()
	local mon = hl.get_active_monitor()
	hl.exec_cmd("flameshot screen --number " .. (mon and mon.id or 0) .. " --edit")
end)
bind(mod .. "Print", "Screenshot region to clipboard", run('grim -g "$(slurp)" - | wl-copy'))
bind(
	"SHIFT + Print",
	"Screenshot screen to ~/Pictures/Screenshots",
	run("mkdir -p ~/Pictures/Screenshots && grim ~/Pictures/Screenshots/$(date +%F_%H-%M-%S).png")
)

-- windows
bind(mod .. "Q", "Close window", dsp.window.close())
bind(mod .. "F", "Fullscreen", dsp.window.fullscreen({ mode = "fullscreen" }))
bind(mod .. "SHIFT + F", "Maximize", dsp.window.fullscreen({ mode = "maximized" }))
bind(mod .. "Space", "Toggle floating", dsp.window.float({ action = "toggle" }))
bind(mod .. "I", "Toggle split direction", dsp.layout("togglesplit"))
bind(mod .. "G", "Toggle tab group", dsp.group.toggle())
bind(mod .. "N", "Next tab in group", dsp.group.next())

-- hjkl: focus. SHIFT: move window. CTRL: move workspace to that monitor
for key, dir in pairs({ H = "left", J = "down", K = "up", L = "right" }) do
	bind(mod .. key, "Focus " .. dir, dsp.focus({ direction = dir }))
	bind(mod .. "SHIFT + " .. key, "Move window " .. dir, dsp.window.move({ direction = dir }))
	bind(mod .. "CTRL + " .. key, "Workspace to monitor " .. dir, dsp.workspace.move({ monitor = dir }))
end

-- resize mode: SUPER + R, then hjkl, Escape or Return to leave
bind(mod .. "R", "Resize mode (hjkl, Escape to leave)", dsp.submap("resize"))
hl.define_submap("resize", function()
	local step = 40
	for key, d in pairs({ H = { -step, 0 }, J = { 0, step }, K = { 0, -step }, L = { step, 0 } }) do
		hl.bind(key, dsp.window.resize({ x = d[1], y = d[2], relative = true }), { repeating = true })
	end
	hl.bind("Escape", dsp.submap("reset"))
	hl.bind("Return", dsp.submap("reset"))
end)

bind(mod .. "mouse:272", "Drag window", dsp.window.drag(), { mouse = true })
bind(mod .. "mouse:273", "Resize window", dsp.window.resize(), { mouse = true })

-- workspaces
for i = 1, 10 do
	local key = i % 10
	bind(mod .. key, "Go to workspace " .. i, dsp.focus({ workspace = i }))
	bind(mod .. "SHIFT + " .. key, "Send window to workspace " .. i, dsp.window.move({ workspace = i }))
end
bind(mod .. "Tab", "Previous workspace", dsp.focus({ workspace = "previous" }))
bind(mod .. "S", "Toggle scratchpad", dsp.workspace.toggle_special("magic"))
bind(mod .. "SHIFT + S", "Send window to scratchpad", dsp.window.move({ workspace = "special:magic" }))
bind(mod .. "mouse_down", "Next workspace", dsp.focus({ workspace = "e+1" }))
bind(mod .. "mouse_up", "Previous workspace", dsp.focus({ workspace = "e-1" }))

-- media keys (also work on the lock screen)
local held = function()
	return { locked = true, repeating = true }
end
local once = function()
	return { locked = true }
end
bind("XF86AudioRaiseVolume", "Volume up", run("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), held())
bind("XF86AudioLowerVolume", "Volume down", run("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), held())
bind("XF86AudioMute", "Mute", run("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), once())
bind("XF86AudioMicMute", "Mute microphone", run("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), once())
bind("XF86MonBrightnessUp", "Brightness up", run("brightnessctl -e4 -n2 set 5%+"), held())
bind("XF86MonBrightnessDown", "Brightness down", run("brightnessctl -e4 -n2 set 5%-"), held())
bind("XF86AudioNext", "Next track", run("playerctl next"), once())
bind("XF86AudioPrev", "Previous track", run("playerctl previous"), once())
bind("XF86AudioPlay", "Play/pause", run("playerctl play-pause"), once())
bind("XF86AudioPause", "Play/pause", run("playerctl play-pause"), once())

-- session
bind(mod .. "X", "Power menu", run("~/.config/hypr/scripts/power-menu.sh"))
bind(
	mod .. "SHIFT + M",
	"Log out",
	run("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)

bind(mod .. "slash", "Show these keybinds", function()
	table.sort(help)
	local text = table.concat(help, "\n"):gsub("'", "'\\''")
	hl.exec_cmd("printf '%s' '" .. text .. "' | wofi --dmenu --prompt Keybinds --width 700 --height 600")
end)

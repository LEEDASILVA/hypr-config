hl.config({
	input = {
		kb_layout = "us",
		-- kb_options = "caps:escape", -- Caps Lock acts as Escape (nice in nvim)

		-- ms before a held key repeats
		repeat_delay = 250,
		-- repeats per second
		repeat_rate = 40,

		follow_mouse = 1,
		sensitivity = 0,

		touchpad = {
			natural_scroll = false,
			disable_while_typing = true,
		},
	},
	cursor = {
		hide_on_key_press = true,
	},
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

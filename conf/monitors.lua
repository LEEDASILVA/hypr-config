-- monitors, and which workspaces live on which screen
-- the number of external monitors picks the setup automatically on plug/unplug

local LAPTOP = "eDP-1"

hl.monitor({ output = LAPTOP, mode = "preferred", position = "0x0", scale = 1 })

-- any other monitor: best mode, placed to the right of the existing ones
hl.monitor({ output = "", mode = "preferred", position = "auto-right", scale = 1 })

-- to fix a specific monitor's place, use its description from `hyprctl monitors`:
-- hl.monitor({ output = "desc:Dell Inc. DELL U2720Q ABC123", mode = "preferred", position = "1920x0", scale = 1.5 })

-- externals are numbered left to right
local setups = {
	-- on the go
	[0] = { laptop = { 1, 10 } },
	-- home: 1 external
	[1] = { { 1, 7 }, laptop = { 8, 10 } },
	-- work: 2 externals
	[2] = { { 1, 4 }, { 5, 8 }, laptop = { 9, 10 } },
}

-- returns { [workspace] = monitor name } for what is plugged in now
local function plan()
	local externals, hasLaptop = {}, false
	for _, m in ipairs(hl.get_monitors()) do
		if m.name == LAPTOP then
			hasLaptop = true
		else
			externals[#externals + 1] = m
		end
	end
	table.sort(externals, function(a, b)
		return a.x < b.x
	end)

	local result = {}
	local setup = setups[math.min(#externals, 2)]
	local function assign(range, monitor)
		for ws = range[1], range[2] do
			result[ws] = monitor
		end
	end
	for i, range in ipairs(setup) do
		assign(range, externals[i].name)
	end
	if hasLaptop then
		assign(setup.laptop, LAPTOP)
	end
	return result
end

local function applyRules()
	local target = plan()
	for ws, monitor in pairs(target) do
		hl.workspace_rule({ workspace = tostring(ws), monitor = monitor })
	end
	return target
end

-- move workspaces that are already open to their screen, keeping your focus
local function rearrange()
	local target = applyRules()
	local focused = hl.get_active_workspace()
	local focusedId = focused and focused.id
	for _, ws in ipairs(hl.get_workspaces()) do
		local monitor = ws.id and target[ws.id]
		if monitor and ws.monitor and ws.monitor.name ~= monitor then
			hl.dispatch(hl.dsp.workspace.move({ workspace = tostring(ws.id), monitor = monitor }))
		end
	end
	-- a new screen starts on a spare workspace; show the first one of its range instead
	for _, m in ipairs(hl.get_monitors()) do
		local active = m.active_workspace
		if not (active and target[active.id] == m.name) then
			for ws = 1, 10 do
				if target[ws] == m.name then
					hl.dispatch(hl.dsp.focus({ workspace = tostring(ws) }))
					break
				end
			end
		end
	end
	if focusedId and focusedId > 0 then
		hl.dispatch(hl.dsp.focus({ workspace = tostring(focusedId) }))
	end
end

-- docks announce monitors one by one, so wait for things to settle
local pending
local function rearrangeSoon()
	if pending then
		pending:set_enabled(false)
	end
	pending = hl.timer(rearrange, { timeout = 500, type = "oneshot" })
end

hl.on("monitor.added", rearrangeSoon)
hl.on("monitor.removed", rearrangeSoon)

applyRules()

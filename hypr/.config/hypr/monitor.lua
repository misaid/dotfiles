-- ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
-- ┃  MONITORS                                  ┃
-- ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛
hl.monitor({
	output = "DP-2",
	mode = "1920x1080@239.5",
	position = "0x0",
	scale = 1,
})

hl.monitor({
	output = "HDMI-A-1",
	mode = "1920x1080@60",
	position = "1920x0",
	scale = 1,
})

hl.monitor({
	output = "DP-1",
	mode = "preferred",
	-- Mirrored outputs share the source monitor's layout position.
	position = "0x0",
	scale = 1,
	mirror = "DP-2",
})

-- ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
-- ┃  WORKSPACES                                ┃
-- ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛
for workspace = 1, 4 do
	hl.workspace_rule({
		workspace = tostring(workspace),
		monitor = "DP-2",
	})
end

hl.workspace_rule({
	workspace = "5",
	monitor = "DP-2",
})

hl.workspace_rule({
	workspace = "6",
	monitor = "HDMI-A-1",
})

hl.workspace_rule({
	workspace = "7",
	monitor = "HDMI-A-1",
})

hl.workspace_rule({ workspace = "special:obsidian" })
hl.workspace_rule({ workspace = "special:spotify" })

-- ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
-- ┃  WORKSPACE LAUNCHERS                       ┃
-- ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛
-- on_created_empty is deprecated; launch into a workspace the first time it's
-- created empty via the workspace.created event instead.
local created_empty_launchers = {
	["5"] = "thunderbird",
	["6"] = "btop",
	["special:obsidian"] = "md.obsidian.Obsidian",
	["special:spotify"] = "spotify-launcher",
}
hl.on("workspace.created", function(ws)
	local launcher = created_empty_launchers[ws.name]
	if launcher and ws.is_empty then
		hl.exec_cmd(launcher)
	end
end)

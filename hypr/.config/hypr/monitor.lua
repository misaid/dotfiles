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
-- Always launch via `uwsm app --` so apps get their own systemd scope instead of
-- inheriting the compositor's cgroup. Otherwise an OOM kill of one of these
-- apps counts against wayland-wm@ and (with OOMPolicy=stop) takes the whole
-- session down with it.
local created_empty_launchers = {
	["5"] = "uwsm app -- thunderbird",
	["6"] = "uwsm app -- btop",
	["special:obsidian"] = "uwsm app -- md.obsidian.Obsidian",
	["special:spotify"] = "uwsm app -- spotify-launcher",
}
hl.on("workspace.created", function(ws)
	local launcher = created_empty_launchers[ws.name]
	if launcher and ws.is_empty then
		hl.exec_cmd(launcher)
	end
end)

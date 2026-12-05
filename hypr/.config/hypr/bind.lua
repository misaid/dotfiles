local terminal = "uwsm app -- ghostty"
local file_manager = "uwsm app -- dolphin"
local menu = "caelestia shell drawers toggle launcher"
local browser = "uwsm app -- app.zen_browser.zen"
local main_mod = "SUPER"
local home = os.getenv("HOME") -- not /home/<user>: the same config runs on several machines

-- ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
-- ┃  LAUNCHERS & APPS                          ┃
-- ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛
hl.bind(main_mod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(main_mod .. " + F", hl.dsp.exec_cmd(browser))
hl.bind(main_mod .. " + E", hl.dsp.exec_cmd(file_manager))
hl.bind(main_mod .. " + N", hl.dsp.exec_cmd("uwsm app -- nwg-drawer"))
hl.bind(main_mod .. " + space", hl.dsp.exec_cmd(menu))
hl.bind("SUPER + SHIFT + space", hl.dsp.exec_cmd("ulauncher-toggle"))
hl.bind(main_mod .. " + T", hl.dsp.exec_cmd("caelestia emoji -p"))
hl.bind("SUPER + C", hl.dsp.exec_cmd("uwsm app -- kitty --class clipse -e clipse"))

-- ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
-- ┃  SESSION & SYSTEM                          ┃
-- ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛
hl.bind(main_mod .. " + M", hl.dsp.exit())
hl.bind(main_mod .. " + G", hl.dsp.exec_cmd("caelestia shell lock lock"))
hl.bind(
	"SUPER + SHIFT + R",
	hl.dsp.exec_cmd("sh -c 'pkill -f \"qs -c caelestia\"; sleep 1; uwsm app -- caelestia shell -d'")
)
hl.bind(main_mod .. " + X", hl.dsp.exec_cmd("grimblast copy area"))
hl.bind("SUPER + SHIFT + C", hl.dsp.exec_cmd(home .. "/Scripts/caffeine.zsh"))
hl.bind(main_mod .. " + B", hl.dsp.exec_cmd("zsh " .. home .. "/.config/hypr/bluetooth-toggle.zsh"))
hl.bind("SUPER + SHIFT + B", hl.dsp.exec_cmd(home .. "/Scripts/connect.zsh"))

-- ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
-- ┃  WINDOW MANAGEMENT                         ┃
-- ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛
hl.bind(main_mod .. " + W", hl.dsp.window.close())
hl.bind(main_mod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + SHIFT + Z", hl.dsp.window.pseudo())
hl.bind("SUPER + SHIFT + J", hl.dsp.layout("togglesplit"))
hl.bind("SUPER + SHIFT + M", hl.dsp.window.fullscreen({ mode = 1, action = "toggle" }))

-- ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
-- ┃  FOCUS / MOVE / SWAP                       ┃
-- ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛
local directions = {
	H = "left",
	L = "right",
	K = "up",
	J = "down",
}

for key, direction in pairs(directions) do
	hl.bind(main_mod .. " + " .. key, hl.dsp.focus({ direction = direction }))
	hl.bind("SUPER + ALT + " .. key, hl.dsp.window.move({ direction = direction }))
	hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.swap({ direction = direction }))
end

-- ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
-- ┃  WORKSPACES                                ┃
-- ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛
for workspace = 1, 10 do
	local key = workspace % 10
	hl.bind(main_mod .. " + " .. key, hl.dsp.focus({ workspace = workspace }))
	hl.bind(main_mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = workspace }))
end

hl.bind(main_mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(main_mod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(main_mod .. " + Right", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(main_mod .. " + Left", hl.dsp.focus({ workspace = "e-1" }))

-- ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
-- ┃  SPECIAL WORKSPACES                        ┃
-- ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛
-- Workspace rules and created-empty launchers for these live in monitor.lua
-- alongside every other workspace rule.
hl.bind(main_mod .. " + S", hl.dsp.workspace.toggle_special("spotify"))
hl.bind(main_mod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:spotify" }))

hl.bind(main_mod .. " + O", hl.dsp.workspace.toggle_special("obsidian"))
hl.bind(main_mod .. " + SHIFT + O", hl.dsp.window.move({ workspace = "special:obsidian" }))

-- ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
-- ┃  MOUSE                                     ┃
-- ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛
hl.bind(main_mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(main_mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
-- ┃  MEDIA & SCREEN                            ┃
-- ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛
-- Volume
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"), { repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { repeating = true })

-- Per-player volume / play-pause / track skip
for _, player in ipairs({ "spotify", "cider", "ncspot" }) do
	hl.bind("XF86AudioMute", hl.dsp.exec_cmd("playerctl --player=" .. player .. " play-pause"), { locked = true })
	hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl --player=" .. player .. " play-pause"), { locked = true })
	hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl --player=" .. player .. " play-pause"), { locked = true })
	hl.bind(main_mod .. " + XF86AudioRaiseVolume", hl.dsp.exec_cmd("playerctl --player=" .. player .. " volume 0.1+"), {
		locked = true,
		repeating = true,
	})
	hl.bind(main_mod .. " + XF86AudioLowerVolume", hl.dsp.exec_cmd("playerctl --player=" .. player .. " volume 0.1-"), {
		locked = true,
		repeating = true,
	})
	-- SUPER + Left/Right already drive workspace focus, so track skip lives on SHIFT
	hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl --player=" .. player .. " previous"), { locked = true })
	hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl --player=" .. player .. " next"), { locked = true })
	hl.bind("SUPER + SHIFT + Left", hl.dsp.exec_cmd("playerctl --player=" .. player .. " previous"), { locked = true })
	hl.bind("SUPER + SHIFT + Right", hl.dsp.exec_cmd("playerctl --player=" .. player .. " next"), { locked = true })
end

-- Screen temperature (lower Kelvin = warmer, higher = cooler)
hl.bind(
	"SUPER + SHIFT + XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("hyprctl hyprsunset temperature -250"),
	{ repeating = true }
)
hl.bind(
	"SUPER + SHIFT + XF86AudioLowerVolume",
	hl.dsp.exec_cmd("hyprctl hyprsunset temperature +250"),
	{ repeating = true }
)

-- ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
-- ┃  SUBMAPS                                   ┃
-- ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛
hl.bind("SUPER + ALT + R", hl.dsp.submap("resize"))
hl.define_submap("resize", "reset", function()
	hl.bind("L", hl.dsp.window.resize({ x = 40, y = 0, relative = true }), { repeating = true })
	hl.bind("H", hl.dsp.window.resize({ x = -40, y = 0, relative = true }), { repeating = true })
	hl.bind("K", hl.dsp.window.resize({ x = 0, y = -40, relative = true }), { repeating = true })
	hl.bind("J", hl.dsp.window.resize({ x = 0, y = 40, relative = true }), { repeating = true })
end)

-- Pass every key (Super included) to a focused VM. Super+F12 toggles.
-- Needed when the VM runs its own Hyprland under this one.
hl.bind("SUPER + F12", hl.dsp.submap("vm"))
hl.define_submap("vm", "reset", function()
	hl.bind("SUPER + F12", hl.dsp.submap("reset"))
end)

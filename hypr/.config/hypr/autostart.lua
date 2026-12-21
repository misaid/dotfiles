-- ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
-- ┃  RELOAD-TIME EXEC                          ┃
-- ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛

-- ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
-- ┃  STARTUP EXEC (exec-once)                  ┃
-- ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛
-- Legacy `exec-once` entries only run when the compositor starts.
-- Order matters here (see inline notes below) -- do not alphabetize.
hl.on("hyprland.start", function()
	local commands = {
		[[gsettings set org.gnome.desktop.interface color-scheme "prefer-dark"]],
		[[gsettings set org.gnome.desktop.interface gtk-theme "Breeze-Dark"]],
		-- Loads every plugin enabled through hyprpm, including hypr-seam. Skipped on
		-- NixOS, which has no hyprpm headers (hyprpm update can't work there) and
		-- loads hypr-seam from a user service instead.
		[[sh -c '[ -e /etc/NIXOS ] || hyprpm reload -n']],
		"uwsm app -- hypridle",
		-- require("seam") in hyprland.lua runs during the initial config parse,
		-- before this plugin load has had a chance to register its config
		-- keys, so that first pass silently fails to apply seam.lua's values.
		-- Re-trigger a reload shortly after the plugin is up so it gets
		-- applied for real (same delayed-start pattern as the EasyEffects
		-- entry below).
		"uwsm app -- hyprsunset",
		-- "sh -c 'sleep 1 && hyprctl reload'",
		"uwsm app -- nm-applet",
		"uwsm app -- hyprctl setcursor BreezeX-RosePineDawn-Linux 24",
		"uwsm app -- systemctl --user start plasma-polkit-agent",
		"uwsm app -- caelestia shell start -d",
		-- EasyEffects 8.x Qt has a native tray icon, but it only shows if the
		-- StatusNotifierWatcher host (caelestia) is already up. Delay start so
		-- QSystemTrayIcon::isSystemTrayAvailable() is true. --service-mode
		-- replaces deprecated --gapplication-service; -w hides the window to tray.
		"uwsm app -- sh -c 'sleep 5 && flatpak run com.github.wwmm.easyeffects --service-mode -w'",
		"uwsm app -- wl-paste --type text --watch cliphist store",
		"uwsm app -- wl-paste --type image --watch cliphist store",
		"uwsm app -- clipse -listen",
		-- LibrePods: both AppImages (identical sha256) abort on every launch
		-- (Rust panic at src/main.rs:53). ~/Scripts/librepods (older build) works,
		-- but only when Bluetooth is up -- it aborts if the adapter is down,
		-- so skip the launch unless the adapter is powered.
		-- "uwsm app -- sh -c 'sleep 20 && bluetoothctl show | grep -q \"Powered: yes\" && exec /home/archmo/Scripts/librepods --start-minimized'",
		"dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP",
		"uwsm app -- sunshine",
		"hyprctl dispatch workspace 1",
	}

	for _, command in ipairs(commands) do
		hl.exec_cmd(command)
	end
end)

hl.on("hyprland.start", function()
	hl.exec_cmd("uwsm app -- google-chrome-stable", { workspace = "7 silent" })
	hl.exec_cmd("uwsm app -- thunderbird", { workspace = "5 silent" })
	hl.exec_cmd("uwsm app -- ghostty -e btop", { workspace = "6 silent" })
end)

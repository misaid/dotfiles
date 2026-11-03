-- With UWSM, these are ideally exported from ~/.config/uwsm/env and
-- ~/.config/uwsm/env-hyprland. They remain here to preserve the old config.

-- ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
-- ┃  ENVIRONMENT VARIABLES                     ┃
-- ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛
local environment = {
	ELECTRON_DISABLE_GPU = "true",
	ELECTRON_ENABLE_OZONE = "true",
	ELECTRON_OZONE_PLATFORM_HINT = "wayland",
	GBM_BACKEND = "nvidia-drm",
	HYPRCURSOR_SIZE = "24",
	LIBVA_DRIVER_NAME = "nvidia",
	NVD_BACKEND = "direct",
	QT_QPA_PLATFORMTHEME = "qt6ct",
	XCURSOR_SIZE = "24",
	XDG_CURRENT_DESKTOP = "Hyprland",
	XDG_SESSION_TYPE = "wayland",
	__GLX_VENDOR_LIBRARY_NAME = "nvidia",
}

for name, value in pairs(environment) do
	hl.env(name, value)
end

-- ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
-- ┃  SEAM PLUGIN                               ┃
-- ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛
hl.config({
	plugin = {
		seam = {
			-- Uniform base corner radius used for any corner that doesn't
			-- have its own rounding_* override below. This is the radius
			-- windows render at when the seam effect isn't flattening them.
			rounding = 22,
			round_borders = true,
			round_shadows = true,

			-- Per-corner base radius overrides. Each one falls back to
			-- `rounding` above when left unset, so you only need to set the
			-- corners you want to differ. Commented out here since "unset"
			-- has no literal Lua value — uncomment and set a number to
			-- override a specific corner.
			-- rounding_topleft = 22,
			-- rounding_topright = 22,
			-- rounding_bottomleft = 22,
			-- rounding_bottomright = 22,

			-- Squircle exponent for the corner curve shape. 2.0 matches a
			-- regular rounded-rectangle curve (Hyprland's native look).
			-- Raise it for a more squared-off "squircle" corner.
			rounding_power = 2.0,

			-- Global master switch for the seam effect. When false, windows
			-- just render with ordinary per-corner rounding and nothing
			-- ever flattens, regardless of adjacency.
			enabled = true,

			-- Radius a corner collapses to once it's flagged as touching a
			-- neighboring tiled window (a book-seam corner instead of a
			-- fully rounded one).
			seam_radius = 2,

			-- Maximum gap, in pixels, between two window edges that still
			-- counts as "touching" for seam purposes. Covers gaps_in plus
			-- floating-point/scale slop.
			tolerance = 6,

			-- Eases a corner's radius between its base and seam values
			-- instead of snapping instantly when adjacency changes.
			animate = true,

			-- Duration, in milliseconds, of that easing transition.
			animation_speed = 1000,

			-- Name of a bezier curve already registered via hl.curve(...)
			-- (or a `bezier =` line in a plain .conf config) to drive the
			-- easing above. Driven by the "myBezier" overshoot curve
			-- defined in hyprland.lua so corners snap-settle instead of
			-- easing flatly.
			animation_curve = "myBezier",

			-- Off by default. Some GPU-accelerated apps (Firefox, Zen
			-- Browser) draw their whole window into a covering subsurface
			-- that paints square on top of the correctly-rounded main
			-- surface, so their corners look unrounded. Turning this on
			-- rounds that subsurface too, at just the corners it shares
			-- with the window (an embedded video in the middle of a page
			-- stays square, as it should). Not yet tested against every
			-- app that uses this pattern (e.g. mpv) -- enable per taste.
			force_round_risky_surfaces = true,
		},
	},
})
-- ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
-- ┃  SEAM RULES (per-workspace personalities)  ┃
-- ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛
-- Special workspaces: seam on, standard rounding.
hl.plugin.seam.rule({ workspace = { 4, 5, "special:spotify", "special:obsidian" }, seam = false })

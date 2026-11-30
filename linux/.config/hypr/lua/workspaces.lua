--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
	-- Ignore maximize requests from all apps. You'll probably like this.
	name = "suppress-maximize-events",
	match = { class = "*" },

	suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(true)

hl.window_rule({
	-- Fix some dragging issues with XWayland
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})

-- All games: workspace 6, fullscreen, no idle while fullscreen.
-- Steam/umu report class `steam_app_default`; Lutris/Wine report the exe name as class.
hl.window_rule({
	name = "steam-games",
	match = { class = "^(steam_app_default|.*\\.[eE][xX][eE])$" },
	workspace = "6",
	fullscreen = true,
	idle_inhibit = "fullscreen",
})

local acer = "desc:Acer Technologies XV272U V3"
local virtual = "VIRTUAL-1"

for i = 1, 5 do hl.workspace_rule({ workspace = tostring(i), monitor = acer, default = (i == 1) }) end
for i = 6, 10 do hl.workspace_rule({ workspace = tostring(i), monitor = virtual, default = (i == 6) }) end

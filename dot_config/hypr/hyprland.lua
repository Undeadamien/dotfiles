local config = require("config")

local mainMod = "SUPER"

hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })

local wallpaper_script = "~/.config/hypr/script/wallpaper_selector.sh"

hl.on("hyprland.start", function()
	hl.exec_cmd("awww-daemon")
	hl.exec_cmd("thunar --daemon")
	hl.exec_cmd(wallpaper_script)
	hl.exec_cmd("wlsunset -l 48.9 -L 2.5")
	hl.exec_cmd("hypridle")
	hl.exec_cmd("wl-paste --watch cliphist store")
	hl.exec_cmd("qs -c bar")
	hl.exec_cmd("qbittorrent")
	hl.exec_cmd("mpc random on & mpc repeat on")
	hl.exec_cmd("[workspace 1 silent] qutebrowser")
	hl.timer(function()
		hl.exec_cmd("[workspace 1 silent] kitty")
	end, { timeout = 2000, type = "oneshot" })
	hl.exec_cmd("[workspace " .. config.workspaces .. " silent] discord --start-minimized")
end)
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "Adwaita")
hl.env("HYPRCURSOR_THEME", "Adwaita")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")

hl.config({
	general = {
		gaps_in = config.gaps / 2,
		gaps_out = config.gaps,
		float_gaps = config.gaps,
		border_size = 1,
		col = {
			active_border = "rgba(" .. config.colors.border:gsub("#", "") .. "ff)",
			inactive_border = "rgba(" .. config.colors.bg_alt:gsub("#", "") .. "ff)",
		},
		resize_on_border = false,
		allow_tearing = false,
		layout = "dwindle",
	},
	cursor = { inactive_timeout = 3, no_hardware_cursors = true },
	decoration = {
		rounding = config.rounding,
		active_opacity = 0.925,
		inactive_opacity = 0.90,
		blur = {
			enabled = false,
			new_optimizations = true,
			size = 3,
			passes = 2,
			noise = 0.2,
			vibrancy = 0.1696,
		},
		shadow = {
			enabled = true,
			range = 1,
			sharp = true,
			color = "rgba(" .. config.colors.bg:gsub("#", "") .. "80)",
		},
	},
	dwindle = {
		preserve_split = true,
		force_split = 2,
	},
	master = { new_status = "slave" },
	scrolling = {
		focus_fit_method = 0,
		column_width = 3 / 5,
		fullscreen_on_one_column = false,
	},
	misc = {
		force_default_wallpaper = 0,
		disable_hyprland_logo = true,
	},
	input = {
		kb_layout = "us",
		kb_variant = "",
		kb_model = "",
		kb_options = "caps:none",
		kb_rules = "",
		follow_mouse = 2,
		sensitivity = 0,
		accel_profile = "flat",
		numlock_by_default = true,
		touchpad = { natural_scroll = true, disable_while_typing = true },
		touchdevice = { enabled = false },
	},
	xwayland = { force_zero_scaling = true },
	ecosystem = { no_update_news = true },
})

hl.curve("fast", { type = "bezier", points = { { 0.33, 1 }, { 0.68, 1 } } })
hl.animation({ leaf = "windows", enabled = true, speed = 3, bezier = "fast", style = "slide" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 5, bezier = "fast", style = "slide" })
hl.animation({ leaf = "border", enabled = true, speed = 2, bezier = "fast" })
hl.animation({ leaf = "fade", enabled = true, speed = 2, bezier = "fast" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 2.5, bezier = "fast", style = "slidevert" })
hl.animation({ leaf = "layers", enabled = true, speed = 5, bezier = "fast", style = "fade" })

hl.bind(mainMod .. " + e", hl.dsp.exec_cmd("rofi -show drun"))
hl.bind(mainMod .. " + r", hl.dsp.exec_cmd("quickshell --no-duplicate -c wallpaper"))
hl.bind(mainMod .. " + i", hl.dsp.exec_cmd("cliphist list | rofi -dmenu | cliphist decode | wl-copy"))
hl.bind(mainMod .. " + w", hl.dsp.exec_cmd("rofi -show window"))
hl.bind(mainMod .. " + q", hl.dsp.exec_cmd("kitty"))
hl.bind(mainMod .. " + SHIFT + n", hl.dsp.global("quickshell:notifications-history"))
hl.bind(mainMod .. " + CTRL + n", hl.dsp.global("quickshell:notifications-dnd"))
hl.bind(mainMod .. " + B", hl.dsp.global("quickshell:bar-visibility"))

local function notify_volume()
	return [[notify-send -t 2000 -h string:x-canonical-private-synchronous:volume -h int:transient:1 "Volume: $(wpctl get-volume @DEFAULT_SINK@ | awk '{printf "%d%% %s", $2*100, $3}')"]]
end
hl.bind("code:121", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_SINK@ toggle && " .. notify_volume()))
hl.bind("code:122", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_SINK@ 5%- && " .. notify_volume()), { repeating = true })
hl.bind("code:123", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_SINK@ 5%+ && " .. notify_volume()), { repeating = true })

local function notify_media()
	return [[notify-send -t 2000 -h string:x-canonical-private-synchronous:media -h int:transient:1 "Media: $(mpc status %state% | sed 's/.*/\u&/')"]]
end
hl.bind(
	"code:172",
	hl.dsp.exec_cmd('if [ -z "$(mpc playlist)" ]; then mpc add / && mpc play; else mpc toggle; fi; ' .. notify_media())
)
hl.bind("code:171", hl.dsp.exec_cmd("mpc next && " .. notify_media()))
hl.bind("code:144", hl.dsp.exec_cmd("mpc prev && " .. notify_media()))
hl.bind("code:174", hl.dsp.exec_cmd("mpc stop && " .. notify_media()))

local function notify_brightness()
	return [[notify-send -t 2000 -h string:x-canonical-private-synchronous:brightness -h int:transient:1 "Brightness: $(brightnessctl -m --class=backlight | awk -F, '{print $4}')"]]
end
hl.bind("code:232", hl.dsp.exec_cmd("brightnessctl s 10%- && " .. notify_brightness()), { repeating = true })
hl.bind("code:233", hl.dsp.exec_cmd("brightnessctl s 10%+ && " .. notify_brightness()), { repeating = true })
hl.bind("code:107", hl.dsp.exec_cmd("~/.config/hypr/script/screenshot.sh"))

hl.bind(mainMod .. " + f", hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind(mainMod .. " + SHIFT + f", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mainMod .. " + c", hl.dsp.window.close())
hl.bind(mainMod .. " + s", function()
	local ws = hl.get_active_workspace()
	if not ws then
		return
	end
	if ws.tiled_layout == "dwindle" then
		hl.dispatch(hl.dsp.layout("togglesplit"))
	end
end)
hl.bind(mainMod .. " + SHIFT + m", hl.dsp.exit())
hl.bind(mainMod .. " + SHIFT + p", hl.dsp.window.pin())
hl.bind(mainMod .. " + SHIFT + c", hl.dsp.window.center())
hl.bind(mainMod .. " + CTRL + f", hl.dsp.window.float({ action = "toggle" }))

hl.bind(mainMod .. " + GRAVE", function()
	local layouts = { "dwindle", "scrolling" }
	local workspace = hl.get_active_workspace()
	local next_layout = "scrolling"
	if not workspace then
		return
	end
	for i = 1, #layouts do
		if layouts[i] == workspace.tiled_layout then
			next_layout = layouts[(i % #layouts) + 1]
			break
		end
	end
	hl.workspace_rule({ workspace = workspace.name, layout = next_layout })
	hl.exec_cmd(
		string.format(
			[[notify-send -t 2000 -h string:x-canonical-private-synchronous:layout -h int:transient:1 "Layout: %s"]],
			next_layout:lower():gsub("^%l", string.upper)
		)
	)
end)

hl.bind(
	mainMod .. " + code:20",
	hl.dsp.window.resize({ x = -config.gaps, y = 0, relative = true }),
	{ repeating = true }
)
hl.bind(
	mainMod .. " + code:21",
	hl.dsp.window.resize({ x = config.gaps, y = 0, relative = true }),
	{ repeating = true }
)
hl.bind(
	mainMod .. " + SHIFT + code:20",
	hl.dsp.window.resize({ x = 0, y = -config.gaps, relative = true }),
	{ repeating = true }
)

hl.bind(
	mainMod .. " + SHIFT + code:21",
	hl.dsp.window.resize({ x = 0, y = config.gaps, relative = true }),
	{ repeating = true }
)

local dirmap = { h = "l", l = "r", k = "u", j = "d" }

for key, dir in pairs(dirmap) do
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ direction = dir }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.swap({ direction = dir }))
	hl.bind(mainMod .. " + CTRL + " .. key, hl.dsp.window.move({ direction = dir }))
end

hl.bind(mainMod .. " + n", hl.dsp.window.cycle_next())
hl.bind(mainMod .. " + p", hl.dsp.window.cycle_next({ prev = true }))

for i = 1, config.workspaces do
	hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
	hl.bind(mainMod .. " + CTRL + " .. i, hl.dsp.window.move({ workspace = i, follow = false }))
end

hl.bind(mainMod .. " + TAB", function()
	local ws = hl.get_active_workspace()
	if not ws then
		return
	end
	hl.dispatch(hl.dsp.focus({ workspace = (ws.id % config.workspaces) + 1 }))
end)
hl.bind(mainMod .. " + SHIFT + TAB", function()
	local ws = hl.get_active_workspace()
	if not ws then
		return
	end
	hl.dispatch(hl.dsp.focus({ workspace = (ws.id + config.workspaces - 2) % config.workspaces + 1 }))
end)

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.window_rule({ match = { class = "krita" }, opacity = "1 override" })
hl.window_rule({ match = { class = "PenTablet" }, workspace = config.workspaces .. " silent" })
hl.window_rule({ match = { title = ".*YouTube.*" }, opacity = "1 override" })
hl.window_rule({ match = { title = "mpv.*" }, opacity = "1 override" })

hl.bind(mainMod .. " + m", function()
	hl.exec_cmd("quickshell --no-duplicate -c lockscreen")
end)
hl.bind(mainMod .. " + o", function()
	hl.dispatch(hl.dsp.window.set_prop({ prop = "opaque", value = "toggle" }))
end)

local allOpaqueRule = hl.window_rule({
	name = "all-opaque",
	enabled = false,
	match = { initial_title = ".*" },
	opacity = "1 override",
})
hl.bind(mainMod .. " + SHIFT + o", function()
	local state = not allOpaqueRule:is_enabled()
	allOpaqueRule:set_enabled(state)
	hl.exec_cmd(
		string.format(
			[[notify-send -t 2000 -h string:x-canonical-private-synchronous:opaque -h int:transient:1 "Global opacity: %s"]],
			state and "Enabled" or "Disabled"
		)
	)
end)

hl.layer_rule({ match = { namespace = "rofi" }, dim_around = true })
hl.layer_rule({ match = { namespace = "quickshell_bar" }, animation = "slide top" })
hl.layer_rule({ match = { namespace = "quickshell_wallpaper" }, dim_around = true })

hl.workspace_rule({
	workspace = "f[1]",
	gaps_out = 0,
	no_border = true,
})

hl.bind(mainMod .. " + t", function()
	local state = hl.get_config("input.touchdevice.enabled")
	hl.config({ input = { touchdevice = { enabled = not state } } })
	hl.exec_cmd(
		string.format(
			[[notify-send -t 2000 -h string:x-canonical-private-synchronous:touchdevice -h int:transient:1 "Touchdevice: %s"]],
			state and "Disabled" or "Enabled"
		)
	)
end)

--DUMMY
hl.bind(mainMod .. " + SHIFT + b", function()
	hl.exec_cmd("quickshell --no-duplicate -c dummy")
end)
hl.window_rule({
	match = { title = "quickshell_dummy" },
	no_shadow = true,
	border_size = 0,
})

--NWNEE
local nwneeKeybind = hl.bind(
	"ALT_L",
	hl.dsp.exec_cmd("~/.config/hypr/script/nwnee_click.sh"),
	{ repeating = false, release = true, ignore_mods = true }
)
nwneeKeybind:set_enabled(false)
local function updateNwnee(win)
	local focused = win ~= nil
		and win.initial_title ~= nil
		and win.initial_title:find("Neverwinter Nights", 1, true) ~= nil
	nwneeKeybind:set_enabled(focused)
	hl.exec_cmd('PID=$(pgrep -x nwmain-linux) && wpctl set-mute -p "$PID" ' .. (focused and "0" or "1"))
end
hl.on("window.active", updateNwnee)
updateNwnee(hl.get_active_window())

if config.chassis == "laptop" then
	hl.config({
		animations = { enabled = false },
		decoration = {
			--shadow = { enabled = false },
			blur = { enabled = false },
		},
	})
end

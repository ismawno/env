-- Hyprland 0.57 (NixOS 26.11) reads only this Lua file; hyprland.conf is ignored.
-- Wiki: https://wiki.hypr.land/configuring/
-- Check it without starting a session: Hyprland --verify-config -c <this file>

-- Catppuccin Mocha (the full palette is in mocha.conf, which hyprlock still uses)
local mauve    = "rgb(cba6f7)"
local peach    = "rgb(fab387)"
local overlay1 = "rgb(7f849c)"
local mantle   = "rgb(181825)"
local crust    = "rgb(11111b)"
local sunset   = { colors = { mauve, peach }, angle = 45 }

local terminal = "ghostty"
local menu     = "wofi --show drun"


------------------
---- MONITORS ----
------------------

hl.monitor({ output = "",         mode = "preferred",        position = "auto", scale = 1 })
hl.monitor({ output = "DP-2",     mode = "1920x1080@239.96", position = "auto", scale = 1 })
hl.monitor({ output = "DP-1",     mode = "1920x1080@239.96", position = "auto", scale = 1 })
hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@239.96", position = "auto", scale = 1 })
hl.monitor({ output = "eDP-1",    mode = "1920x1080@60",     position = "auto", scale = 1 })


-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
    hl.exec_cmd("hyprctl setcursor catppuccin-mocha-dark-cursors 24")
    hl.exec_cmd("waybar & hyprpaper & (command -v hypridle >/dev/null 2>&1 && hypridle)")
end)


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
hl.env("XCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "catppuccin-mocha-dark-cursors")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "catppuccin-mocha-dark-cursors")


-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Flat, gapless, square. Windows tile edge to edge; the only chrome is a thin
-- border that lights up mauve -> peach (the wallpaper's sunset) on focus.
hl.config({
    cursor = {
        inactive_timeout = 3,
    },

    general = {
        gaps_in     = 0,
        gaps_out    = 0,
        border_size = 2,

        col = {
            active_border         = sunset,
            inactive_border       = crust,
            nogroup_border        = crust,
            nogroup_border_active = sunset,
        },

        resize_on_border        = true,
        extend_border_grab_area = 12,
        allow_tearing           = false,

        layout = "dwindle",
    },

    decoration = {
        rounding = 0,

        active_opacity   = 1.0,
        inactive_opacity = 1.0,
        dim_inactive     = true,
        dim_strength     = 0.08,
        dim_special      = 0.4,

        -- Shadows only make sense on floating windows (see the rule below)
        shadow = {
            enabled        = true,
            range          = 18,
            render_power   = 4,
            offset         = { 0, 4 },
            color          = "rgba(11111bcc)",
            color_inactive = "rgba(11111b66)",
        },

        -- Translucent terminals show a frosted wallpaper behind them
        blur = {
            enabled    = true,
            size       = 4,
            passes     = 2,
            noise      = 0.015,
            contrast   = 1.0,
            brightness = 1.0,
            vibrancy   = 0.25,
            popups     = true,
        },
    },

    group = {
        col = {
            border_active   = sunset,
            border_inactive = crust,
        },
        groupbar = {
            font_family         = "FiraCode Nerd Font",
            font_size           = 11,
            height              = 18,
            indicator_height    = 0,
            rounding            = 0,
            gradients           = true,
            gradient_rounding   = 0,
            text_color          = crust,
            text_color_inactive = overlay1,
            col = {
                active   = mauve,
                inactive = mantle,
            },
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true,
    },

    master = {
        new_status = "master",
    },

    misc = {
        force_default_wallpaper  = 0,
        disable_hyprland_logo    = true,
        disable_splash_rendering = true,
        background_color         = crust,
        enable_anr_dialog        = false,
    },
})

-- Short, decisive motion. No bouncy pop-ins.
hl.curve("snap",   { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.0 } } })
hl.curve("out",    { type = "bezier", points = { { 0.16, 1 },   { 0.3, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 },      { 1, 1 } } })

hl.animation({ leaf = "global",           enabled = true, speed = 4,   bezier = "out" })
hl.animation({ leaf = "windowsIn",        enabled = true, speed = 3,   bezier = "snap",   style = "popin 95%" })
hl.animation({ leaf = "windowsOut",       enabled = true, speed = 2,   bezier = "out",    style = "popin 95%" })
hl.animation({ leaf = "windowsMove",      enabled = true, speed = 3,   bezier = "snap" })
hl.animation({ leaf = "border",           enabled = true, speed = 3,   bezier = "out" })
hl.animation({ leaf = "borderangle",      enabled = true, speed = 60,  bezier = "linear", style = "loop" })
hl.animation({ leaf = "fade",             enabled = true, speed = 2.5, bezier = "out" })
hl.animation({ leaf = "fadeDim",          enabled = true, speed = 4,   bezier = "out" })
hl.animation({ leaf = "layersIn",         enabled = true, speed = 3,   bezier = "snap",   style = "slide" })
hl.animation({ leaf = "layersOut",        enabled = true, speed = 2,   bezier = "out",    style = "fade" })
hl.animation({ leaf = "workspaces",       enabled = true, speed = 3,   bezier = "snap",   style = "slidefade 12%" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 3,   bezier = "snap",   style = "slidefadevert 12%" })


---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout  = "us,es",
        kb_variant = "",
        kb_model   = "",
        kb_options = "grp:alt_space_toggle",
        kb_rules   = "",

        follow_mouse = 1,
        sensitivity  = 0, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll       = true,
            tap_to_click         = true,
            disable_while_typing = true,
            scroll_factor        = 1.0,
        },
    },
})

hl.device({ name = "asuf1300:00-2808:0205-touchpad", sensitivity = 0.3 })
hl.device({ name = "epic-mouse-v1", sensitivity = -0.5 })


---------------------
---- KEYBINDINGS ----
---------------------

local mod = "SUPER"

hl.bind(mod .. " + right", hl.dsp.window.resize({ x = 25,  y = 0,   relative = true }))
hl.bind(mod .. " + left",  hl.dsp.window.resize({ x = -25, y = 0,   relative = true }))
hl.bind(mod .. " + up",    hl.dsp.window.resize({ x = 0,   y = -25, relative = true }))
hl.bind(mod .. " + down",  hl.dsp.window.resize({ x = 0,   y = 25,  relative = true }))

hl.bind(mod .. " + return",    hl.dsp.exec_cmd(terminal))
hl.bind(mod .. " + X",         hl.dsp.window.close())
hl.bind(mod .. " + M",         hl.dsp.exit())
hl.bind(mod .. " + V",         hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + space",     hl.dsp.exec_cmd(menu))
hl.bind(mod .. " + P",         hl.dsp.window.pseudo())
hl.bind(mod .. " + S",         hl.dsp.layout("togglesplit"))
hl.bind(mod .. " + F",         hl.dsp.window.fullscreen())
hl.bind(mod .. " + SHIFT + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mod .. " + W",         hl.dsp.exec_cmd("pkill waybar && waybar &"))

-- Move focus
hl.bind(mod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mod .. " + J", hl.dsp.focus({ direction = "down" }))

-- Workspaces 1-10 (key 0 is 10); with SHIFT the active window goes there
for i = 1, 10 do
    local key = i % 10
    hl.bind(mod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Scroll through existing workspaces
hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows by dragging with LMB/RMB
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Volume and brightness keys
local held = { locked = true, repeating = true }
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), held)
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      held)
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     held)
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   held)
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  held)
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  held)

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })


----------------------
---- WINDOW RULES ----
----------------------

hl.window_rule({ name = "tile-xwayland", match = { xwayland = true }, tile = true })

-- Tiled windows sit flush against each other: no shadow bleeding over neighbours
hl.window_rule({ name = "no-shadow-when-tiled", match = { float = false }, no_shadow = true })

-- Ignore maximize requests from apps
hl.window_rule({ name = "suppress-maximize", match = { class = ".*" }, suppress_event = "maximize" })

-- Fix some dragging issues with XWayland
hl.window_rule({
    name     = "fix-xwayland-drags",
    match    = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
    no_focus = true,
})

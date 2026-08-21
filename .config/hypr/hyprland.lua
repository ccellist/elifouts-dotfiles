-- Hyprland Configuration (0.56+ native Lua)
-- Standard Super+Enter for terminal, Ctrl-C preserved in terminals

local mainMod = "SUPER"

-- Global options
hl.config = {
    general = {
        gaps_in = 5,
        gaps_out = 10,
        border_size = 2,
        layout = "dwindle",
    },
    decoration = {
        rounding     = 6,
        rounding_power = 4,
        active_opacity   = 1.0,
        inactive_opacity = 0.85,
        active_color = { a = 0xFF, r = 0x3f, g = 0x7f, b = 0xbf },
        shadow = {
            enabled      = true,
            range        = 12,
            render_power = 3,
            color        = 0xee1a1a1a,
        },
        blur = {
            enabled   = true,
            size      = 8,
            passes    = 2,
            vibrancy  = 0.1696,
        },
    },
    input = {
        kb_layout = "us",
    },

    gestures = {
        workspace_swipe_forever = true,
    },
}

-- Touchpad gestures (native Lua: Hyprland 0.55+)
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

-- Keybinds (using standard Hyprland dispatchers)
-- Based on official documentation for native Lua mode in Hyprland 0.56+
-- hl.bind(keys, dispatcher_function_reference) - do NOT call the function with ()
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd("kitty"))
hl.bind(mainMod .. " + Q",      hl.dsp.window.close())                 -- close active window
hl.bind(mainMod .. " + F",	hl.dsp.exec_cmd("firefox"))		-- open firefox
hl.bind(mainMod .. " + C",      hl.dsp.window.float())                 -- toggle floating for focused window
hl.bind(mainMod .. " + M",      hl.dsp.exec_cmd("hyprctl reload"))     -- hot reload hyprland
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd("hyprshutdown"))     -- exit hyprland
hl.bind(mainMod .. " + L",      hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + D",      hl.dsp.exec_cmd("rofi -show drun"))

-- Terminal copy/paste is handled by terminal itself (Ctrl-C works by default)

-- Workspace navigation
hl.bind(mainMod .. " + 1", function() hl.dispatch(hl.dsp.focus({ workspace = 1 })) end)
hl.bind(mainMod .. " + 2", function() hl.dispatch(hl.dsp.focus({ workspace = 2 })) end) 
hl.bind(mainMod .. " + 3", function() hl.dispatch(hl.dsp.focus({ workspace = 3 })) end)
hl.bind(mainMod .. " + 4", function() hl.dispatch(hl.dsp.focus({ workspace = 4 })) end)
hl.bind(mainMod .. " + 5", function() hl.dispatch(hl.dsp.focus({ workspace = 5 })) end)

-- Monitor / Scaling
hl.monitor({ output = "eDP-1", mode = "highres", position = "auto", scale = 1.25 })

-- Window Rules
hl.window_rule({ match = { class = "^org.gnome.ControlCenter$" }, float = true })

-- Layer Rules (swaync notification windows)
hl.layer_rule({ match = { namespace = "^swaync-control-center$" }, blur = true })
hl.layer_rule({ match = { namespace = "^swaync-control-center$" }, ignore_alpha = 0.5 })
hl.layer_rule({ match = { namespace = "^swaync-notification-window$" }, blur = true })
hl.layer_rule({ match = { namespace = "^swaync-notification-window$" }, ignore_alpha = 0.5 })

-- Autostart (replaces exec-once from hyprland.conf)
-- See https://wiki.hypr.land/Configuring/Basics/Autostart/
hl.on("hyprland.start", function()
    hl.exec_cmd("kitty")
    hl.exec_cmd("waybar")
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("awww img /usr/share/backgrounds/manjaro/abstract-d.png --transition-type any --transition-duration .5")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("swaync-client -df")
    hl.exec_cmd('wl-paste -p -t text --watch clipman store -P --histpath=~/.local/share/clipman.json')
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
end)

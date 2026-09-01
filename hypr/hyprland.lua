------------------
--- ANIMATIONS ---
------------------
--[[
local bezierAll = "default"
local speedAll  = 3

hl.curve( "default", { type = "bezier", points = {{ 0.23, 1 }, { 0.32, 1 }}, } )

hl.animation({ bezier = bezierAll, enabled = true,  leaf = "global",  speed = speedAll, })
]]--
-----------------
--- AUTOSTART ---
-----------------

hl.on("hyprland.start", function () 
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("/usr/lib/hyprpolkitagent/hyprpolkitagent")
    hl.exec_cmd("quickshell")
end)

----------------
--- KEYBINDS ---
----------------

local mod = "SUPER"

hl.bind(mod .. " + B",      hl.dsp.exec_cmd("firefox"))
hl.bind(mod .. " + D",      hl.dsp.exec_cmd("discord"))
hl.bind(mod .. " + F",      hl.dsp.exec_cmd("nemo"))
hl.bind(mod .. " + Q",      hl.dsp.window.close())
hl.bind(mod .. " + RETURN", hl.dsp.exec_cmd("alacritty"))
hl.bind(mod .. " + SPACE",  hl.dsp.exec_cmd("fuzzel"))
hl.bind(mod .. " + V",      hl.dsp.window.float({ action = "toggle" }))

hl.bind(mod .. " + SHIFT + F", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(mod .. " + SHIFT + P", hl.dsp.exec_cmd("hyprpicker --autocopy"))
hl.bind(mod .. " + SHIFT + Q", hl.dsp.exec_cmd("uwsm stop"))

hl.bind("PRINT",                        hl.dsp.exec_cmd("hyprshot --mode region --output-folder ~/Images/Captures"))
hl.bind("SHIFT + XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"))
hl.bind("SHIFT + XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SOURCE@ 5%-"))
hl.bind("SHIFT + XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SOURCE@ 5%+"))
hl.bind("XF86AudioMute",                hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))
hl.bind("XF86AudioLowerVolume",         hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"))
hl.bind("XF86AudioRaiseVolume",         hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"))

hl.bind(mod .. " + mouse:272", hl.dsp.window.drag())
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize())

----------------
--- MONITORS ---
----------------

hl.monitor({
    output   = "DP-1",
    mode     = "2560x1440@180",
    position = "0x0",
})

hl.monitor({
    output   = "HDMI-A-1",
    mode     = "1920x1080@75",
    position = "2560x180",
})

---------------
--- OPTIONS ---
---------------

hl.config({
    animations = {
	enabled = false,
    },
    decoration = {
	blur = {
	    passes  = 3,
	    size    = 3,
	},
	shadow = {
	    enabled = false,
	},
    },
    general = {
	gaps_in     = 4,
	gaps_out    = 8,
    },
    input = {
	kb_layout    = "fr",
	repeat_delay = 200,
	repeat_rate  = 30,
    },
    misc = {
	disable_hyprland_logo    = true,
	disable_splash_rendering = true,
    },
})

-------------
--- RULES ---
-------------

hl.layer_rule({ match = { namespace = "launcher" }, blur = true })

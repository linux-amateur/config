------------------
--- ANIMATIONS ---
------------------

local bezierAll = "default"
local speedAll  = 3

hl.curve( "default", { type = "bezier", points = {{ 0.23, 1 }, { 0.32, 1 }}, } )

hl.animation({ bezier = bezierAll, enabled = true,  leaf = "global",  speed = speedAll, })

-----------------
--- AUTOSTART ---
-----------------

hl.on("hyprland.start", function () 
    hl.exec_cmd("/usr/lib/hyprpolkitagent/hyprpolkitagent")
    hl.exec_cmd("noctalia")
    hl.exec_cmd("udiskie")
end)

-----------------------------
--- ENVIRONMENT VARIABLES ---
-----------------------------

hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")

----------------
--- KEYBINDS ---
----------------

local mod = "SUPER"

hl.bind(mod .. " + A", hl.dsp.exec_cmd("foot"))
hl.bind(mod .. " + D", hl.dsp.exec_cmd("noctalia msg panel-open launcher"))
hl.bind(mod .. " + E", hl.dsp.exec_cmd("thunar"))
hl.bind(mod .. " + Q", hl.dsp.window.close())
hl.bind(mod .. " + V", hl.dsp.window.float({ action = "toggle" }))

hl.bind(mod .. " + SHIFT + ESCAPE", hl.dsp.exec_cmd("noctalia msg panel-open session"))
hl.bind(mod .. " + SHIFT + F",      hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(mod .. " + SHIFT + P",      hl.dsp.exec_cmd("hyprpicker --autocopy"))
hl.bind(mod .. " + SHIFT + Q",      hl.dsp.exec_cmd("uwsm stop"))

hl.bind("PRINT",                hl.dsp.exec_cmd("noctalia msg screenshot-region"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("noctalia msg volume-down 5"))
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("noctalia msg volume-up 5"))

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
    decoration = {
	blur = {
	    passes = 3,
	    size   = 5,
	},
	rounding = 15,
    },
    ecosystem = {
	no_donation_nag = true,
	no_update_news  = true,
    },
    general = {
	border_size = 0,
	gaps_in     = 5,
	gaps_out    = 10,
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

-----------------------
--- WORKSPACE RULES ---
-----------------------

hl.workspace_rule({
    monitor    = "DP-1",
    persistent = true,
    workspace  = "r[2-5]",
})

hl.workspace_rule({
    monitor    = "HDMI-A-1",
    persistent = true,
    workspace  = "1",
})

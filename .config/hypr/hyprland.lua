------------------
---- MONITORS ----
------------------
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = 1,
})

---------------------
---- MY PROGRAMS ----
---------------------
local terminal    = "foot"
local menu        = "fuzzel"

-------------------
---- AUTOSTART ----
-------------------
hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("swaybg -i ~/.config/hypr/wallpaper.jpg -m fill")
    hl.exec_cmd("mako")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("xembedsniproxy")
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-----------------------
---- LOOK AND FEEL ----
-----------------------
hl.config({
    general = {
        gaps_in     = 0,
        gaps_out    = 0,
        border_size = 2,
        col = {
            active_border   = "rgb(005577)",
            inactive_border = "rgb(444444)",
        },
        layout = "master",
    },
    master = {
        mfact      = 0.55,
        new_status = "master",
    },
    decoration = {
        rounding = 0,
        shadow   = { enabled = false },
        blur     = { enabled = false },
    },
    animations = {
        enabled = false,
    },
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo   = true,
	disable_splash_rendering = true
    },
    input = {
        kb_layout    = "us",
        follow_mouse = 1,
        touchpad = {
            natural_scroll = false,
            tap_to_click   = true,
        },
    },
})

hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})

---------------------
---- KEYBINDINGS ----
---------------------
local mainMod = "SUPER"

-- Launchers & Window Actions (dwm style)
hl.bind(mainMod .. " + Return",         hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + SHIFT + Return", hl.dsp.layout("swapwithmaster"))
hl.bind(mainMod .. " + D",              hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + Q",              hl.dsp.window.kill())
hl.bind(mainMod .. " + SHIFT + Q",      hl.dsp.exit())
hl.bind(mainMod .. " + E", 		hl.dsp.exec_cmd("thunar"))

-- Master/Stack Navigation & Resizing
hl.bind(mainMod .. " + J",              hl.dsp.layout("cyclenext"))
hl.bind(mainMod .. " + K",              hl.dsp.layout("cycleprev"))
hl.bind(mainMod .. " + H", 		hl.dsp.layout("mfact -0.05"))
hl.bind(mainMod .. " + L", 		hl.dsp.layout("mfact +0.05"))
hl.bind(mainMod .. " + Space",          hl.dsp.window.float("toggle"))
hl.bind(mainMod .. " + F",              hl.dsp.window.fullscreen(0))

-- Multi-Monitor Focus & Window Movement (dwm style)
hl.bind(mainMod .. " + comma",          hl.dsp.focus({ monitor = "l" }))
hl.bind(mainMod .. " + period",         hl.dsp.focus({ monitor = "r" }))
hl.bind(mainMod .. " + SHIFT + comma",  hl.dsp.window.move({ monitor = "l" }))
hl.bind(mainMod .. " + SHIFT + period", hl.dsp.window.move({ monitor = "r" }))


-- Screenshot (Area to clipboard + ~/pic-*.png)
hl.bind("Print", hl.dsp.exec_cmd('grim -g "$(slurp)" - | tee ~/pic-$(date +%s).png | wl-copy'))

-- Workspaces 1-9 (Tags)
for i = 1, 9 do
    hl.bind(mainMod .. " + " .. i,           hl.dsp.focus({ workspace = tostring(i) }))
    hl.bind(mainMod .. " + SHIFT + " .. i,   hl.dsp.window.move({ workspace = tostring(i) }))
end

-- Mouse Move/Resize & Scroll Workspaces
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + mouse:272",  hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273",  hl.dsp.window.resize(), { mouse = true })

-- Laptop Volume & Brightness Keys
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Load machine-specific overrides if local.lua exists in ~/.config/hypr/
package.path = os.getenv("HOME") .. "/.config/hypr/?.lua;" .. package.path
pcall(require, "local")

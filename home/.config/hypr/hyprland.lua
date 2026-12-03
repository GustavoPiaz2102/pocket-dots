
------------------
---- MONITORS ----
------------------

hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })

---------------------
---- MY PROGRAMS ----
---------------------

local terminal    = "kitty"
local fileManager = "thunar"


-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
    hl.exec_cmd(os.getenv("HOME") .. "/.config/hypr/awww-start.sh")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")   -- clipboard (text)
    hl.exec_cmd("wl-paste --type image --watch cliphist store")  -- clipboard (images)
    -- Shake to find (like macOS): shaking the mouse enlarges the cursor. The
    -- script loads the dynamic-cursors plugin pinned to this Hyprland
    -- version and leaves it with ONLY the shake (mode none); if Hyprland has
    -- been updated and the .so does not match, it rebuilds itself and says so.
    hl.exec_cmd(os.getenv("HOME") .. "/.config/hypr/scripts/dynamic-cursors.sh")
end)


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_THEME",   "Bibata-Modern-Ice")
hl.env("XCURSOR_SIZE",    "19")
hl.env("HYPRCURSOR_THEME","Bibata-Modern-Ice")
hl.env("HYPRCURSOR_SIZE", "19")


-----------------------------
---- PYWAL COLOURS ----
-----------------------------

local wal = {
    active_border   = { "rgb(394aad)", "rgb(a15bc8)" },
    active_angle    = 45,
    inactive_border = "rgb(648a91)",
    shadow_color    = "rgba(000000ee)",
    background      = "rgb(000000)",
}
do
    local ok, loaded = pcall(dofile, os.getenv("HOME") .. "/.cache/wal/colors-hyprland.lua")
    if ok and type(loaded) == "table" then
        for k, v in pairs(loaded) do wal[k] = v end
    end
end


-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
    general = {
        gaps_in  = 1,
        gaps_out = 1,

        border_size = 0,
	resize_on_border=true,
        col = {
            active_border   = { colors = wal.active_border, angle = wal.active_angle },
            inactive_border = wal.inactive_border,
        },
        resize_on_border = true,
        allow_tearing    = true,
        layout           = "dwindle",
    },

    decoration = {
        rounding       = 0,
        rounding_power = 2,

        active_opacity   = 1.0,
        inactive_opacity = 0.90,
        dim_inactive     = true,
        dim_strength     = 0.35,
        dim_special      = 0.5,

        shadow = {
            enabled      = true,
            range        = 28,
            render_power = 4,
            color        = wal.shadow_color,
        },

        blur = {
            enabled           = true,
            size              = 6,
            passes            = 2,
            noise             = 0.01,
            vibrancy          = 0.1696,
            vibrancy_darkness = 0.2,
            popups            = true,
        },
        motion_blur = {
            enabled = true,
            samples = 7,
        },
    },

    animations = { enabled = true },
})


hl.curve("respuesta", { type = "bezier", points = { {0.2,  0},    {0,    1} } })
hl.curve("sale",      { type = "bezier", points = { {0.3,  0},    {1,    1} } })
hl.curve("forma",     { type = "bezier", points = { {0.23, 1},    {0.32, 1} } })
hl.curve("entra",     { type = "bezier", points = { {0.16, 1.3},  {0.3,  1} } })

hl.curve("apple",     { type = "bezier", points = { {0.32, 0.72}, {0,    1} } })

hl.curve("mover", { type = "spring", stiffness = 130, dampening = 23, mass = 1 })

hl.animation({ leaf = "global", enabled = true, speed = 3.2, bezier = "forma" })

hl.animation({ leaf = "windows",   enabled = true, speed = 4.4, bezier = "entra", style = "popin 78%" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.4, bezier = "entra", style = "popin 78%" })

hl.animation({ leaf = "windowsOut", enabled = true, speed = 2.2, bezier = "sale", style = "popin 90%" })

hl.animation({ leaf = "windowsMove", enabled = true, speed = 4.4, spring = "mover" })

hl.animation({ leaf = "fade",       enabled = true, speed = 2.1, bezier = "forma" })
hl.animation({ leaf = "fadeIn",     enabled = true, speed = 2.1, bezier = "forma" })
hl.animation({ leaf = "fadeOut",    enabled = true, speed = 1.1, bezier = "sale" })
hl.animation({ leaf = "fadeSwitch", enabled = true, speed = 2.1, bezier = "forma" })
hl.animation({ leaf = "fadeShadow", enabled = true, speed = 2.1, bezier = "forma" })

hl.animation({ leaf = "fadeDim", enabled = true, speed = 1.3, bezier = "respuesta" })

hl.animation({ leaf = "layers",        enabled = true, speed = 3.2, bezier = "forma", style = "fade" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 3.2, bezier = "forma", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 1.7, bezier = "sale", style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 3.2, bezier = "forma" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.7, bezier = "sale" })

hl.animation({ leaf = "workspaces",          enabled = true, speed = 5.0, bezier = "apple", style = "slide" })
hl.animation({ leaf = "workspacesIn",        enabled = true, speed = 5.0, bezier = "apple", style = "slide" })
hl.animation({ leaf = "workspacesOut",       enabled = true, speed = 5.0, bezier = "apple", style = "slide" })
hl.animation({ leaf = "specialWorkspace",    enabled = true, speed = 5.0, bezier = "apple", style = "slidevert" })
hl.animation({ leaf = "specialWorkspaceIn",  enabled = true, speed = 5.0, bezier = "apple", style = "slidevert" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 5.0, bezier = "apple", style = "slidevert" })

hl.animation({ leaf = "border", enabled = true, speed = 1.3, bezier = "respuesta" })

hl.animation({ leaf = "borderangle", enabled = false, speed = 1, bezier = "default" })
hl.animation({ leaf = "shadowangle", enabled = false, speed = 1, bezier = "default" })
hl.animation({ leaf = "glowangle",   enabled = false, speed = 1, bezier = "default" })

hl.animation({ leaf = "zoomFactor", enabled = true, speed = 1.3, bezier = "respuesta" })


--------------------------
---- WORKSPACES ----
--------------------------



---- LAYOUTS ----

hl.config({
    dwindle = { preserve_split = true },
    master  = { new_status = "master" },
})

hl.config({
    cursor = { enable_hyprcursor = false },
})

pcall(function()
    hl.config({
        plugin = {
            dynamic_cursors = {
                mode = "none",
                shake = { threshold = 3.0, base = 2.0, speed = 2.0, influence = 2.0, limit = 4.0, timeout = 0 },
                hyprcursor = { nearest = 0, resolution = 128 },
            },
        },
    })
end)


----------------
----  MISC  ----
----------------

hl.config({
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo   = true,
        background_color        = wal.background,

        animate_manual_resizes       = false,
        animate_mouse_windowdragging = false,

        mouse_move_enables_dpms = true,
        key_press_enables_dpms  = true,
    },
})


---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout    = "es",
        kb_variant   = "",
        kb_model     = "",
        kb_options   = "",
        kb_rules     = "",
        follow_mouse = 1,
        sensitivity  = 0,
        touchpad     = { natural_scroll = true },
    },
})

pcall(dofile, os.getenv("HOME") .. "/.config/hypr/keyboard.lua")

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

local ultimo_calendario = 0
hl.gesture({
    fingers   = 3,
    direction = "down",
    action    = function()
        local ahora = os.time()
        if ahora == ultimo_calendario then return end
        ultimo_calendario = ahora
        hl.dispatch(hl.dsp.global("quickshell:calendar"))
    end,
})


---------------------
---- KEYBINDINGS ----
---------------------

hl.config({
    binds = { workspace_back_and_forth = true },
})

local mainMod     = "SUPER"
local terminal    = "kitty"
local fileManager = "thunar"          -- o antigo usava "dolphin"; troca aqui se preferir
local menu        = "hyprlauncher"
local nav         = "google-chrome-stable"
local wallpaperBnd = "/tmp/qs-wallpaper-toggle"

-- Apps
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind("CTRL + ALT + T", hl.dsp.exec_cmd(terminal))
hl.bind("CTRL + ALT + E", hl.dsp.exec_cmd(nav))
hl.bind(mainMod .. " + W", hl.dsp.global("quickshell:wallpaper"))  -- wallpaper picker
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind("Print", hl.dsp.exec_cmd("grimblast copy area"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("grimblast copy area"))

-- Window management
hl.bind("ALT + F4", hl.dsp.window.close())
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd(
    "command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"
))
hl.bind("SUPER + P", hl.dsp.window.move({ monitor = "Virtual-1" }))

-- Focus
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Workspaces
hl.bind("ALT + Tab",         hl.dsp.focus({ workspace = "e+1" }))
hl.bind("ALT + SHIFT + Tab", hl.dsp.focus({ workspace = "e-1" }))
for i = 1, 5 do
    hl.bind(mainMod .. " + " .. i,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end

hl.bind("ALT + W", hl.dsp.exec_cmd("wtype ?"))


hl.bind("SUPER + Super_L", hl.dsp.exec_cmd("qs ipc call notch launcher"), { release = true })
hl.bind("SUPER + SHIFT + O", hl.dsp.global("quickshell:poke"))


-- Mantidos do novo (o antigo não tinha): mouse, volume, brilho, mídia, power
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1.4 @DEFAULT_AUDIO_SINK@ 2%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%-"),        { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),       { locked = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),     { locked = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("qs ipc call notch bright up"),                      { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("qs ipc call notch bright down"),                    { locked = true, repeating = true })
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })
--------------------------------
---- WINDOWS AND LAYERS ----
--------------------------------

-- --- Quickshell's Settings app (SettingsWindow.qml) ---
-- It is the shell's only real window (xdg-toplevel): class org.quickshell,
-- title "Ajustes"; the rest of the shell is layers (layer-shell), which do not
-- go through here. Without these rules it opened TILED and took up half the
-- screen (952x1038). The size is also in the QML (implicitWidth/Height) so
-- there is no big flash before Hyprland resizes it. Do not go below 780 wide:
-- the window has its own minimum there.
hl.window_rule({
    name  = "ajustes-quickshell",
    match = {
        class = "^(org\\.quickshell)$",
        title = "^(Ajustes)$",
    },
    float  = true,
    size   = { 900, 620 },
    center = true,
})

hl.window_rule({
    name  = "pokedex-popup",
    match = { class = "^(pokemon-popup)$" },
    float  = true,
    size   = { 900, 840 },
    center = true,
})

hl.window_rule({
    name   = "imv-flotante",
    match  = { class = "^(imv)$" },
    float  = true,
    size   = "monitor_w*0.7 monitor_h*0.7",
    center = true,
})

hl.window_rule({
    name      = "sombra-solo-en-foco",
    match     = { focus = 0 },
    no_shadow = true,
})

hl.layer_rule({
    name    = "sin-anim-barra",
    match   = { namespace = "^(quickshell:bar)$" },
    no_anim = true,
})

-- The workspace sidebar handles its slide and perspective in QML.
hl.layer_rule({
    name    = "sin-anim-stage",
    match   = { namespace = "^(quickshell:stage)$" },
    no_anim = true,
})

hl.layer_rule({
    name      = "media-sube",
    match     = { namespace = "^(quickshell:media)$" },
    animation = "slide bottom",
})

hl.layer_rule({
    name    = "sin-anim-wallpaper",
    match   = { namespace = "^(quickshell:wallpaper)$" },
    no_anim = true,
})

hl.layer_rule({
    name    = "sin-anim-wallfx",
    match   = { namespace = "^(quickshell:wallfx)$" },
    no_anim = true,
})

pcall(dofile, os.getenv("HOME") .. "/.config/hypr/efectos.lua")

-- Pokémon (pocket-dots)
hl.bind(mainMod .. " + O",         hl.dsp.exec_cmd("kitty --class pokemon-popup -e ~/.config/hypr/scripts/pokemon-popup.sh")) -- Pokédex flutuante
hl.bind(mainMod .. " + SHIFT + O", hl.dsp.global("quickshell:poke"))   -- time de pokémon no notch

-- Control centre (era o Super+C do tide)
hl.bind(mainMod .. " + D",         hl.dsp.global("quickshell:notch"))

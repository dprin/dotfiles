---@module 'hl'

-- MONITOR CONFIG

hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = 1,
})

hl.config({
    input = {
        kb_layout = "us,gr",
        kb_options = "caps:escape,grp:alt_shift_toggle",
        numlock_by_default = true,
        repeat_delay = 250,
        repeat_rate = 35,
        touchpad = {
            natural_scroll = true,
            disable_while_typing = true,
            clickfinger_behavior = true,
            scroll_factor = 0.5,
        },
        special_fallthrough = true,
        follow_mouse = 1,
    },
})

hl.config({
    binds = {
        -- focus_window_on_workspace_c# For Auto-run stuff see execs.confhange = true
        scroll_event_delay = 0,
    },
})

hl.config({
    general = {
        -- Gaps and border
        gaps_in = 3,
        gaps_out = 3,
        gaps_workspaces = 50,
        border_size = 1,
        resize_on_border = true,
        no_focus_fallback = true,
        layout = "dwindle",
        --focus_to_other_workspaces = true # ahhhh i still haven't properly implemented this
        allow_tearing = true,
        -- This just allows the `immediate` window rule to work
        col = {
            active_border = { colors = { "rgb(ba1660)", "rgb(bb3e30)" }, angle = 45 },
            inactive_border = "rgba(595959aa)",
        },
    },
})

hl.config({
    dwindle = {
        preserve_split = true,
        -- no_gaps_when_only = 1
        smart_split = false,
        smart_resizing = false,
    },
})

hl.config({
    decoration = {
        rounding = 5,
        blur = {
            enabled = true,
            xray = true,
            special = false,
            new_optimizations = true,
            size = 14,
            passes = 4,
            brightness = 1,
            noise = 0.01,
            contrast = 1,
            popups = true,
            popups_ignorealpha = 0.6,
        },
        -- Shadow
        -- drop_shadow = true
        -- shadow_ignore_window = true
        -- shadow_range = 20
        -- shadow_offset = 0 2
        -- shadow_render_power = 4
        -- col.shadow = rgba(0000002A)
        -- Shader
        -- screen_shader = ~/.config/hypr/shaders/nothing.frag
        -- screen_shader = ~/.config/hypr/shaders/vibrance.frag
        -- Dim
        dim_inactive = false,
        dim_strength = 0.1,
        dim_special = 0,
    },
})

hl.config({
    animations = {
        enabled = true,
        -- Animation curves
        -- use with .2s duration
        -- Animation configs
        -- animation = layers, 1, 2, md3_decel, slide
        -- animation = workspaces, 1, 2.5, softAcDecel, slide
        -- animation = workspaces, 1, 7, menu_decel, slidefade 15%
        -- animation = specialWorkspace, 1, 3, md3_decel, slidefadevert 15%
    },
})
hl.curve("linear", {
    type = "bezier",
    points = { { 0, 0 }, { 1, 1 } },
})
hl.curve("md3_standard", {
    type = "bezier",
    points = { { 0.2, 0 }, { 0, 1 } },
})
hl.curve("md3_decel", {
    type = "bezier",
    points = { { 0.05, 0.7 }, { 0.1, 1 } },
})
hl.curve("md3_accel", {
    type = "bezier",
    points = { { 0.3, 0 }, { 0.8, 0.15 } },
})
hl.curve("overshot", {
    type = "bezier",
    points = { { 0.05, 0.9 }, { 0.1, 1.1 } },
})
hl.curve("crazyshot", {
    type = "bezier",
    points = { { 0.1, 1.5 }, { 0.76, 0.92 } },
})
hl.curve("hyprnostretch", {
    type = "bezier",
    points = { { 0.05, 0.9 }, { 0.1, 1.0 } },
})
hl.curve("menu_decel", {
    type = "bezier",
    points = { { 0.1, 1 }, { 0, 1 } },
})
hl.curve("menu_accel", {
    type = "bezier",
    points = { { 0.38, 0.04 }, { 1, 0.07 } },
})
hl.curve("easeInOutCirc", {
    type = "bezier",
    points = { { 0.85, 0 }, { 0.15, 1 } },
})
hl.curve("easeOutCirc", {
    type = "bezier",
    points = { { 0, 0.55 }, { 0.45, 1 } },
})
hl.curve("easeOutExpo", {
    type = "bezier",
    points = { { 0.16, 1 }, { 0.3, 1 } },
})
hl.curve("softAcDecel", {
    type = "bezier",
    points = { { 0.26, 0.26 }, { 0.15, 1 } },
})
hl.curve("md2", {
    type = "bezier",
    points = { { 0.4, 0 }, { 0.2, 1 } },
})
hl.animation({ leaf = "windows", enabled = true, speed = 3, bezier = "md3_decel", style = "popin 60%" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 3, bezier = "md3_decel", style = "popin 60%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3, bezier = "md3_accel", style = "popin 60%" })
hl.animation({ leaf = "border", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "fade", enabled = true, speed = 3, bezier = "md3_decel" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 3, bezier = "menu_decel", style = "slide" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.6, bezier = "menu_accel" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 2, bezier = "menu_decel" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 4.5, bezier = "menu_accel" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 7, bezier = "menu_decel", style = "slide" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 3, bezier = "md3_decel", style = "slidevert" })

hl.config({
    misc = {
        -- vfr = true
        vrr = true,
        animate_manual_resizes = false,
        animate_mouse_windowdragging = false,
        enable_swallow = false,
        swallow_regex = "(foot|kitty|alacritty|Alacritty)",
        focus_on_activate = true,
        disable_hyprland_logo = true,
        force_default_wallpaper = 0,
        allow_session_lock_restore = true,
        initial_workspace_tracking = false,
    },
})

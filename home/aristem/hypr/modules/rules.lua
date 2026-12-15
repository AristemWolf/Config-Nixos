-- Règles de fenêtres et de layers.
-- Doc : https://wiki.hypr.land/Configuring/Basics/Window-Rules/

hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Noctalia : barre avec flou
hl.layer_rule({
    name  = "no-blur-noctalia-bar",
    match = { namespace = "^noctalia-bar-.+$" },
    ignore_alpha = 0.05,
    blur = true,
})

-- hyprland-run : fenêtre flottante en bas à gauche
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

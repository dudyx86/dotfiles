-- -----------------------------------------------------
-- Keyboard Layout
-- https://wiki.hypr.land/Configuring/Variables/#input
-- -----------------------------------------------------

hl.config({
    input = {
        kb_layout = "us",
        kb_variant = "",
        kb_model = "",
        kb_options = "",
        numlock_by_default = true,
        follow_mouse = 1,
        mouse_refocus = false,
        sensitivity = 0, -- Pointer speed: -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = true,
            scroll_factor = 1.0,
            disable_while_typing = true,
        },
    },
})

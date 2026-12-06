
-- -----------------------------------------------------
-- General window layout and colors with no gap in the windows
-- name: "No Gap"
-- -----------------------------------------------------

hl.config({
    general = {
        gaps_in  = 4,
        gaps_out = 5,
        border_size = 1,
        col = {
            active_border   = { colors = {primary, on_primary}, angle = 90 },
            inactive_border = on_primary,
        },
        resize_on_border = true,
        layout = "dwindle",
    },
})

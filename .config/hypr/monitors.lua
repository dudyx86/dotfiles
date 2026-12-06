-- Monitor layout: laptop left, external right.
-- auto-right derives the offset from the laptop's logical width,
-- so the layout stays contiguous when the scale changes.

hl.monitor({
	output = "eDP-1",
	mode = "preferred",
	position = "0x0",
	scale = 1.5,
})

hl.monitor({
	output = "HDMI-A-1",
	mode = "preferred",
	position = "auto-right",
	scale = 1,
})

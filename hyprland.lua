local active_border_color = {
	colors = { "#8fb2c8", "#bee0d6", "#b79bb4" },
	angle = 35,
}
local inactive_border_color = "#375c59"
local shadow_color = "rgba(011b18cc)"
local inactive_shadow_color = "rgba(011b1880)"

hl.config({
	general = {
		gaps_in = 6,
		gaps_out = 12,
		border_size = 2,
		col = {
			active_border = active_border_color,
			inactive_border = inactive_border_color,
		},
	},

	render = {
		use_fp16 = true,
		keep_unmodified_copy = false,
		use_shader_blur_blend = false,
	},

	decoration = {
		rounding = 3,
		active_opacity = 1.0,
		inactive_opacity = 0.985,
		dim_inactive = true,
		dim_strength = 0.03,
		shadow = {
			enabled = true,
			range = 10,
			render_power = 3,
			color = shadow_color,
			color_inactive = inactive_shadow_color,
		},
		blur = {
			enabled = true,
			size = 1,
			passes = 3,
			ignore_opacity = true,
			new_optimizations = true,
			xray = false,
			noise = 0.77,
			contrast = 1.04,
			brightness = 0.99,
			vibrancy = 0.06,
			vibrancy_darkness = 0.12,
			special = false,
			popups = true,
			popups_ignorealpha = 0.10,
			input_methods = false,
		},
	},

	group = {
		col = {
			border_active = active_border_color,
			border_inactive = inactive_border_color,
		},
		groupbar = {
			font_size = 12,
			font_family = "monospace",
			font_weight_active = "bold",
			font_weight_inactive = "normal",
			indicator_height = 2,
			indicator_gap = 4,
			height = 24,
			gaps_in = 4,
			gaps_out = 0,
			text_color = "rgb(fee9e3)",
			text_color_inactive = "rgb(9aafa9)",
			col = {
				active = "rgba(0f4642ff)",
				inactive = "rgba(053632cc)",
			},
			gradients = true,
			gradient_rounding = 0,
			gradient_round_only_edges = false,
		},
	},
})

o.window(".*", { no_blur = false })
o.window({ tag = "terminal" }, { no_blur = false })

-- Fast neural link-up, controlled data drift, then a clean signal cut.
hl.curve("neuromancerLink", {
	type = "bezier",
	points = { { 0.16, 1 }, { 0.30, 1 } },
})
hl.curve("neuromancerDrift", {
	type = "bezier",
	points = { { 0.22, 0.61 }, { 0.36, 1 } },
})
hl.curve("neuromancerCut", {
	type = "bezier",
	points = { { 0.42, 0 }, { 0.72, 0.20 } },
})
hl.curve("neuromancerPulse", {
	type = "bezier",
	points = { { 0, 0 }, { 1, 1 } },
})

hl.animation({ leaf = "border", enabled = true, speed = 5.8, bezier = "neuromancerLink" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 22, bezier = "neuromancerPulse", style = "once" })
hl.animation({ leaf = "windows", enabled = true, speed = 4.4, bezier = "neuromancerDrift" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 5.2, bezier = "neuromancerLink", style = "popin 93%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3.0, bezier = "neuromancerCut", style = "popin 97%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 4.6, bezier = "neuromancerDrift" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 4.6, bezier = "neuromancerLink" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 3.2, bezier = "neuromancerCut" })
hl.animation({ leaf = "fade", enabled = true, speed = 4.2, bezier = "neuromancerDrift" })
hl.animation({ leaf = "layers", enabled = true, speed = 4.4, bezier = "neuromancerDrift", style = "slidefade" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 5.0, bezier = "neuromancerLink", style = "slidefade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 3.0, bezier = "neuromancerCut", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 4.8, bezier = "neuromancerLink" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 3.0, bezier = "neuromancerCut" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 4.3, bezier = "neuromancerDrift", style = "slidefade" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 4.8, bezier = "neuromancerLink", style = "slidevert" })

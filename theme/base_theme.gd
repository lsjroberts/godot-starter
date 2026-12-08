@tool
extends ProgrammaticTheme

const PALETTE: Palette = preload("res://theme/palette.tres")

#var default_font: FontFile = preload("res://assets/fonts/your_font.ttf")
var default_border_width: Dictionary = border_width(2)
var default_corner_radius: Dictionary = corner_radius(0)


func setup() -> void:
	set_save_path("res://theme/generated/base_theme.tres")


func define_theme() -> void:
	#define_default_font(default_font)
	define_default_font_size(16)
	
	define_containers()
	define_panels()
	define_labels()
	define_buttons()


func define_containers() -> void:
	define_style("MarginContainer", {
		margins = 8,
	})


func define_panels() -> void:
	var style := stylebox_flat({ bg_color = PALETTE.background })
	
	define_style("PanelContainer", { panel = style })
	define_variant_style("PanelContainerInvert", "PanelContainer", {
		panel = inherit(style, { 
			bg_color = PALETTE.foreground,
			border_width_ = default_border_width,
			border_color = PALETTE.accent,
		})
	})


func define_labels() -> void:
	define_style("Label", { font_color = PALETTE.foreground })
	define_variant_style("LabelInvert", "Label", { font_color = PALETTE.background })


func define_buttons() -> void:
	var normal_style := stylebox_flat({
		bg_color = PALETTE.neutral_light,
		border_color = PALETTE.neutral_lighter,
		border_ = default_border_width,
		corner_ = default_corner_radius,
		content_ = content_margins(4),
	})
	
	var hover_style := inherit(normal_style, {
		bg_color = PALETTE.neutral_medium,
		border_color = PALETTE.neutral_light,
	})
	
	define_style("Button", { normal = normal_style, hover = hover_style })
	define_variant_style("ButtonConfirm", "Button", {
		normal = inherit(normal_style, { bg_color = PALETTE.accent, border_color = PALETTE.neutral_lighter, font_color = PALETTE.neutral_lighter })
	})

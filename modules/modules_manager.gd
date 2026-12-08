class_name ModulesManager
extends RefCounted

static var EXAMPLE_ONE := preload("res://modules/example_one/example_one_module.gd").new()
static var EXAMPLE_TWO := preload("res://modules/example_two/example_two_module.gd").new(
	EXAMPLE_ONE
)


static func all() -> Array[RefCounted]:
	return [EXAMPLE_ONE, EXAMPLE_TWO]

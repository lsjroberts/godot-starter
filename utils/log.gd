class_name Log
extends RefCounted

static var _name: Variant = ProjectSettings.get_setting("application/config/name")


static func debug(...args: Array) -> void:
	var string: String = "[color=white]%s | %s%s[/color]" % [
		_name,
		" ".join(args),
		get_stack_string_short(),
	]
	print_rich(string)


static func quiet(message: String = "") -> void:
	var string: String = "[color=gray]%s | %s[/color]" % [_name, message]
	print_rich(string)


static func error(message: String = "") -> void:
	var string: String = "[color=red]%s | Error: %s%s[/color]" % [
		_name,
		message,
		get_stack_string(),
	]
	print_rich(string)


static func get_stack_string() -> String:
	var stack := get_stack().slice(2)
	var stack_string := ""
	for item in stack:
		stack_string = "%s\n\t%s()\t\t\t%s:%s" % [
			stack_string,
			item.function,
			item.source,
			item.line,
		]

	return stack_string


static func get_stack_string_short() -> String:
	var stack := get_stack()
	return "[color=gray]\n\t%s()\t\t\t%s:%s[/color]" % [
		stack[2].function,
		stack[2].source,
		stack[2].line,
	]

class_name DependencyProvider
extends Node

const INJECT_METHOD_NAME := "_inject"

static var _method_info_cache: Dictionary[StringName, Array]

@export var _dependency_registrar: DependencyRegistrar


static func _get_method_args(node: Node, method_name: StringName) -> Array:
	var key: StringName = "%s.%s" % [node.name, method_name]

	if _method_info_cache.has(key):
		return _method_info_cache.get(key)

	var method_list := node.get_method_list()
	for i: int in range(method_list.size() - 1, -1, -1):
		var method := method_list[i]
		if method.name != method_name:
			continue

		_method_info_cache[key] = method.args
		return method.args

	return []


func _enter_tree() -> void:
	get_tree().node_added.connect(_inject_dependencies)


func _exit_tree() -> void:
	get_tree().node_added.disconnect(_inject_dependencies)


func _inject_dependencies(node: Node) -> void:
	if not node.has_method(INJECT_METHOD_NAME):
		return

	var method_args := DependencyProvider._get_method_args(node, INJECT_METHOD_NAME)
	if method_args.is_empty():
		Log.error("The [%s] function on [%s] has no parameters." % [INJECT_METHOD_NAME, node.name])
		return

	var callable := Callable(node, INJECT_METHOD_NAME)
	var arguments := []

	for parameter: Dictionary in method_args:
		var dependency_name = parameter.get("class_name")
		if dependency_name == null:
			Log.error(
				"Parameter [%s] of [%s] is not a module." % [parameter.get("name"), node.name]
			)
			return

		var dependency_id: StringName = dependency_name
		var dependency := _dependency_registrar.get_dependency(dependency_id)
		if dependency == null:
			Log.error(
				"Could not find dependency [%s] in registrar for [%s]."
				% [dependency_name, node.name]
			)
			return
		arguments.append(dependency)

	callable.callv(arguments)

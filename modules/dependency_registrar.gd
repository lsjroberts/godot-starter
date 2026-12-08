class_name DependencyRegistrar
extends Node

const TEARDOWN_METHOD_NAME := "teardown"

var _dependencies: Dictionary[StringName, RefCounted] = { }


func _enter_tree() -> void:
	if Engine.is_editor_hint():
		return
	_setup_dependencies()


func _exit_tree() -> void:
	if Engine.is_editor_hint():
		return
	_teardown_dependencies()


func get_dependency(dependency_name: StringName) -> RefCounted:
	return _dependencies.get(dependency_name)


func _setup_dependencies() -> void:
	for module in ModulesManager.all():
		_register_dependency(module)


func _teardown_dependencies() -> void:
	for dependency: RefCounted in _dependencies.values():
		if not dependency.has_method(TEARDOWN_METHOD_NAME):
			continue
		dependency.call(TEARDOWN_METHOD_NAME)
	_dependencies.clear()


func _register_dependency(dependency: RefCounted) -> void:
	if dependency == null:
		Log.error("Could not register [null] dependency.")
		return

	var script: Script = dependency.get_script()
	var dependency_name := script.get_global_name()
	_dependencies.set(dependency_name, dependency)

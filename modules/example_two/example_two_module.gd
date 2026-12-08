class_name ExampleTwoModule
extends RefCounted

var _example_one: ExampleOneModule
var _example_one_value: String = ""


func _init(example_one: ExampleOneModule) -> void:
	_example_one = example_one
	_example_one.example_signal.connect(_on_example_signal)


func get_value() -> String:
	return "two %s" % _example_one.get_value()


func _on_example_signal() -> void:
	Log.debug("signal emitted")

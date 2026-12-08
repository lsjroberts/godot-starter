extends Node2D

var _example_one_module: ExampleOneModule


func _ready() -> void:
	_example_one_module.example_signal.emit()


func _inject(example_one_module: ExampleOneModule) -> void:
	_example_one_module = example_one_module

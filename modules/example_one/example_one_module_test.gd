class_name ExampleOneModuleTest
extends GdUnitTestSuite

var _runner: GdUnitSceneRunner
var _module: ExampleOneModule


func before_test() -> void:
	_runner = scene_runner("res://modules/example_one/example_one.tscn")
	_module = ExampleOneModule.new()

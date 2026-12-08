class_name ExampleTwoModuleTest
extends GdUnitTestSuite

var _runner: GdUnitSceneRunner
var _module: ExampleTwoModule
var _example_one_module: ExampleOneModule


func before_test() -> void:
	_runner = scene_runner("res://modules/example_two/example_two.tscn")

	_example_one_module = mock(ExampleOneModule)
	_module = ExampleTwoModule.new(_example_one_module)


func test_signal_sets_value() -> void:
	(do_return("mock").on(_example_one_module) as ExampleOneModule).get_value()
	assert_str(_module.get_value()).is_equal("two mock")

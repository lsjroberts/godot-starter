class_name MainTestSuite
extends GdUnitTestSuite

var _runner: GdUnitSceneRunner


func before_test() -> void:
	_runner = scene_runner("res://main.tscn")


func test_example_signal_emitted() -> void:
	assert_signal(ModulesManager.EXAMPLE_ONE).is_emitted(ModulesManager.EXAMPLE_ONE.example_signal)

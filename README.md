# Godot Starter

A starter for any Godot game or application.


## Modules

This project utilises a modular approach. Any new feature or concept should be created as a module that is responsible for its scene instantiation, data processing, input management etc.

A module should expose public methods for other modules to interact with it, and everything else should be private.

`res://modules/my_module/my_module.gd`

```
class_name MyModule
extends RefCounted

# module code
```

Then register the module in the `ModulesManager`:

`res://modules/modules_manager.gd`

```gd
static var MY_MODULE := preload("res://modules/my_module/my_module.gd").new()

static func all() -> Array[RefCounted]:
	return [
		# ... other modules ...
		MY_MODULE,
	]
```


## Dependencies

Modules can depend on other modules.

Module dependencies can be injected directly through the `_init()` function on the module itself, or automatically in any scene through the `_inject()` function.

`res://modules/my_module/my_module.gd`

```gd
var _other_module: OtherModule

func _init(other_module: OtherModule) -> void:
	_other_module = other_module
```

`res://modules/my_module/scenes/my_scene.gd`

```gd
var _other_module: OtherModule

func _inject(other_module: OtherModule) -> void:
	_other_module = other_module

func _ready() -> void:
	_other_module.hello_world()
```

This is handled automatically through the `DependencyRegistrar` and `DependencyProvider` nodes. These must be placed at the root of the scene tree.

If you hit a circular reference, you should extract out the shared behaviour or a shared dependency into a new module.


## Tests

Tests use [GdUnit4](https://godot-gdunit-labs.github.io/gdUnit4/latest/).

Unit tests are in test suites co-located with the file they are testing. Your unit tests should mock any external module calls.

End-to-end tests are placed in the `res://tests` folder. Avoid mocking behaviour in your e2e tests, but use fixtures to avoid breaking your tests when you change your game levels etc.


## Format

Create a `.git/hooks/pre-commit` hook for formatting with:

```
#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "$0")/.." && pwd)"

"$SCRIPT_DIR/bin/gdscript-formatter" --safe --reorder-code \
	"$SCRIPT_DIR/modules" \
	"$SCRIPT_DIR/tests" \
	"$SCRIPT_DIR/utils"
```

```
chmod +x .git/hooks/pre-commit
```

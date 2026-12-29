class_name TacticalRule
extends Resource

## Priority is array order. Stable IDs survive reordering.
@export var id: String
@export var enabled := true
@export var interrupt := false
@export_enum("enemy", "tank", "lowest", "self") var target := "enemy"
@export var action: String
## Ordered child dictionaries under all/any. Leaf example: {"hp_below": 70.0}.
@export var condition: Dictionary = {}

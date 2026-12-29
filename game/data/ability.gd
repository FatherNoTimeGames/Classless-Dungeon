class_name CombatAbility
extends Resource

## Stable content ID and registered implementation. Costs and times apply at execution.
@export var id: String
@export_enum("attack", "modifier", "heal", "taunt", "bulwark") var behavior := "attack"
@export var required_skill: String
@export var required_level := 1
@export var point_cost := 0
@export var stamina := 0.0
@export var mana := 0.0
@export var reach := 0.0
@export var cast_seconds := 0.0
@export var cooldown := 0.0
## Damage multiplier, base heal at 9 WIS, or bonus Block mitigation in points.
@export var magnitude := 1.0
@export var xp_factor := 1.0
@export var school: String
## Zero preserves the immediate threat change without a lasting lock.
@export var forced_seconds := 0.0

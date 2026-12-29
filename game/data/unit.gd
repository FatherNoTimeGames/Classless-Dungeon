class_name UnitProfile
extends Resource

@export var id: String
@export var spawn: Vector2
@export var speed := 3.0
@export var weapon: WeaponProfile
@export_group("Party")
@export var attributes: Dictionary
@export var support: String
@export_enum("heavy", "medium", "light") var armor := "heavy"
## Head, Chest, Legs, Hands, Boots. The first encounter uses full suits.
@export var ratings: PackedInt32Array
@export var family: String
@export var preset: Array[TacticalRule]
@export_group("Flat enemy fixture")
@export var health := 0.0
@export var mitigation := 0.0
@export var resistance := 0.0
@export var dodge := 0.0
@export var crit := 5.0
@export var accuracy := 1.0
@export var defeat_xp := 35.0

@export_group("Marked fire attack")
@export var area_damage := 0.0
@export var area_radius := 3.0
@export var area_tell := 2.0
@export var area_delay := 3.0
@export var area_cooldown := 8.0

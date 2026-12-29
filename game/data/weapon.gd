class_name WeaponProfile
extends Resource

@export var id: String
@export var skill: String
@export var interval := 1.0
@export var reach := 2.0
@export var damage := Vector2(10, 15)
@export var pockets: Dictionary = {"slash":0.7, "pierce":0.3}
@export var primary := "str"
@export var secondary := "dex"

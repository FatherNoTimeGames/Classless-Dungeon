class_name CombatTuning
extends Resource

## Time values are seconds. Chances and mitigation are percentage points.
@export_group("Timing")
@export_range(0.01, 5) var gcd := 1.2
@export_range(0.01, 1) var decision_interval := 0.1
## Zero evaluates every enabled rule. Positive limits preserve the entire list.
@export_range(0,100,1,"or_greater") var directive_limit := 0
@export var stamina_regen := 8.0
@export var stamina_delay := 2.0
@export var mana_per_wis := 0.4
@export var max_stamina := 100.0
@export_group("Threat")
@export var heal_threat := 1.5
@export var heal_grace := 1.5
@export var melee_margin := 0.1
@export var ranged_margin := 0.3
@export var melee_distance := 2.0
@export_group("Equipment and defense")
@export var two_handed_bonus := 0.1
@export var accuracy_effect := 0.5
@export var crit_multiplier := 2.0
@export var dodge_per_agi := 1.5
@export var parry_per_dex := 1.0
@export var parry_per_level := 0.5
@export var block_base := 9.0
@export var block_per_level := 1.0
@export var block_cap := 40.0
@export var shield_chance := 15.0
@export var block_reduction := 30.0
@export var reduction_per_str := 0.5
@export var shield_reduction := 5.0
@export var shield_per_level := 0.25
@export var heavy_per_level := 0.5
@export var medium_per_level := 2.0
@export var light_per_level := 0.5
@export_group("Practice")
@export var character_rate := 1.0
@export var skill_rate := 1.0
@export var auto_per_second := 10.0
@export var ability_xp := 12.0
@export var armor_share := 0.5
@export var defense_xp := 5.0
@export var observer_share := 0.5
@export var first_skill_cost := 100.0
@export var skill_increment := 10.0
@export var first_character_cost := 100.0
@export var character_increment := 25.0
@export var growth_scale := 0.1
## Canonical growth pairs, independent of item scaling. Passive defenses have no entry.
@export var growth_pairs: Dictionary = {
	"sword":["str","dex"], "shield":["vit","str"], "two_handed":["str","vit"],
	"wand":["int","wis"], "light_magic":["wis","int"], "focus":["wis","int"],
	"heavy":["str","vit"], "medium":["vit","agi"], "light":["agi","wis"]
}

@export_group("Tactical orders")
@export_range(1, 3) var order_limit := 3
@export var resource_wait := 5.0
@export var retreat_distance := 5.0

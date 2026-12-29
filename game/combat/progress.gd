class_name CombatProgress
extends RefCounted

signal credited(unit_id: String, skill_id: String, amount: float, current: int, previous: int)

var stats: Dictionary
var training := {}
var levels := {}
var xp := {}
var earned := {}
var character_xp := 0.0
var level := 1
var points := 3
var cfg: CombatTuning
var profile: UnitProfile

func _init(data: UnitProfile, tuning: CombatTuning) -> void:
	cfg = tuning
	profile = data
	stats = data.attributes.duplicate()
	for k in stats:
		stats[k] = float(stats[k])
		training[k] = 0.0

func skill(key: String) -> int:
	return levels.get(key,1)

func practice(key: String, amount: float) -> void:
	var previous := skill(key)
	amount *= cfg.skill_rate
	if amount <= 0.0:
		return
	earned[key] = earned.get(key,0.0) + amount
	var remaining: float = xp.get(key,0.0) + amount
	while skill(key) < 20:
		var cost := cfg.first_skill_cost + cfg.skill_increment * (skill(key)-1)
		if remaining < cost:
			break
		remaining -= cost
		levels[key] = skill(key)+1
		if key in cfg.growth_pairs:
			var pair: Array = cfg.growth_pairs[key]
			var growth := cfg.growth_scale * cost / cfg.first_skill_cost
			training[pair[0]] += growth * 0.7
			training[pair[1]] += growth * 0.3
	xp[key] = remaining
	credited.emit(profile.id,key,amount,skill(key),previous)

## Called once per executed action. Combine pending modifier and swing before sharing.
func action(primary: String, auto_budget: float, activated: float) -> void:
	var total := auto_budget + activated
	practice(primary, total * 0.5)
	practice(profile.support, total * 0.5)
	practice(profile.armor, total * cfg.armor_share)

func defense(main: String, observer: bool) -> void:
	var budget := cfg.defense_xp * (cfg.observer_share if observer else 1.0)
	for key in ["dodge","parry","block"]:
		practice(key,budget * (0.6 if key == main else 0.2))

func award_defeat(amount: float) -> void:
	character_xp += amount * cfg.character_rate
	while level < 20:
		var cost := cfg.first_character_cost + cfg.character_increment * (level-1)
		if character_xp < cost:
			break
		character_xp -= cost
		level += 1
		points += 3
		for key in stats:
			stats[key] += (profile.attributes[key] + training[key]) / (stats[key] + 5.0)

class_name EncounterSpec
extends Resource

@export var revision := "0.1"
@export var tuning: CombatTuning
@export var party: Array[UnitProfile]
@export var tank_id: String
@export var enemy: UnitProfile
@export var abilities: Array[CombatAbility]

func validate() -> String:
	if not tuning or party.is_empty() or not enemy or enemy.health <= 0:
		return "Supply tuning, a party and a living enemy."
	if tuning.first_skill_cost <= 0 or tuning.first_character_cost <= 0 or tuning.skill_increment < 0 or tuning.character_increment < 0:
		return "XP costs must remain positive."
	for prop in tuning.get_property_list():
		if prop.type == TYPE_FLOAT and (not is_finite(tuning.get(prop.name)) or tuning.get(prop.name) < 0):
			return "Invalid tuning: " + prop.name
	for skill in tuning.growth_pairs:
		var pair = tuning.growth_pairs[skill]
		if not pair is Array or pair.size() != 2:
			return "Invalid growth entry for " + skill
		for key in pair:
			if key not in ["str","dex","agi","int","vit","wis","lck"]:
				return "Unknown growth attribute: " + str(key)
	var ids := {}
	for a in abilities:
		if not a or a.id.is_empty() or ids.has(a.id) or a.behavior not in ["attack","modifier","heal","taunt","bulwark"]:
			return "Missing, duplicate or unsupported ability."
		if min(a.mana,a.stamina,a.reach,a.cast_seconds,a.cooldown,a.point_cost,a.forced_seconds,a.xp_factor,a.magnitude) < 0:
			return "Negative ability parameter: " + a.id
		if (a.behavior == "modifier" and a.mana > 0) or (a.behavior == "heal" and a.stamina > 0):
			return "Unsupported resource for reservation: " + a.id
		if a.point_cost > 0 and a.required_skill not in tuning.growth_pairs:
			return "Missing unlock skill: " + a.id
		if a.behavior == "heal" and a.school not in tuning.growth_pairs:
			return "Unknown healing school: " + a.id
		ids[a.id] = a
	var seen := {}
	var units: Array[UnitProfile] = party.duplicate()
	units.append(enemy)
	for u: UnitProfile in units:
		if not u or u.id.is_empty() or u.id in seen or not u.weapon:
			return "Check unit IDs and weapons."
		seen[u.id] = true
		var w := u.weapon
		if not w.damage.is_finite() or not is_finite(w.interval) or w.interval < 0.01 or w.reach <= 0 or w.damage.x < 0 or w.damage.y < w.damage.x or u.speed < 0:
			return "Invalid weapon or speed for " + u.id
		var total := 0.0
		for kind in w.pockets:
			if not (w.pockets[kind] is float or w.pockets[kind] is int):
				return "Invalid damage fraction on " + w.id
			if kind not in ["slash","pierce","blunt","magic","fire"] or w.pockets[kind] < 0:
				return "Invalid damage pocket on " + w.id
			total += w.pockets[kind]
		if not is_equal_approx(total,1.0):
			return "Damage fractions must sum to 1 on " + w.id
		if u == enemy:
			if u.area_damage < 0 or (u.area_damage > 0 and (u.area_radius <= 0 or u.area_tell <= 0 or u.area_cooldown < u.area_tell or u.area_delay < 0)):
				return "Invalid marked area timing or radius."
			continue
		if u.ratings.size() != 5 or u.family.is_empty() or u.armor not in tuning.growth_pairs or u.support not in tuning.growth_pairs or w.skill not in tuning.growth_pairs:
			return "Check loadout for " + u.id
		for key in ["str","dex","agi","int","vit","wis","lck",w.primary,w.secondary]:
			var attribute = u.attributes.get(key)
			if not (attribute is float or attribute is int) or not is_finite(attribute) or attribute <= 0:
				return "Missing positive attribute %s on %s" % [key,u.id]
		var rule_ids := {}
		for rule in u.preset:
			if not rule or rule.id.is_empty() or rule.id in rule_ids or rule.action not in ids:
				return "Missing or duplicate rule ID or unknown action on " + u.id
			rule_ids[rule.id] = true
			var ally: bool = rule.target in ["tank","lowest","self"]
			if (not ally and rule.target != "enemy") or ally != (ids[rule.action].behavior == "heal") or ids[rule.action].behavior == "bulwark" or not valid_condition(rule.condition):
				return "Check conditions and target for " + rule.id
	if tank_id not in seen or tank_id == enemy.id:
		return "Select a party member as tank."
	return ""

static func valid_condition(tree: Dictionary, depth := 0) -> bool:
	if tree.is_empty():
		return depth == 0
	if depth > 32 or tree.size() != 1:
		return false
	var key = tree.keys()[0]
	var value = tree[key]
	match key:
		"all","any":
			if not value is Array or value.is_empty():
				return false
			for child in value:
				if not child is Dictionary or not valid_condition(child,depth+1):
					return false
			return true
		"hp_below","mana_at_least","stamina_at_least":
			return (value is float or value is int) and value >= 0 and (key != "hp_below" or value <= 100)
		"targeting_other":
			return value is bool
	return false

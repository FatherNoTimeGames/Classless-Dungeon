class_name CombatResolution
extends RefCounted

static func favorite(rates: Dictionary) -> String:
	var key := "dodge"
	for other in ["parry","block"]:
		if rates[other] > rates[key]:
			key = other
	return key

## Resolve a single legal weapon attack. Caller commits resource and XP effects.
static func strike(actor: Fighter, victim: Fighter, rng: RandomNumberGenerator) -> Dictionary:
	var weapon := actor.data.weapon
	var rates := victim.defenses(actor.accuracy())
	var result := "hit"
	var rolls := {}
	if not actor.pending:
		for kind in ["dodge","parry","block"]:
			rolls[kind] = rng.randf()*100
			if rolls[kind] < rates[kind]:
				result = kind
				break
	var damage := 0.0
	var critical := false
	var pockets := {}
	var raw := 0.0
	if result in ["hit","block"]:
		var anti := 0.0 if victim.enemy else victim.progress.skill(victim.data.armor)*0.25
		rolls.crit = rng.randf()*100
		critical = rolls.crit < actor.critical()-anti
		raw = rng.randf_range(weapon.damage.x,weapon.damage.y)*actor.scale_damage()
		if actor.pending:
			raw *= actor.pending.magnitude
		if critical:
			raw *= actor.cfg.crit_multiplier
		var after_block: float = raw * (1.0-rates.reduction/100 if result == "block" else 1.0)
		for kind in weapon.pockets:
			var reduction := victim.mitigation(kind in ["magic","fire"])
			pockets[kind] = after_block * weapon.pockets[kind] * (1.0-reduction/100)
			damage += pockets[kind]
	return {"result":result,"raw":raw,"amount":minf(damage,victim.hp),"critical":critical,
		"pockets":pockets,"rates":rates,"rolls":rolls}

## Area magic skips the Dodge roll. Crit, Parry, Block and resistance still apply.
static func fire_area(actor: Fighter, victim: Fighter, rng: RandomNumberGenerator) -> Dictionary:
	var rates := victim.defenses(actor.accuracy())
	var result := "hit"
	var rolls := {}
	for kind in ["parry","block"]:
		rolls[kind] = rng.randf()*100
		if rolls[kind] < rates[kind]:
			result = kind
			break
	var amount := 0.0
	var critical := false
	if result != "parry":
		rolls.crit = rng.randf()*100
		critical = rolls.crit < actor.critical()-victim.progress.skill(victim.data.armor)*0.25
		amount = actor.data.area_damage * (actor.cfg.crit_multiplier if critical else 1.0)
		if result == "block":
			amount *= 1.0 - rates.reduction/100
		amount *= 1.0 - victim.mitigation(true)/100
	return {"result":result,"amount":minf(amount,victim.hp),"critical":critical,
		"action":"marked_fire","rates":rates,"rolls":rolls}

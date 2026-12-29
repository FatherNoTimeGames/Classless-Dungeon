class_name DirectiveEvaluator
extends RefCounted

var party: Array[Fighter]
var tank: Fighter
var enemy: Fighter
var threat: ThreatTable
var abilities := {}
var limit: int

func _init(spec: EncounterSpec, table: ThreatTable, main: Fighter) -> void:
	limit = spec.tuning.directive_limit
	party = table.party
	enemy = table.owner
	tank = main
	threat = table
	for a in spec.abilities:
		abilities[a.id] = a

## Filter before ranking. Equal health retains the old ally, then distance and roster order.
func matches(tree: Dictionary, actor: Fighter, candidate: Fighter) -> bool:
	if tree.is_empty():
		return true
	var key = tree.keys()[0]
	var value = tree[key]
	match key:
		"all","any":
			for child in value:
				if matches(child,actor,candidate) == (key == "any"):
					return key == "any"
			return key == "all"
		"hp_below":
			return candidate.hp * 100 < value * candidate.max_hp()
		"mana_at_least":
			return actor.free_mana() >= value
		"stamina_at_least":
			return actor.free_stamina() >= value
		"targeting_other":
			return (threat.target != actor) == value
	return false

func select(actor: Fighter, rule: TacticalRule) -> Fighter:
	var candidates: Array = []
	match rule.target:
		"enemy": candidates = [enemy]
		"tank": candidates = [tank]
		"self": candidates = [actor]
		"lowest": candidates = party
	var best: Fighter = null
	for candidate: Fighter in candidates:
		if candidate.hp <= 0 or not matches(rule.condition,actor,candidate):
			continue
		if not best or prefer(actor,candidate,best):
			best = candidate
	return best

func prefer(actor: Fighter, a: Fighter, b: Fighter) -> bool:
	var diff := a.hp/a.max_hp()-b.hp/b.max_hp()
	if not is_zero_approx(diff):
		return diff < 0
	if a.id == actor.last_ally or b.id == actor.last_ally:
		return a.id == actor.last_ally
	return actor.position.distance_squared_to(a.position) < actor.position.distance_squared_to(b.position)

func blocked(actor: Fighter, a: CombatAbility, other: Fighter, ms: int) -> String:
	if not other or other.hp <= 0:
		return "condition or target"
	if a.point_cost > 0 and not actor.learned.has(a.id):
		return "unlearned"
	if a.behavior == "attack":
		return ""
	if ms < actor.gcd_until:
		return "global cooldown"
	if ms < actor.cooldowns.get(a.id,0):
		return "cooldown"
	if a.behavior == "modifier" and actor.pending:
		return "modifier pending"
	# A legal Interrupt releases the current cast's reservation before charging its own.
	if actor.free_stamina() < a.stamina or actor.mana < a.mana:
		return "resource"
	var reach := actor.data.weapon.reach if a.behavior == "modifier" else a.reach
	if actor.position.distance_to(other.position) > reach + 0.001:
		return "range"
	if actor.cast == a and actor.patient == other.id:
		return "already casting"
	return ""

## Return intent only. During a cast only higher-priority Interrupts can replace it.
func decide(actor: Fighter, ms: int, healing_only := false) -> Dictionary:
	var reasons := {}
	var active := 0
	for rule in actor.rules:
		if rule.enabled:
			active += 1
			if limit > 0 and active > limit:
				reasons[rule.id] = "test limit"
				break
		if actor.cast:
			if rule.id == actor.cast_rule:
				break
			if not rule.interrupt:
				continue
		if not rule.enabled:
			reasons[rule.id] = "disabled"
			continue
		var a: CombatAbility = abilities[rule.action]
		if healing_only and a.behavior != "heal": continue
		var other := select(actor,rule)
		if healing_only and (not other or other.hp >= other.max_hp()): continue
		var reason := blocked(actor,a,other,ms)
		if not reason.is_empty():
			reasons[rule.id] = reason
			continue
		return {"rule":rule.id,"action":a.id,"target":other.id,"skipped":reasons}
	return {"rule":"","skipped":reasons}

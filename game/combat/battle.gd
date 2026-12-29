class_name Battle
extends RefCounted

## One open-floor encounter. Integer simulation time is independent of rendering.
const STEP := 10
var ms := 0
var paused := false
var outcome := ""
var cfg: CombatTuning
var rng := RandomNumberGenerator.new()
var party: Array[Fighter] = []
var units := {}
var tank: Fighter
var enemy: Fighter
var threat: ThreatTable
var brain: DirectiveEvaluator
var events: Array[Dictionary] = []
var engaged := false
var orders := {}
var hazard: MarkedFire
var peaceful := false
var bounds := Rect2()
var _aggro := ""
var _grace := ""

func _init(spec: EncounterSpec, combat_seed: int, standby := false) -> void:
	var issue := spec.validate() if spec else "Missing encounter resource."
	if not issue.is_empty():
		outcome = "invalid"
		record("error","",{"reason":issue})
		return
	cfg = spec.tuning
	rng.seed = combat_seed
	for unit in spec.party:
		var member := Fighter.new(unit,cfg)
		member.progress.credited.connect(log_practice)
		units[unit.id] = member
		party.append(member)
	tank = units[spec.tank_id]
	brain = DirectiveEvaluator.new(spec,ThreatTable.new(null,party,tank),tank)
	record("start","",{"seed":combat_seed,"revision":spec.revision})
	if standby:
		peaceful = true
		threat = brain.threat
		hazard = MarkedFire.new(spec.enemy)
	else:
		begin_encounter(spec.enemy)

func begin_encounter(profile: UnitProfile, arena := Rect2()) -> void:
	peaceful = false
	bounds = arena
	engaged = false
	_aggro = ""
	_grace = ""
	enemy = Fighter.new(profile,cfg,true)
	hazard = MarkedFire.new(profile)
	hazard.next += ms
	units[enemy.id] = enemy
	threat = ThreatTable.new(enemy,party,tank)
	brain.threat = threat
	brain.enemy = enemy
	for actor in party:
		actor.next_check = ms
		actor.last_decision = ""
	update_target()
	enable_auto(enemy,"hostile")
	for actor in party:
		evaluate(actor)

func end_encounter() -> void:
	units.erase(enemy.id)
	enemy = null
	threat = ThreatTable.new(null,party,tank)
	brain.threat = threat
	brain.enemy = null
	orders.clear()
	peaceful = true
	outcome = ""
	for actor in party:
		actor.auto_enabled = false
		actor.manual_swing = false
		actor.holding = false
		actor.next_check = ms

func record(kind: String, source: String, fields := {}) -> void:
	var event := {"ms":ms,"event":kind,"actor":source}
	event.merge(fields)
	events.append(event)

func log_practice(source: String, key: String, amount: float, current: int, previous: int) -> void:
	record("practice",source,{"skill":key,"amount":amount,"level":current,"previous":previous})

func update_target() -> void:
	threat.refresh(ms)
	var current := threat.target.id if threat.target else ""
	if current != _aggro:
		record("aggro",enemy.id,{"target":current,"table":threat.values.duplicate()})
		_aggro = current
	if _grace != threat.delayed:
		record("grace",enemy.id,{"target":threat.delayed,"until":threat.grace_until})
		_grace = threat.delayed
	if not engaged and ((threat.values[tank.id] > 0 and tank == threat.target) or tank.hp <= 0):
		engaged = true
		record("pickup" if tank.hp > 0 else "tank_lost",tank.id)
		wake_party()

func wake_party() -> void:
	for actor in party:
		actor.next_check = ms

func enable_auto(actor: Fighter, rule_id: String) -> void:
	if not actor.auto_enabled:
		actor.swing_due = ms + roundi(actor.data.weapon.interval*1000)
	actor.auto_enabled = true
	actor.auto_rule = rule_id

func cancel(actor: Fighter, reason: String) -> void:
	if actor.cast:
		record("interrupted",actor.id,{"action":actor.cast.id,"target":actor.patient,
			"released_mana":actor.cast.mana,"reason":reason})
		actor.manual_cast = false
		actor.cast = null
		actor.patient = ""
		actor.cast_rule = ""
		actor.next_check = ms

func cancel_modifier(actor: Fighter) -> void:
	if actor.pending:
		record("released",actor.id,{"action":actor.pending.id,"stamina":actor.pending.stamina})
		actor.pending = null
		actor.modifier_rule = ""

func move_order(actor_id: String, point: Vector2) -> bool:
	return TacticalOrders.submit(self,units.get(actor_id),{"action":"move","point":point})

func down(actor: Fighter) -> void:
	cancel(actor,"downed")
	cancel_modifier(actor)
	orders.erase(actor.id)
	if actor.enemy:
		hazard.active = false
	else:
		threat.values[actor.id] = 0.0
	record("down",actor.id)

func evaluate(actor: Fighter) -> void:
	if actor.hp <= 0 or actor.id in orders or (not peaceful and not engaged and actor != tank):
		return
	if actor.next_check > ms and ms != actor.gcd_until:
		return
	actor.next_check = ms + maxi(STEP,roundi(cfg.decision_interval*1000))
	var choice := brain.decide(actor,ms,peaceful)
	var signature := str(choice)
	if actor.last_decision != signature:
		record("decision",actor.id,choice)
		actor.last_decision = signature
	if choice.rule == "":
		if not actor.cast:
			actor.auto_enabled = false
		return
	execute(actor,choice)

func execute(actor: Fighter, choice: Dictionary) -> void:
	var other: Fighter = units[choice.target]
	var a: CombatAbility = brain.abilities[choice.action]
	if actor.cast:
		cancel(actor,"higher priority " + choice.rule)
	if a.behavior == "attack":
		enable_auto(actor,choice.rule)
		return
	actor.gcd_until = ms + roundi(cfg.gcd*1000)
	match a.behavior:
		"modifier":
			actor.pending = a
			actor.modifier_rule = choice.rule
			record("reserved",actor.id,{"action":a.id,"stamina":a.stamina,"rule":choice.rule})
			# Auto is an independent toggle. Only an eligible attack rule may start it.
			var follow := brain.decide(actor,ms)
			if follow.rule != "" and brain.abilities[follow.action].behavior == "attack":
				enable_auto(actor,follow.rule)
		"heal":
			actor.cast = a
			actor.cast_rule = choice.rule
			actor.patient = other.id
			actor.last_ally = other.id
			actor.cast_due = ms + roundi(a.cast_seconds*1000)
			record("casting",actor.id,{"action":a.id,"mana":a.mana,"target":other.id,"rule":choice.rule})
		"taunt":
			var useful := threat.target != actor
			spend(actor,a)
			threat.taunt(actor,ms,a.forced_seconds)
			if useful:
				actor.progress.action(actor.data.weapon.skill,0,cfg.ability_xp*a.xp_factor)
			record("taunt",actor.id,{"rule":choice.rule,"target":enemy.id,"threat":threat.values[actor.id],"until":threat.forced_until})
			update_target()

func spend(actor: Fighter, a: CombatAbility) -> void:
	record("spend",actor.id,{"action":a.id,"mana":a.mana,"stamina":a.stamina})
	actor.stamina -= a.stamina
	actor.mana -= a.mana
	if a.stamina > 0:
		actor.regen_after = ms + roundi(cfg.stamina_delay*1000)
	actor.cooldowns[a.id] = ms + roundi(a.cooldown*1000)

func deliver(actor: Fighter) -> void:
	var a := actor.cast
	var patient: Fighter = units[actor.patient]
	if patient.hp <= 0 or patient.position.distance_to(actor.position) > a.reach + 0.001:
		cancel(actor,"invalid target or range")
		return
	if ms < actor.cast_due:
		return
	spend(actor,a)
	var crit := rng.randf()*100 < actor.critical()
	var amount: float = a.magnitude * actor.progress.stats.wis / 9.0
	if crit:
		amount *= cfg.crit_multiplier
	var effective := minf(patient.max_hp()-patient.hp,amount)
	var generated := 0.0 if peaceful else effective*cfg.heal_threat
	patient.hp += effective
	record("heal",actor.id,{"action":a.id,"target":patient.id,"amount":effective,
		"overheal":amount-effective,"critical":crit,"rule":actor.cast_rule,
		"mana_spent":a.mana,"threat":generated,"travel":peaceful})
	if effective > 0 and not peaceful:
		actor.progress.action(a.school,0,cfg.ability_xp*a.xp_factor)
		threat.add(actor,effective*cfg.heal_threat,ms,true)
		update_target()
	actor.manual_cast = false
	actor.cast = null
	actor.patient = ""
	actor.cast_rule = ""
	wake_party()

func swing(actor: Fighter, target: Fighter) -> void:
	var weapon := actor.data.weapon
	actor.manual_swing = false
	var result := CombatResolution.strike(actor,target,rng)
	actor.swing_due = ms + roundi(weapon.interval*1000)
	target.hp -= result.amount
	result.target = target.id
	result.hp = target.hp
	result.rule = actor.auto_rule
	result.action = "attack"
	if actor.enemy:
		for observer in party:
			if observer != target and observer.hp <= 0:
				continue
			var key: String = result.result
			if observer != target or key == "hit":
				key = CombatResolution.favorite(observer.defenses(actor.accuracy()))
			observer.progress.defense(key,observer != target)
	else:
		var activated := 0.0
		if actor.pending:
			result.modifier = actor.pending.id
			result.modifier_rule = actor.modifier_rule
			result.stamina_spent = actor.pending.stamina
			activated = cfg.ability_xp*actor.pending.xp_factor
			spend(actor,actor.pending)
			actor.pending = null
			actor.modifier_rule = ""
		var base := weapon.interval*cfg.auto_per_second
		result.auto_xp = base*cfg.skill_rate
		result.ability_xp = activated*cfg.skill_rate
		actor.progress.action(weapon.skill,base,activated)
		threat.add(actor,result.amount,ms)
		result.threat = result.amount
	record("strike",actor.id,result)
	if target.hp <= 0:
		down(target)
	update_target()
	wake_party()

func advance(actor: Fighter, target: Fighter) -> void:
	if not actor.auto_enabled or actor.cast or not target or target.hp <= 0:
		return
	var weapon := actor.data.weapon
	var gap := actor.position.distance_to(target.position)-weapon.reach
	if actor.id in orders and not actor.manual_swing and orders[actor.id][0].wait >= 0:
		return
	if gap > 0.001 and (actor.id not in orders or actor.manual_swing) and not actor.holding:
		actor.position = actor.position.move_toward(target.position,minf(gap,actor.data.speed*STEP/1000.0))
	if ms >= actor.swing_due and actor.position.distance_to(target.position) <= weapon.reach+0.001:
		swing(actor,target)

func step() -> void:
	if paused or not outcome.is_empty():
		return
	ms += STEP
	update_target()
	for actor in party:
		if actor.hp <= 0:
			continue
		actor.regen(ms-STEP,STEP/1000.0)
		if not TacticalOrders.tick(self,actor):
			evaluate(actor)
		if actor.cast:
			deliver(actor)
		advance(actor,enemy)
		if enemy.hp <= 0:
			outcome = "victory"
			for member in party:
				member.progress.award_defeat(enemy.data.defeat_xp)
			break
	if outcome.is_empty():
		hazard.tick(self)
		if not hazard.active:
			advance(enemy,threat.target)
		if not threat.target:
			outcome = "wipe"
	if not outcome.is_empty():
		for member in party:
			cancel(member,"encounter ended")
			cancel_modifier(member)
		record(outcome,"",{"party_xp_each":enemy.data.defeat_xp*cfg.character_rate if outcome == "victory" else 0.0})

func run_until(end_ms: int) -> void:
	while ms < end_ms and outcome.is_empty() and not paused:
		step()

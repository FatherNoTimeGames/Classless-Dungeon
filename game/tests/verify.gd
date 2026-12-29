extends SceneTree

const SPEC: EncounterSpec = preload("res://content/brute.tres")
var checks := 0
var failures := 0

func check(ok: bool, description: String) -> void:
	checks += 1
	if not ok:
		failures += 1
		printerr("FAIL: ",description)

func _initialize() -> void:
	check(SPEC.validate() == "", "valid content")
	roster()
	replay()
	missed_pickup()
	editing()
	casting()
	threat_rules()
	practice()
	defense()
	attack_rates(1000,144)
	attack_rates(100,120)
	edge_cases()
	print("%d checks, %d failures" % [checks, failures])
	quit(1 if failures else 0)

func roster() -> void:
	var b := Battle.new(SPEC,42)
	for i in 3:
		var a := b.party[i]
		check(a.hp == [145,105,127][i] and a.mana == [80,140,80][i],"resources "+a.id)
		check(a.mitigation(false) == [33.0,12.5,21.5][i],"armor "+a.id)
	check(b.tank.defenses(1).block == 25,"shield block")
	check(b.tank.free_stamina() == 90 and b.tank.stamina == 100,"reserve before swing")
	b.cancel_modifier(b.tank)
	check(b.tank.free_stamina() == 100 and b.tank.gcd_until == 1200,"release without GCD refund")
	var malformed := SPEC.duplicate_deep(Resource.DEEP_DUPLICATE_ALL) as EncounterSpec
	malformed.party[0].preset[0].action = "invalid"
	check(Battle.new(malformed,1).outcome == "invalid" and SPEC.validate() == "","invalid action and fixture independence")
	check(not EncounterSpec.valid_condition({"any":[{"typo":1}]}),"bad nested condition")
	check(not EncounterSpec.valid_condition({"hp_below":105}),"out of range threshold")
	malformed = SPEC.duplicate_deep(Resource.DEEP_DUPLICATE_ALL) as EncounterSpec
	malformed.tuning.first_skill_cost = 0
	check(not malformed.validate().is_empty(),"invalid progression cost")

func replay() -> void:
	var first := Battle.new(SPEC,42)
	var second := Battle.new(SPEC,42)
	first.run_until(60000)
	second.run_until(1230)
	second.paused = true
	second.run_until(2500)
	check(second.ms == 1230,"pause freezes simulation")
	second.paused = false
	second.run_until(60000)
	check(first.events == second.events,"same seed reproducible across pause and split clock")
	check(first.outcome == "victory" and first.enemy.hp == 0,"baseline victory")
	check(first.party.all(func(a): return a.progress.character_xp == 35),"equal party xp")
	var total := 0.0
	for e in first.events:
		if e.event == "strike" and e.target == "brute":
			total += e.amount
	check(is_equal_approx(total,240.0),"no overkill in effective damage")
	var n := first.events.size()
	first.step()
	check(first.events.size() == n and first.tank.progress.character_xp == 35,"no second defeat award")
	var other := Battle.new(SPEC,43)
	other.run_until(60000)
	check(first.events != other.events,"different seed changes combat")
	var wipe := Battle.new(SPEC,1)
	for a in wipe.party:
		a.rules.clear()
		a.auto_enabled = false
		a.hp = 1.0
	wipe.run_until(60000)
	check(wipe.outcome == "wipe" and wipe.tank.progress.character_xp == 0,"downing, retarget, wipe")

func missed_pickup() -> void:
	var spec := SPEC.duplicate_deep(Resource.DEEP_DUPLICATE_ALL) as EncounterSpec
	spec.party[0].preset[1].enabled = false
	spec.enemy.dodge = 75
	var b := Battle.new(spec,1)
	b.run_until(1400)
	check(not b.engaged and b.tank.progress.earned.sword == 7,"miss earns XP without pickup")
	check(not b.party[2].auto_enabled and not b.party[1].auto_enabled,"hold routine attacks")
	b.tank.rules[1].enabled = true
	b.run_until(2800)
	check(b.engaged and b.party[2].auto_enabled,"successful pickup releases allies")

func editing() -> void:
	var b := Battle.new(SPEC,7)
	var h := b.party[1]
	var r := h.rules[2]
	h.rules = [r]
	b.tank.hp = b.tank.max_hp()*0.6
	r.condition = {"all":[{"hp_below":50},{"any":[{"mana_at_least":15},{"stamina_at_least":200}]}]}
	check(b.brain.decide(h,0).rule == "","50% excludes tank at 60%")
	r.condition.all[0].hp_below = 70
	check(b.brain.decide(h,0).target == "tank","70% includes tank at 60%")
	check(SPEC.party[1].preset[2].condition == {"hp_below":70.0},"runtime edit isolated from content")
	b.party[2].hp = b.party[2].max_hp()*0.6
	h.last_ally = "damage"
	check(b.brain.select(h,r) == b.party[2],"keep tied current ally")
	h.last_ally = ""
	check(b.brain.select(h,r) == b.tank,"nearer ally wins tie")
	r.enabled = false
	check(b.brain.decide(h,0).skipped.triage == "disabled","explicit toggle")
	b.threat.target = h
	check(b.brain.decide(b.tank,2000).skipped.recover == "unlearned","visible unlearned rule skipped")

func wounded() -> Battle:
	var b := Battle.new(SPEC,42)
	b.engaged = true
	b.tank.hp = 75
	b.evaluate(b.party[1])
	return b

func casting() -> void:
	var b := wounded()
	var h := b.party[1]
	check(h.cast_rule == "protect" and h.mana == 140 and h.free_mana() == 125,"tank priority and mana reservation")
	b.run_until(1400)
	b.paused = true
	b.move_order(h.id,Vector2(-6,0))
	b.step()
	check(h.cast != null and b.ms == 1400,"order waits for resume")
	b.paused = false
	b.step()
	check(not h.cast and h.position.x > -7 and h.mana == 140,"move interrupts and releases")
	check(h.gcd_until == 1200 and h.progress.earned.get("light_magic",0) == 0 and b.tank.hp == 75,"no refund, effect or XP")
	b = wounded()
	h = b.party[1]
	b.run_until(1200)
	b.party[2].hp = 10
	b.wake_party()
	b.step()
	check(h.patient == "damage" and h.cast_rule == "emergency" and h.free_mana() == 125,"higher interrupt overrides once")
	b.run_until(2710)
	check(h.mana == 125 and b.party[2].hp > 10 and b.tank.hp == 75,"only new heal delivered")
	check(h.progress.earned.light_magic == 6 and h.progress.earned.focus == 6,"healing practice routing")
	b = wounded()
	h = b.party[1]
	b.tank.hp = b.tank.max_hp()-20
	b.run_until(1500)
	check(b.threat.values[h.id] == 30 and b.tank.hp == b.tank.max_hp(),"effective healing threat")
	b = wounded()
	h = b.party[1]
	b.tank.hp = b.tank.max_hp()
	b.run_until(1500)
	check(h.mana == 125 and h.progress.earned.get("light_magic",0) == 0,"wasted heal spends Mana without XP")

func threat_rules() -> void:
	var b := Battle.new(SPEC,7)
	var table := b.threat
	var h := b.party[1]
	table.values.tank = 100.0
	table.add(h,120,0)
	table.add(h,15,0,true)
	table.add(h,15,500,true)
	table.refresh(1499)
	check(table.grace_until == 1500 and table.target == b.tank,"healing grace does not refresh")
	table.refresh(1500)
	check(table.target == h,"healing grace expires")
	var taunt: CombatAbility = b.brain.abilities.taunt
	check(not b.tank.learn(taunt),"level-one Taunt gated")
	b.tank.progress.practice("shield",100)
	check(b.tank.learn(taunt) and not b.tank.learn(taunt),"one purchase")
	b.ms = 1500
	b.evaluate(b.tank)
	check(table.target == b.tank and table.values.tank == 151 and b.tank.cooldowns.taunt == 9500,"Taunt overrides and resets threat")
	table.add(h,50,1510)
	check(table.target == h,"zero duration allows new threat")
	table.taunt(b.tank,2000,2.0)
	table.add(h,150,2020)
	check(table.target == b.tank,"positive duration forces target")
	table.refresh(4000)
	check(table.target == h,"forced expiry preserves threat")
	check(b.tank.learn(b.brain.abilities.reinforced_bulwark) and b.tank.progress.points == 1,"both shield purchases")
	check(b.tank.defenses(1).reduction == 50,"passive mitigation includes shield mastery")

func practice() -> void:
	var b := Battle.new(SPEC,42)
	b.run_until(1400)
	var t := b.tank
	check(t.progress.earned.sword == 13 and t.progress.earned.shield == 13 and t.progress.earned.heavy == 13,"14+12 combined hand and armor shares")
	check(t.stamina == 90 and not t.pending,"single consumption")
	b.run_until(2400)
	var h := b.party[1]
	check(h.stamina == 90 and h.progress.earned.wand == 11 and h.progress.earned.focus == 11,"modified Wand")
	var p := b.party[2].progress
	p.practice("sword",100)
	p.award_defeat(100)
	check(p.level == 2 and p.points == 6 and is_equal_approx(p.stats.str,10+(10.07/15)),"training applied before character gain")
	var cfg := SPEC.tuning.duplicate() as CombatTuning
	cfg.skill_rate = 2
	var q := CombatProgress.new(t.data,cfg)
	q.action("sword",14,12)
	q.award_defeat(35)
	check(q.earned.heavy == 26 and q.character_xp == 35,"independent XP multipliers")

func defense() -> void:
	var b := Battle.new(SPEC,11)
	var t := b.tank
	check(is_equal_approx(t.defenses(1).parry,6.0) and t.defenses(1).dodge == 7,"half accuracy")
	var outcomes := {}
	for i in 500:
		var hit := CombatResolution.strike(b.enemy,t,b.rng)
		outcomes[hit.result] = true
		if hit.result == "block":
			if not is_equal_approx(hit.amount,hit.raw*0.6025*0.67):
				check(false,"block then armor")
				return
	check(outcomes.size() == 4,"all defense outcomes observed")
	b.run_until(2800)
	for actor in b.party:
		var xp := actor.progress.earned
		check(is_equal_approx(xp.block+xp.parry+xp.dodge,5.0 if actor == b.threat.target else 2.5),"practice once "+actor.id)

func attack_rates(stamina: int, expected: int) -> void:
	var fixture := SPEC.duplicate_deep(Resource.DEEP_DUPLICATE_ALL) as EncounterSpec
	fixture.enemy.health = 100000
	fixture.enemy.weapon.interval = 60
	fixture.tuning.max_stamina = stamina
	var b := Battle.new(fixture,1)
	b.engaged = true
	b.evaluate(b.party[2])
	b.run_until(16800)
	for id in ["tank","damage"]:
		var base := 0.0
		var bonus := 0.0
		for e in b.events:
			if e.event == "strike" and e.actor == id:
				base += e.auto_xp
				bonus += e.ability_xp
		check(base == 168 and bonus == (expected if id == "tank" else 84),"normalized base, separate modifier XP "+id)
		print(stamina," Stamina: ",id," auto XP ",base," activated XP ",bonus)

func edge_cases() -> void:
	var b := Battle.new(SPEC,1)
	b.run_until(60000)
	var from_log := {}
	var switched := false
	for e in b.events:
		if e.event == "practice" and e.actor == "healer":
			from_log[e.skill] = from_log.get(e.skill,0.0) + e.amount
		if e.event == "aggro" and e.target == "healer":
			switched = true
	check(switched and from_log.has("light_magic"),"seeded threat transfer and heal")
	check(from_log == b.party[1].progress.earned,"trace and runtime practice reconcile")
	var only := SPEC.duplicate_deep(Resource.DEEP_DUPLICATE_ALL) as EncounterSpec
	only.party[0].preset[2].enabled = false
	var no_swing := Battle.new(only,10)
	no_swing.run_until(1600)
	check(no_swing.tank.free_stamina() == 90 and no_swing.enemy.hp == 240,"a modifier alone cannot force an attack")
	var interrupted := wounded()
	interrupted.move_order("healer",Vector2(-8,0))
	interrupted.step()
	var h := interrupted.party[1]
	check(h.free_mana() == 140 and h.gcd_until == 1200 and interrupted.ms == 10,"early cancellation preserves running GCD")
	var table := Battle.new(SPEC,1).threat
	table.values.tank = 100.0
	table.add(table.party[1],131,0,true)
	table.add(table.party[0],30,1000)
	table.refresh(1500)
	check(table.target == table.party[0],"grace reevaluates recovered threat")
	table.add(table.party[1],60,1600,true)
	table.taunt(table.party[0],1700,0)
	check(table.delayed.is_empty() and table.values.tank == 192,"Taunt bypasses active grace")
	var test := SPEC.duplicate_deep(Resource.DEEP_DUPLICATE_ALL) as EncounterSpec
	test.tuning.heal_grace = 0.0
	var instant := Battle.new(test,5)
	instant.threat.values.tank = 100.0
	instant.threat.add(instant.party[1],131,0,true)
	check(instant.threat.target == instant.party[1],"zero grace")
	var altered := wounded()
	var healer := altered.party[1]
	altered.tank.hp = 65
	altered.party[2].hp = 50
	altered.run_until(1500)
	check(altered.tank.hp > 65 and altered.party[2].hp == 50,"a standard rule cannot interrupt a committed target")
	healer.rules[1].enabled = false
	altered.run_until(1510)
	check(healer.patient == "damage","choose new patient after delivery")

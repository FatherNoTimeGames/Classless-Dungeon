class_name Expedition
extends RefCounted

## Owns one run. Battle retains the same fighters, clock and combat RNG throughout.
var plan: FloorPlan
var nav: RouteKnowledge
var battle: Battle
var foes: Dictionary
var settings: Dictionary
var here: int
var toward := 0
var phase := "survey"
var remaining := 0
var combat_ms := 0
var route: Array[int] = []
var journal: Array[String] = []
var headline := ""
var cleared := {}
var opened := {}
var items := []
var recovered := false
var extracting := false
var finished := false
var origin := Vector2.ZERO
var distance := 0.0
var journey := 0.0
var heading := Vector2.ZERO
var lanes := {}
var seed_value: int

func _init(floor_data: FloorPlan, spec: EncounterSpec, profiles: Dictionary, seed_number: int, options: Dictionary, memory := {}) -> void:
	plan = floor_data.duplicate() as FloorPlan
	seed_value = seed_number
	settings = options
	foes = profiles
	battle = Battle.new(spec,seed_number,true)
	if battle.outcome == "invalid":
		finished = true
		headline = battle.events[0].reason
		return
	var issue := plan.load_map(plan.source.data) if plan.source and plan.source.data is Dictionary else "Missing floor data"
	if not issue: issue = plan.playable_issue()
	if not issue:
		var probe := spec.duplicate() as EncounterSpec
		for group in plan.encounters.values():
			if group.size()!=1 or group[0] not in profiles:
				issue = "Unsupported encounter"
				break
			probe.enemy = profiles[group[0]]
			issue = probe.validate()
			if issue: break
	if issue:
		finish("blocked",issue)
		return
	nav = RouteKnowledge.new(seed_number,plan.layout_id,memory)
	here = plan.entry
	origin = plan.rooms[here].center
	for i in battle.party.size(): battle.party[i].position = origin + Vector2(0,i-1)
	battle.record("departure","",{"layout":plan.layout_id,"mission":plan.mission_id,"settings":settings.duplicate()})
	arrive()

func note(text: String) -> void:
	headline = text
	journal.append("%05.2f   %s" % [battle.ms*0.001,text])
	battle.record("route","",{"text":text})

func arrive() -> void:
	toward = 0
	origin = plan.rooms[here].center
	route.append(here)
	var room: FloorPlan.Chamber = plan.rooms[here]
	nav.observe(here,room.title,origin,plan.observe(here),here==plan.exit_room)
	note("Reached "+room.title)
	for door in nav.doors[here]:
		if not door.open: note(door.bearing+" passage closed")
		elif door.name: note("Sign · "+door.name+" · "+door.bearing)
	phase = "survey"
	remaining = roundi(plan.look_seconds*1000)

func interact(kind: String,label: String,seconds: float) -> void:
	phase = kind
	remaining = roundi(seconds*1000)
	note(label)

func decide() -> void:
	var m := plan.mission
	if here==plan.exit_room and (recovered or extracting):
		interact("extract","Take the exit",m.interaction.exitSeconds)
		return
	if here==plan.goal and not recovered and not extracting:
		interact("recover","Recover "+m.interaction.label,m.interaction.seconds)
		return
	if m.chests.has(float(here)) and not opened.has(here) and settings.collect and not extracting:
		interact("collect","Open "+m.box.label,m.box.seconds)
		return
	var health := 1.0
	for actor in battle.party:
		health = minf(health,actor.hp/actor.max_hp())
	var mode: int = 0 if extracting else settings.strategy
	var decision := nav.choose(here,recovered or extracting,mode,health,settings.caution)
	battle.record("navigation","",decision)
	if decision.next==0:
		finish("blocked","No known route to "+("the exit" if recovered or extracting else "the objective")+". All open paths searched.")
		return
	note(decision.why+" · "+decision.label)
	if (mode==1 and decision.options.size()>1):
		battle.record("condition","",{"lowest_hp":health,"risk":settings.caution})
	if decision.ties>1: note("Equal routes · seeded choice %d of %d" % [decision.index+1,decision.ties])
	depart(decision.next)

func depart(next_room: int) -> void:
	if not plan.open(here,next_room):
		finish("blocked","Chosen passage is closed.")
		return
	toward = next_room
	phase = "form"
	heading = plan.direction(here,toward)
	journey = origin.distance_to(plan.rooms[toward].center)
	distance = 0
	var gap := minf(1.25,plan.passages[here][toward]/2-plan.actor_radius)
	lanes.clear()
	lanes[battle.tank.id] = Vector2.ZERO
	var side := 1
	for actor in battle.party:
		if actor!=battle.tank:
			lanes[actor.id] = heading.orthogonal()*side*gap
			side = -1

func regroup() -> bool:
	var done := true
	for actor in battle.party:
		if actor.hp<=0: continue
		if actor.data.speed<=0:
			finish("blocked","A party member cannot regroup.")
			return false
		var dest: Vector2 = origin+lanes[actor.id]
		actor.position = actor.position.move_toward(dest,actor.data.speed*Battle.STEP/1000.0)
		if not actor.position.is_equal_approx(dest): done = false
	return done

func walk() -> void:
	var speed := INF
	for actor in battle.party:
		if actor.hp>0: speed = minf(speed,actor.data.speed)
	if speed<=0:
		finish("blocked","A party member cannot travel.")
		return
	distance = minf(journey,distance+speed*Battle.STEP/1000.0)
	for actor in battle.party:
		if actor.hp>0: actor.position = origin+heading*distance+lanes[actor.id]
	var room: FloorPlan.Chamber = plan.rooms[toward]
	if toward in plan.encounters and not cleared.has(toward):
		# Within a rectangular chamber all members have an unobstructed line to its centre.
		var floor_rect := room.area.grow(-plan.actor_radius)
		var in_room := true
		var contact := false
		for actor in battle.party:
			if actor.hp<=0: continue
			if not floor_rect.has_point(actor.position): in_room = false
			if actor.position.distance_to(room.center)<=plan.detection_metres: contact = true
		if in_room and contact:
			var label: String = plan.encounters[toward][0]
			var profile: UnitProfile = foes[label].duplicate(true)
			profile.spawn = Vector2.ZERO
			for actor in battle.party: actor.position -= room.center
			phase = "combat"
			note("Contact · "+label+" · "+room.title)
			battle.begin_encounter(profile,Rect2(floor_rect.position-room.center,floor_rect.size))
			return
	if distance>=journey:
		if toward in plan.encounters and not cleared.has(toward):
			finish("blocked","Encounter cannot be approached safely.")
			return
		here = toward
		arrive()

func encounter() -> void:
	battle.step()
	combat_ms += Battle.STEP
	if battle.outcome=="wipe":
		finish("wipe","Party down · expedition loot lost")
	elif battle.outcome=="victory":
		cleared[toward] = true
		battle.end_encounter()
		here = toward
		origin = plan.rooms[here].center
		for actor in battle.party: actor.position += origin
		phase = "regroup"
		note("Room clear · regrouping")

func step() -> void:
	if finished or battle.paused: return
	if phase=="combat":
		encounter()
		return
	battle.ms += Battle.STEP
	var casting := false
	for actor in battle.party:
		if actor.hp<=0: continue
		actor.regen(battle.ms-Battle.STEP,Battle.STEP/1000.0)
		# Finish useful recovery casts in the cleared room before leaving.
		if phase in ["survey","regroup","form","recover","collect"]:
			if not extracting: battle.evaluate(actor)
			if actor.cast:
				battle.deliver(actor)
				casting = true
	if casting: return
	match phase:
		"form":
			if regroup(): phase = "travel"
		"travel": walk()
		"regroup":
			if regroup(): arrive()
		_:
			remaining -= Battle.STEP
			if remaining>0: return
			match phase:
				"recover":
					recovered = true
					note(plan.mission.interaction.label+" recovered")
				"collect":
					opened[here] = true
					items.append(plan.mission.box.duplicate(true))
					note("Collected "+plan.mission.box.item)
				"extract":
					if recovered:
						items.append(plan.mission.reward.duplicate(true))
						for actor in battle.party: actor.progress.award_defeat(plan.mission.reward.xp)
						finish("success","Objective complete · extracted")
					else:
						finish("withdrawal","Withdrew through the exit")
					return
			decide()

func request_exit() -> void:
	if finished: return
	extracting = true
	if phase in ["recover","collect"]: phase = "survey"
	note("Head for the exit at the next safe junction")

func finish(outcome: String,reason: String) -> void:
	if finished: return
	finished = true
	if outcome not in ["success","withdrawal"]: items.clear()
	if not battle.peaceful:
		for actor in battle.party:
			battle.cancel(actor,"run ended")
			battle.cancel_modifier(actor)
		battle.end_encounter()
	battle.hazard.active = false
	phase = "ended"
	battle.outcome = outcome
	battle.paused = false
	note(reason)
	battle.record("settled","",{"result":outcome,"items":items.duplicate(true),"combat_ms":combat_ms})

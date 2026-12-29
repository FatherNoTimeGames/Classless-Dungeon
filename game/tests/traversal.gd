extends SceneTree
const BASE = preload("res://content/brute.tres")
const CASTER = preload("res://content/ember.tres")
const SCENE = preload("res://expedition/mission.tscn")
var checks := 0
var failures := 0

func _init() -> void:
	call_deferred("test")

func check(ok: bool,label: String) -> void:
	checks += 1
	if not ok:
		failures += 1
		print("FAIL ",label)

func fresh(mode := 0,seed_number := 1,memory := {},plan := FloorPlan.new()) -> Expedition:
	var spec := BASE.duplicate_deep(Resource.DEEP_DUPLICATE_ALL) as EncounterSpec
	var options := Playbook.new().options
	options.strategy = mode
	return Expedition.new(plan,spec,{"Ironclad Brute":spec.enemy,"Ember Caster":CASTER},seed_number,options,memory)

func simulate(run: Expedition,limit := 14000) -> void:
	for i in limit:
		if run.finished: break
		run.step()

func fixtures() -> void:
	var p := FloorPlan.new()
	for id in ["ledger","nest","pump","bell"]:
		p.mission_id = id
		check(p.load_map(p.source.data)=="","references and reachability "+id)
	p.mission_id = "ledger"
	for prop in ["entry","exit","goal","encounters","closed","chests","signs"]:
		var copy: Dictionary = p.source.data.duplicate(true)
		copy.missions.missions[0][prop] = {"entry":4,"exit":4,"goal":14,"encounters":{"99":["A"]},"closed":[[1,5]],"chests":[99],"signs":[{"room":7,"toward":8,"kind":"objective","text":"Invalid"}]}[prop]
		check(p.load_map(copy)!="","reject "+prop)
	var blocked := fresh()
	blocked.plan.closed[Vector2i(6,7)] = true
	simulate(blocked)
	check(blocked.battle.outcome=="blocked" and blocked.headline.contains("closed"),"unexpected blocked connection explained")
	var lost := fresh()
	lost.nav.doors[lost.here] = []
	simulate(lost)
	check(lost.battle.outcome=="blocked" and lost.headline.contains("No known route"),"no frontier feedback")

func fog() -> void:
	var traces := []
	for hidden in [1,3]:
		var p := FloorPlan.new()
		var data: Dictionary = p.source.data.duplicate(true)
		data.missions.missions[0].goal = hidden
		data.missions.missions[0].signs = []
		data.missions.missions[0].encounters = {}
		p.source = JSON.new()
		p.source.data = data
		var run := fresh(0,1,{},p)
		simulate(run)
		check(run.battle.outcome=="success","unknown goal eventually found")
		traces.append(run.nav.trace.slice(0,3))
	check(traces[0]==traces[1] and traces[0][2].ties==2,"hidden goal cannot affect first fork")
	var observed := fresh()
	var alternatives := observed.plan.observe(2)
	var nav := RouteKnowledge.new(8,"test")
	nav.observe(2,"Junction",Vector2.ZERO,alternatives,false)
	check(nav.choose(2,true,1,0.4,1).next==3 and nav.choose(2,true,1,0.8,1).next==1,"balanced considers health")
	check(nav.choose(2,true,1,0.8,2).next==3,"risk tolerance")
	alternatives[0].hint = "objective"
	nav.observe(2,"Junction",Vector2.ZERO,alternatives,false)
	check(nav.choose(2,false,0,1.0,1).next==1,"revealed objective sign changes priority")

func runs() -> void:
	var direct := fresh()
	var b := direct.battle
	var tank := b.tank
	var inside := true
	var first_hp := 0.0
	var second_hp := 0.0
	for i in 14000:
		if direct.finished: break
		direct.step()
		if direct.phase=="combat":
			if b.enemy.id=="ember" and second_hp==0: second_hp = tank.hp
			for u: Fighter in b.units.values():
				if u.hp>0 and not b.bounds.has_point(u.position): inside = false
		elif direct.phase=="travel":
			for u in b.party:
				var offset := u.position-direct.origin
				if absf(offset.dot(direct.heading.orthogonal()))+direct.plan.actor_radius>direct.plan.passages[direct.here][direct.toward]/2: inside=false
		elif direct.phase=="regroup" and first_hp==0: first_hp = tank.hp
	check(inside,"actor clearance and combat bounds")
	check(tank==b.tank and second_hp==first_hp and first_hp<tank.max_hp(),"same health carried between encounters")
	check(direct.route==[6,7,2,3] and b.outcome=="success","direct path")
	check(direct.nav.trace[1].why.contains("objective sign"),"follow weigh house sign")
	check(direct.cleared.size()==2 and direct.items.size()==1 and direct.items[0].dex==2,"encounters and reward")
	for member in b.party:
		check(member.progress.level==2 and member.progress.character_xp==10 and member.progress.points==6,"shared completion XP "+member.id)
	check(tank.progress.skill("shield")>=2 and tank.learned.is_empty(),"natural shield reveal without purchase")
	var clock := b.ms
	simulate(direct,5)
	direct.finish("success","again")
	check(b.ms==clock and direct.items.size()==1 and tank.progress.character_xp==10,"settlement once")
	var memory := {}
	var detour := fresh(2,1,memory)
	simulate(detour)
	check(detour.route==[6,7,2,1,2,3] and detour.items.size()==2,"archive and backtrack")
	check(detour.combat_ms==direct.combat_ms and detour.battle.ms>direct.battle.ms,"exclude travel from combat seconds")
	check(detour.nav.trace[3].why.contains("Backtrack"),"backtrack reason")
	var replay := fresh(2,1,memory)
	check(replay.nav.chart.size()==5 and replay.nav.visited.size()==1 and replay.opened.is_empty() and not replay.recovered and not replay.nav.exit_seen,"fresh observations with chart memory")
	replay.settings.collect = false
	simulate(replay)
	check(replay.items.size()==1 and replay.route==detour.route,"collect independent of generation and exploration")
	check(RouteKnowledge.new(1,"other",memory).chart.is_empty(),"layout-scoped geography")
	print("Objective ",clock," ms · Thorough ",detour.battle.ms," ms · combat ",direct.combat_ms," ms")

func outcomes() -> void:
	var run := fresh()
	run.request_exit()
	simulate(run)
	check(run.battle.outcome=="withdrawal" and run.route.back()==3 and not run.recovered and run.items.is_empty(),"withdrawal via exit only")
	check(run.battle.tank.progress.character_xp==70,"no completion award")
	run = fresh(2)
	while run.items.is_empty() and run.battle.ms<100000 and not run.finished: run.step()
	run.finish("abandonment","abandoned")
	check(run.items.is_empty() and run.battle.tank.progress.character_xp==70,"abandonment removes chest not XP")
	run = fresh()
	simulate(run,1000)
	for actor in run.battle.party: actor.hp = 0
	run.step()
	check(run.battle.outcome=="wipe" and run.finished,"wipe stops run")
	run = fresh()
	var b := run.battle
	b.tank.hp = 20
	simulate(run,180)
	check(b.tank.hp>20 and not b.units.healer.progress.earned.has("light_magic") and b.threat.values.tank==0 and b.threat.values.healer==0,"safe room recovery no practice or threat")

func press(ui,k: int) -> void:
	var event := InputEventJoypadButton.new()
	event.pressed = true
	event.button_index = k as JoyButton
	ui._input(event)

func play(fps: int) -> Array:
	var ui = SCENE.instantiate()
	ui.book.file = ""
	root.add_child(ui)
	ui.set_process(false)
	press(ui,JOY_BUTTON_START)
	ui._process(2)
	press(ui,JOY_BUTTON_START)
	ui._process(5)
	check(ui.fight.ms==2000 and ui.page=="pause","travel pause")
	press(ui,JOY_BUTTON_DPAD_DOWN)
	press(ui,JOY_BUTTON_A)
	press(ui,JOY_BUTTON_DPAD_LEFT)
	check(ui.page=="tactics" and ui.book.options.strategy==2,"strategy mid run")
	press(ui,JOY_BUTTON_START)
	for i in 120*fps:
		ui._process(1.0/fps)
		if ui.expedition.finished: break
	check(ui.page=="results" and ui.expedition.items.size()==2,"controller extraction")
	check(is_equal_approx(ui.totals.tank[0]+ui.totals.healer[0]+ui.totals.damage[0],410.0),"damage across fights")
	ui.rebuild()
	var trace: Array = ui.fight.events.duplicate(true)
	press(ui,JOY_BUTTON_A)
	check(ui.staged and ui.fight.ms==0 and ui.expedition.nav.chart.size()==5,"fresh replay with map")
	ui.free()
	return trace

func mission_pause() -> void:
	var ui = SCENE.instantiate()
	ui.book.file = ""
	ui.book.options.mission_mark = 2
	root.add_child(ui)
	ui.set_process(false)
	press(ui,JOY_BUTTON_START)
	ui._process(44)
	check(ui.fight.hazard.active and ui.fight.paused and ui.page=="pause","mission alert uses pause queue")
	var t: int = ui.combat_time()
	press(ui,JOY_BUTTON_A)
	press(ui,JOY_BUTTON_A)
	press(ui,JOY_BUTTON_A)
	for i in 4: press(ui,JOY_BUTTON_DPAD_LEFT)
	press(ui,JOY_BUTTON_A)
	check(ui.fight.orders.has("tank") and ui.combat_time()==t,"queue in second encounter")
	press(ui,JOY_BUTTON_START)
	ui._process(1.4)
	check(ui.fight.orders.is_empty() and ui.fight.tank.position.distance_to(ui.fight.hazard.center)>3,"mission move delivered")
	ui._process(90)
	check(ui.expedition.finished and ui.fight.outcome=="success","complete after manual intervention")
	ui.free()

func render_transitions() -> void:
	# Previously only simulation and isolated layout samples were tested. Render
	# every stage change, including the frame immediately after a hostile dies.
	var ui = SCENE.instantiate()
	ui.book.file = ""
	root.add_child(ui)
	ui.set_process(false)
	ui.pointer.active = true
	ui.start()
	var previous := ""
	var regrouped := 0
	for i in 1800:
		ui._process(0.05)
		var stage: String = ui.expedition.phase
		if stage != previous:
			previous = stage
			var d := RoomInk.new(ui)
			d.trace = true
			d.font = ui.get_theme_default_font()
			ui.rebuild()
			var run: Expedition = ui.expedition
			var chart := run.nav.chart.duplicate(true)
			var doors := run.nav.doors.duplicate(true)
			if ui.on_map(): ui.travel_view.paint(ui,d)
			else: ui.field.paint(ui,d)
			ui.hud.paint(ui,d)
			if stage=="regroup":
				regrouped += 1
				check(not chart.has(run.here),"unexplored room immediately after encounter "+str(run.here))
				check(d.svg.contains(run.plan.rooms[run.here].title),"cleared room visible before survey "+str(run.here))
				check(run.nav.chart==chart and run.nav.doors==doors,"renderer leaves discoveries unchanged")
		if ui.fight.paused: ui.start()
		if ui.expedition.finished: break
	check(regrouped==2 and ui.fight.outcome=="success","draw through both encounter transitions and extraction")
	ui.free()

func test() -> void:
	mission_pause()
	render_transitions()
	fixtures()
	fog()
	runs()
	outcomes()
	check(play(30)==play(120),"same trace at 30 and 120 FPS")
	print("%d traversal checks, %d failures" % [checks,failures])
	quit(int(failures>0))

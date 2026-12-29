extends SceneTree
const A = JOY_BUTTON_A
const B = JOY_BUTTON_B
const START = JOY_BUTTON_START
const MENU = JOY_BUTTON_BACK
const DOWN = JOY_BUTTON_DPAD_DOWN
const UP = JOY_BUTTON_DPAD_UP
const LEFT = JOY_BUTTON_DPAD_LEFT
const RIGHT = JOY_BUTTON_DPAD_RIGHT
var ui
var checks := 0
var failures := 0

func _init() -> void:
	call_deferred("run")

func check(ok: bool,label: String) -> void:
	checks += 1
	if not ok:
		failures += 1
		print("FAIL ",label)

func keys(sequence: Array) -> void:
	for k in sequence:
		var event := InputEventJoypadButton.new()
		event.pressed = true
		event.button_index = k
		ui._input(event)
		ui.rebuild()

func pick(title: String) -> void:
	ui.rebuild()
	for i in ui.rows.size():
		if ui.rows[ui.cursor].caption == title:
			keys([A])
			return
		keys([DOWN])
	check(false,"missing "+title+" on "+ui.page)

func count_events(kind: String,target := "") -> int:
	var n := 0
	for e in ui.fight.events:
		if e.event == kind and (target == "" or e.get("target") == target): n += 1
	return n

func rescue(tall: bool) -> Array:
	if tall:
		ui.healer_sprite = ImageTexture.create_from_image(Image.create(45,126,false,Image.FORMAT_RGBA8))
		ui.panel_color = Color.BLUE
	ui.restart(true,true)
	var b: Battle = ui.fight
	var h: Fighter = b.units.healer
	var p: RoomMiniature = ui.field.pieces.healer
	check(p.position == ui.field.project(h.position),"ground pivot")
	if tall:
		check(p.sprite.position.y == -126 and p.plate_height>=134,"replacement clears head")
	keys([START])
	ui._process(3.4)
	check(ui.page=="pause" and b.ms==3000 and b.paused,"auto pause once at exact tick")
	check(b.hazard.active and h.position.distance_to(b.hazard.center)<3,"healer in blast")
	check(h.cast != null and h.cast.id=="mending_light","cast in progress")
	var mana := h.mana
	var gcd := h.gcd_until
	var before := h.position
	var anchor := b.hazard.center
	keys([DOWN,A,A,A,LEFT,LEFT,B])
	check(ui.page=="command" and b.orders.is_empty(),"revise draft")
	keys([A,LEFT,LEFT,A])
	check(b.orders.healer.size()==1 and ui.page=="queue","commit move")
	keys([DOWN,A,A,UP])
	check(ui.page=="point" and ui.selected==b.units.tank,"second incomplete order")
	ui._process(30)
	check(h.cast and b.ms==3000 and b.orders.healer.size()==1,"no effect while paused")
	keys([START])
	ui._process(0.01)
	check(not h.cast and h.free_mana()==mana and gcd==h.gcd_until and gcd>b.ms,"reservation released and GCD preserved")
	check(h.position!=before and count_events("interrupted")==1 and count_events("heal")==0 and not h.progress.earned.has("light_magic"),"no heal or XP for cancellation")
	ui._process(0.7)
	check(b.orders.is_empty() and h.position.is_equal_approx(before+Vector2(-2,0)),"completed only confirmed move")
	check(b.hazard.center==anchor and h.position.distance_to(anchor)>3,"static mark escaped")
	ui._process(1.29)
	check(count_events("blast")==1 and count_events("fire","healer")==0,"escaped fire")
	check(count_events("casting")>1,"healer returns to routine")
	ui.book.options.mark = 0
	ui._process(28)
	check(b.outcome=="victory" and ui.page=="results" and count_events("heal")>0,"rescue victory")
	check(ui.totals.healer[1]>0 and ui.totals.healer[2]>ui.totals.healer[1],"effective healing and threat")
	print("Rescue ",b.ms," ms, healer HP ",h.hp,", healing ",ui.totals.healer[1])
	ui.healer_sprite = null
	ui.book.options.mark = 2
	return b.events

func hands_off() -> void:
	ui.restart(true,true)
	ui.book.options.mark = 0
	keys([START])
	ui._process(30)
	check(ui.fight.outcome=="victory" and count_events("fire","healer")==1,"hands off")
	for e in ui.fight.events:
		if e.event=="fire": check(not e.rolls.has("dodge"),"area bypasses dodge")
	print("Hands off ",ui.fight.ms," ms, healer HP ",ui.fight.units.healer.hp,", healing ",ui.totals.healer[1])
	ui.restart(true,false)
	keys([START])
	ui._process(30)
	check(ui.fight.outcome=="victory" and count_events("blast")>0,"full health")
	ui.restart(false)
	keys([START])
	ui._process(30)
	check(ui.fight.ms==14000 and ui.fight.outcome=="victory" and count_events("mark")==0,"brute unchanged")
	ui.book.options.mark = 2

func controls() -> void:
	ui.restart(true,true)
	var b: Battle = ui.fight
	keys([RIGHT])
	check(ui.selected==b.tank and ui.highlighted==b.enemy,"highlight separate")
	keys([JOY_BUTTON_X])
	check(ui.page=="inspect" and ui.inspected==b.enemy,"enemy inspection")
	keys([B,JOY_BUTTON_RIGHT_SHOULDER])
	ui._process(1)
	check(ui.selected==b.units.healer and ui.field.camera.distance_to(ui.selected.position)<0.01,"follow")
	keys([START,MENU])
	ui._process(0.2)
	check(b.ms==200 and ui.page=="menu","live menu preserves clock")
	keys([START,A,A])
	pick("Mending Light")
	keys([DOWN,JOY_BUTTON_X])
	check(ui.inspected==b.units.healer and ui.selected==b.units.healer,"inspect aimed target")
	keys([B,DOWN,A])
	check(b.orders.tank[0].target=="damage" and ui.selected==b.units.healer,"target independent")
	keys([A])
	pick("Hold position")
	check(b.orders.tank.size()==1 and b.orders.tank[0].action=="hold","replace")
	keys([A,A])
	check(b.orders.is_empty(),"remove")
	keys([A])
	pick("Retreat")
	keys([B,B,MENU])
	pick("Display and alerts")
	keys([RIGHT,DOWN,A,B])
	check(b.paused and ui.book.options.labels==0 and not ui.book.options.meter,"paused menu options")
	keys([START])
	ui._process(2)
	check(b.tank.holding and b.orders.is_empty(),"retreat holds")
	ui.book = Playbook.new()
	ui.book.file = ""

func orders() -> void:
	ui.restart(false)
	var b: Battle = ui.fight
	var h: Fighter = b.units.healer
	var heal := {"action":"mending_light","target":"tank"}
	check(not TacticalOrders.submit(b,h,{"action":"taunt","target":"brute"}),"unlearned rejected")
	check(not TacticalOrders.submit(b,h,{"action":"mending_light","target":"brute"}),"wrong side")
	h.mana = 0
	b.cfg.mana_per_wis = 0.0 # Force a resource wait longer than the order lifetime.
	ui.book.options.expired = 2
	for entry in [heal,{"action":"hold"},{"action":"attack","target":"brute"}]:
		check(TacticalOrders.submit(b,h,entry),"append")
	check(not TacticalOrders.submit(b,h,heal),"queue cap")
	keys([START])
	ui._process(7)
	check(b.paused and b.ms==5010 and count_events("expired")==1 and h.holding,"resource expiry and next order")
	keys([START])
	ui._process(0.1)
	check(not b.paused and not h.holding and h.auto_enabled,"resume next attack")
	ui.restart(false)
	b = ui.fight
	h = b.units.healer
	h.cooldowns.mending_light = 6200
	TacticalOrders.submit(b,h,heal)
	keys([START])
	ui._process(6.21)
	check(h.cast and h.manual_cast and count_events("expired")==0,"cooldown survives resource timeout")
	ui.restart(false)
	b = ui.fight
	h = b.units.healer
	TacticalOrders.submit(b,h,heal)
	b.tank.hp = 0
	keys([START])
	ui._process(0.1)
	check(b.orders.is_empty() and count_events("expired")==1,"invalid patient expires")
	ui.book.options.expired = 0

func rules() -> void:
	ui.restart(true,true)
	keys([START])
	ui._process(3)
	var b: Battle = ui.fight
	var actor := b.tank
	keys([B,JOY_BUTTON_Y,A])
	check(ui.page=="rules","sheet shortcut")
	pick("Settings")
	keys([A,DOWN,A,B])
	check(ui.book.options.hide and not ui.book.options.allow,"picker settings")
	pick("+   Add directive")
	keys([A])
	check(not ui.rows.any(func(r): return r.caption=="Taunt"),"hidden")
	keys([B,B])
	pick("Settings")
	keys([A,B])
	pick("+   Add directive")
	keys([A])
	pick("Taunt")
	check(ui.page=="actions","visible disabled")
	pick("Mending Light")
	pick("Target")
	pick("Self")
	pick("Condition")
	pick("Type")
	pick("All")
	pick("+   Add clause")
	pick("Type")
	pick("Any")
	pick("+   Add clause")
	pick("Type")
	pick("Mana At Least")
	keys([DOWN,RIGHT,RIGHT,B,B,B])
	check(ui.page=="rule" and ui.editor.draft.condition.all[1].any[1].mana_at_least==17,"nested edit")
	pick("Type")
	check(actor.rules.size()==3,"draft isolated")
	pick("Apply changes")
	check(actor.rules.size()==4 and actor.rules[3].interrupt and actor.rules[3].target=="self" and b.paused and b.ms==3000,"paused commit")
	keys([A])
	pick("Duplicate")
	keys([A])
	pick("Move up")
	keys([A])
	pick("Enabled")
	pick("Apply changes")
	check(actor.rules.size()==5 and not actor.rules[3].enabled and actor.rules[4].enabled,"independent duplicate")
	keys([A])
	pick("Delete directive")
	check(actor.rules.size()==4,"delete")
	pick("Presets")
	pick("Save new preset")
	pick("Load Tank")
	check(actor.rules.size()==3,"restore default")
	pick("Presets")
	pick("Plan 01")
	pick("Apply to Tank")
	check(actor.rules.size()==4 and ui.base.party[0].preset.size()==3,"load preset isolation")
	var path := "user://room-test-%s.json" % Time.get_ticks_usec()
	ui.book.file = path
	ui.book.write()
	ui.book.write()
	var fresh := Playbook.new()
	fresh.file = path
	fresh.read(ui.base)
	check(fresh.presets.size()==1 and fresh.edits.tank.size()==4 and not fresh.options.allow,"disk roundtrip")
	DirAccess.remove_absolute(path)
	ui.book.file = ""
	keys([START])
	ui._process(0.2)
	check(not b.paused and b.ms==3200,"resume edited tactics")
	ui.restart(true,true)
	check(ui.fight.tank.rules.size()==4,"replay edits")

func edge_cases() -> void:
	ui.restart(true,true)
	keys([START])
	ui._process(3)
	var b: Battle = ui.fight
	var h: Fighter = b.units.healer
	keys([DOWN,A,A,A,LEFT,A,A,A,START])
	ui._process(1.2)
	check(count_events("heal")==1 and count_events("interrupted")==0,"remove before resuming preserves cast")
	ui.restart(false)
	b = ui.fight
	var tank := b.tank
	tank.auto_enabled = false
	tank.rules.clear()
	TacticalOrders.submit(b,tank,{"action":"attack","target":"brute"})
	keys([START])
	ui._process(1.42)
	check(b.threat.values.tank>0,"manual attack works without attack rule")
	ui.restart(false)
	b = ui.fight
	h = b.units.healer
	h.position = Vector2(-16,0)
	TacticalOrders.submit(b,h,{"action":"mending_light","target":"tank"})
	keys([START])
	ui._process(0.75)
	check(h.manual_cast and h.position.distance_to(b.tank.position)<=12.001,"approach to ability range")
	ui.restart(false)
	b = ui.fight
	keys([START])
	ui._process(11.3)
	keys([START,B,JOY_BUTTON_Y])
	pick("Taunt")
	check(ui.page=="purchase" and b.tank.progress.points==3,"purchase confirmation")
	keys([DOWN,A])
	check(b.tank.learned.has("taunt") and b.tank.progress.points==2,"buy after shield threshold")
	var test := ui.base.duplicate_deep(Resource.DEEP_DUPLICATE_ALL) as EncounterSpec
	var ruleset: Array[TacticalRule] = []
	for i in 11:
		var r := TacticalRule.new()
		r.id = "candidate_%d" % i
		r.action = "attack"
		if i<10: r.condition = {"hp_below":1}
		ruleset.append(r)
	test.party[0].preset = ruleset
	b = Battle.new(test,1)
	check(b.tank.auto_enabled,"eleventh eligible by default")
	test.tuning.directive_limit = 10
	b = Battle.new(test,1)
	check(not b.tank.auto_enabled and b.tank.rules.size()==11,"limit retains list")
	var bad := Playbook.pack(ruleset)
	bad[0].condition = {"all":[]}
	check(not Playbook.valid(bad,test),"malformed preset rejected")

func run() -> void:
	ui = load("res://room/room.tscn").instantiate()
	ui.book.file = ""
	root.add_child(ui)
	ui.set_process(false)
	var first := rescue(false)
	check(first==rescue(true),"sprite and panel swap preserves full trace")
	hands_off()
	controls()
	orders()
	edge_cases()
	rules()
	print("%d room checks, %d failures" % [checks,failures])
	quit(int(failures>0))

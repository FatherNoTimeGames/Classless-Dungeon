extends Control

@export var launch_mission := false
@export var floor_plan: FloorPlan = FloorPlan.new()
var expedition: Expedition
var chart_memory := {}
var travel_view := ExpeditionView.new()
@export var base: EncounterSpec = preload("res://content/brute.tres")
@export var caster: UnitProfile = preload("res://content/ember.tres")
@export var combat_seed := 1
@export_range(0.1,1,0.01) var drill_health := 0.74
@export var drill_healer := Vector2(-2.35,-1.4)
@export var drill_tank := Vector2(-0.35,0.45)
@export var drill_damage := Vector2(0.6,2.6)
@export var panel_color := Color("131d26")
@export var healer_sprite: Texture2D
@export var healer_offset := Vector2.ZERO
@export var healer_plate_height := 80.0
var book := Playbook.new()
var fight: Battle
var ember := true
var drill := true
var staged := true
var elapsed := 0.0
var seen := 0
var combat_log: Array[String] = []
var totals := {}
var decisions := {}
var recent := {}
var low := {}
var selected: Fighter
var highlighted: Fighter
var inspected: Fighter
var page := ""
var heading := ""
var cursor := 0
var stack := []
var rows := []
var message := ""
var message_left := 0.0
var editor := RuleEditor.new(self)
var menus := RoomMenus.new(self)
var field := RoomField.new()
var hud := RoomHUD.new()
var pointer := RoomPointer.new()
var ink := RoomInk.new(self)
var overlay := Control.new()
var top := RoomInk.new(overlay)

func _ready() -> void:
	overlay.z_index = 1000
	overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(overlay)
	overlay.draw.connect(draw_overlay)
	ink.font = get_theme_default_font()
	top.font = ink.font
	book.read(base)
	pointer.active = DisplayServer.is_touchscreen_available() or OS.has_feature("mobile")
	if launch_mission: launch()
	else: restart(true,true)

func launch() -> void:
	var spec := base.duplicate_deep(Resource.DEEP_DUPLICATE_ALL) as EncounterSpec
	book.apply(spec)
	var profiles := {"Ironclad Brute":spec.enemy,"Ember Caster":caster}
	expedition = Expedition.new(floor_plan,spec,profiles,combat_seed,book.options,chart_memory)
	fight = expedition.battle
	drill = false
	reset_view()
	if expedition.finished:
		push("results")

func on_map() -> bool:
	return expedition != null and fight.peaceful

func combat_time() -> int:
	return expedition.combat_ms if expedition else fight.ms

func rate(member: Fighter,index: int) -> String:
	if combat_time()==0: return "—"
	return "%.1f" % (totals[member.id][index]*1000/combat_time())

func refresh_field() -> void:
	pointer.clear()
	if highlighted.enemy: highlighted = selected
	if inspected and inspected.enemy and page=="inspect": back()
	recent.clear()
	decisions.clear()
	if fight.enemy: ember = fight.enemy.id==caster.id
	field.setup(self)

func restart(use_ember: bool, practice := false) -> void:
	expedition = null
	drill = practice
	ember = use_ember
	var spec := base.duplicate_deep(Resource.DEEP_DUPLICATE_ALL) as EncounterSpec
	if ember:
		spec.enemy = caster
	if drill:
		spec.party[0].spawn = drill_tank
		spec.party[1].spawn = drill_healer
		spec.party[2].spawn = drill_damage
	book.apply(spec)
	fight = Battle.new(spec,combat_seed)
	if drill:
		fight.units.tank.hp *= drill_health
	reset_view()

func reset_view() -> void:
	pointer.clear()
	fight.paused = true
	staged = true
	seen = 0
	elapsed = 0
	message_left = 0
	decisions.clear()
	recent.clear()
	low.clear()
	combat_log.clear()
	for actor in fight.party:
		totals[actor.id] = [0.0,0.0,0.0]
	selected = fight.party[0]
	highlighted = selected
	close_pages()
	field.setup(self)
	consume()
	queue_redraw()

func label_for(u: Fighter) -> String:
	if u.enemy:
		return "Ember Caster" if u.id == caster.id else "Ironclad Brute"
	var n: String = {"tank":"Orin","damage":"Finn","healer":"Mira"}.get(u.id,u.id)
	return [n,u.id.capitalize(),n+" · "+u.id.capitalize()][book.options.labels]

func intent(u: Fighter) -> String:
	if u.hp <= 0: return "Downed"
	if u.cast: return "%s   %.1fs" % [u.cast.id.capitalize(),(u.cast_due-fight.ms)*0.001]
	if on_map():
		if fight.outcome: return "Level %d   ·   %d AP" % [u.progress.level,u.progress.points]
		if staged: return "Ready"
		return expedition.phase.capitalize()
	if u.enemy and fight.hazard.active: return "Marked Fire"
	if u.manual_swing: return "Attack target"
	if u.id in fight.orders: return "Order · "+fight.orders[u.id][0].action.capitalize()
	if u.holding: return "Holding position"
	if u.pending: return u.pending.id.capitalize()
	if u.auto_enabled: return "Attacking"
	return "Ready" if fight.engaged else "Awaiting pickup"

func target_label(key: String) -> String:
	return {"tank":"Main Tank","self":"Self","lowest":"Ally · lowest HP %","enemy":"Engaged enemy"}[key]

func action_help(a: CombatAbility) -> String:
	match a.behavior:
		"heal": return "%.0f Mana  ·  %.1f s cast  ·  %.0f m range" % [a.mana,a.cast_seconds,a.reach]
		"modifier": return "%.0f Stamina  ·  %.0f%% next swing damage" % [a.stamina,100*a.magnitude]
		"taunt": return "Take threat  ·  %.0f Stamina  ·  %.0f s cooldown" % [a.stamina,a.cooldown]
		"bulwark": return "Block reduces damage by %.0f extra points." % a.magnitude
	return "Approach and attack with the equipped weapon."

func notice(value: String) -> void:
	message = value
	message_left = 3.0

func consume() -> void:
	while seen < fight.events.size():
		var e: Dictionary = fight.events[seen]
		seen += 1
		var actor: Fighter = fight.units.get(e.actor)
		var who := label_for(actor) if actor else ""
		if not actor and e.actor: who = "Ember Caster" if ember else "Ironclad Brute"
		var target: Fighter = fight.units.get(e.get("target",""))
		var victim := label_for(target) if target else ""
		if not target and e.get("target",""): victim = "Ember Caster" if ember else "Ironclad Brute"
		var line := ""
		match e.event:
			"route": line = e.text
			"decision":
				if e.rule:
					decisions[e.actor] = e
					for rule in actor.rules:
						if rule.id == e.rule:
							line = "%s · %s → %s · %s" % [who,e.rule.capitalize(),e.action.capitalize(),RuleEditor.describe(rule.condition)]
				for id in e.skipped:
					if e.skipped[id] in ["resource","range","unlearned","disabled"]:
						combat_log.append("%05.2f   %s · %s skipped · %s" % [e.ms*0.001,who,id.capitalize(),e.skipped[id]])
			"strike","fire","heal":
				if actor and not actor.enemy and not e.get("travel",false):
					totals[e.actor][int(e.event == "heal")] += e.amount
					totals[e.actor][2] += e.threat
				if target: recent[target.id] = e
				line = "%s → %s   %s %.1f" % [who,victim,e.get("result","heal"),e.amount]
			"aggro": line = who+" targets "+victim
			"mark": line = "Marked Fire on "+victim+"  ·  Move clear"
			"blast": line = "Marked Fire hit %d" % e.hits
			"down": line = who+" down"
			"expired","interrupted": line = "%s · %s %s · %s" % [who,e.action.capitalize(),e.event,e.reason]
			"casting","ordered","taunt": line = who+" · "+e.get("action","taunt").capitalize()+" "+victim
			"practice":
				if e.level > e.previous: line = "%s · %s level %d" % [who,e.skill.capitalize(),e.level]
			"victory","wipe": line = "%s · %.0f XP each" % [e.event.capitalize(),e.party_xp_each]
		if line:
			combat_log.append("%05.2f   %s" % [e.ms*0.001,line])
			if e.event in ["mark","expired","down"]: alert(e.event,line)
	for u in fight.party:
		var below := u.free_mana() < 0.2*u.max_mana()
		if below and not low.get(u.id,false): alert("mana",label_for(u)+" low Mana")
		low[u.id] = below

func alert(key: String, line: String) -> void:
	if expedition and key=="mark": key = "mission_mark"
	if expedition and (expedition.finished or (key=="down" and fight.peaceful)): return
	if book.options[key] > 0: notice(line)
	if book.options[key] == 2:
		fight.paused = true
		if not page: push("pause")

func _process(delta: float) -> void:
	pointer.tick(self,delta)
	message_left -= delta
	if not fight.paused and not fight.outcome:
		elapsed += delta*1000.0
		while elapsed >= Battle.STEP and not fight.paused and not fight.outcome:
			if expedition:
				var previous := fight.peaceful
				expedition.step()
				if previous != fight.peaceful: refresh_field()
			else: fight.step()
			elapsed -= Battle.STEP
			consume()
		if fight.outcome:
			close_pages()
			push("results")
	field.update_camera(self,delta)
	queue_redraw()

func _draw() -> void:
	rebuild()
	if on_map(): travel_view.paint(self,ink)
	else: field.paint(self,ink)
	overlay.queue_redraw()

func draw_overlay() -> void:
	hud.paint(self,top)

func row(caption: String,value: String,cb: Callable,hint := "",disabled := false,adjust := Callable()) -> void:
	rows.append({"caption":caption,"value":value,"cb":cb,"hint":hint,"disabled":disabled,"adjust":adjust})

func rebuild() -> void:
	rows.clear()
	if page: menus.build(page)
	cursor = clampi(cursor,0,maxi(0,rows.size()-1))

func cycle_row(title: String,key: String,values: Array) -> void:
	var adjust := cycle.bind(key,values.size())
	row(title,values[int(book.options[key])],cycle.bind(1,key,values.size()),"Left / right to change",false,adjust)

func toggle_row(title: String,key: String) -> void:
	cycle_row(title,key,["Off","On"])

func cycle(delta: int,key: String,count: int) -> void:
	var v = book.options[key]
	var i := posmod(int(v)+delta,count)
	if v is bool: book.options[key] = bool(i)
	else: book.options[key] = i
	if expedition:
		fight.record("setting","",{"key":key,"value":book.options[key]})
	book.write()

func push(next: String) -> void:
	hud.scroll_top = -1
	stack.append([page,cursor])
	page = next
	cursor = 0

func back() -> void:
	if stack.is_empty(): return
	hud.scroll_top = -1
	if page == "condition" and editor.path.size(): editor.path.pop_back()
	var old: Array = stack.pop_back()
	page = old[0]
	cursor = old[1]

func close_pages() -> void:
	hud.scroll_top = -1
	stack.clear()
	page = ""
	cursor = 0
	editor.path.clear()

func edit(member: Fighter) -> void:
	editor.member = member
	push("rules")

func inspect(unit: Fighter) -> void:
	inspected = unit
	push("inspect")

func start() -> void:
	if fight.outcome: return
	staged = false
	fight.paused = not fight.paused
	close_pages()
	message_left = 0
	if fight.paused: push("pause")

func _input(event: InputEvent) -> void:
	RoomInput.handle(self,event)

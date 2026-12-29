extends SceneTree

const ROOM = preload("res://room/room.tscn")
const MISSION = preload("res://expedition/mission.tscn")
var ui
var checks := 0
var failures := 0

func _init() -> void:
	call_deferred("test")

func check(ok: bool,label: String) -> void:
	checks += 1
	if not ok:
		failures += 1
		print("FAIL ", label)

func fixture(scene: PackedScene) -> void:
	if ui: ui.free()
	ui = scene.instantiate()
	ui.book.file = ""
	root.add_child(ui)
	ui.set_process(false)
	ui.pointer.active = true
	draw()

func draw() -> void:
	ui.rebuild()
	ui.field.update_camera(ui,0)
	var d := RoomInk.new(ui)
	d.trace = true
	d.font = ui.get_theme_default_font()
	if ui.on_map(): ui.travel_view.paint(ui,d)
	ui.hud.paint(ui,d)

func finger(p: Vector2,pressed: bool,index := 0,cancelled := false) -> void:
	var e := InputEventScreenTouch.new()
	e.index = index
	e.position = p
	e.pressed = pressed
	e.canceled = cancelled
	# Use the same input dispatcher as the running scene.
	ui._input(e)
	draw()

func motion(p: Vector2,index := 0) -> void:
	var e := InputEventScreenDrag.new()
	e.index = index
	e.position = p
	ui._input(e)
	draw()

func tap(p: Vector2) -> void:
	finger(p,true)
	finger(p,false)

func button(key: String) -> void:
	for entry in ui.pointer.button_defs(ui):
		if entry[0]==key:
			tap(entry[2].get_center())
			return
	check(false,"missing touch button "+key)

func choose(label: String) -> void:
	draw()
	for i in ui.hud.zones:
		if ui.rows[i].caption==label:
			var rect: Rect2 = ui.hud.zones[i]
			tap(rect.position+Vector2(30,rect.size.y/2))
			return
	check(false,"missing touch row "+label+" in "+ui.page)

func quick_controls() -> void:
	fixture(MISSION)
	check(ui.on_map() and ui.staged,"launch mission")
	button("menu")
	choose("Party Tactics")
	check(ui.page=="tactics" and ui.fight.ms==0,"menu preserves clock")
	var zone: Rect2 = ui.hud.zones[0]
	tap(Vector2(zone.end.x-15,zone.get_center().y))
	check(ui.book.options.strategy==1,"touch increment")
	tap(Vector2(zone.end.x-65,zone.get_center().y))
	check(ui.book.options.strategy==0,"touch decrement")
	button("back")
	button("menu")
	button("pause")
	ui._process(2)
	draw()
	check(ui.fight.ms==2000 and not ui.fight.paused,"begin")
	button("pause")
	ui._process(5)
	check(ui.fight.ms==2000 and ui.fight.paused and ui.page=="pause","touch pause freezes travel")
	button("back")
	var portrait: Rect2 = ui.hud.portraits.healer
	tap(portrait.get_center())
	check(ui.selected==ui.fight.units.healer and ui.page=="","tap portrait selects")
	tap(portrait.get_center())
	check(ui.page=="inspect" and ui.inspected==ui.selected,"second tap inspects")
	button("back")
	button("sheet")
	check(ui.page=="sheet","sheet shortcut")
	button("pause")
	ui._process(100)
	draw()
	check(ui.fight.outcome=="success" and ui.page=="results","touch-only mission complete")

func combat_gestures() -> void:
	fixture(ROOM)
	button("pause")
	ui._process(3.0)
	draw()
	check(ui.fight.paused and ui.page=="pause","auto-pause in touch mode")
	choose(ui.label_for(ui.fight.units.healer))
	choose("+   Add order")
	choose("Move to")
	check(ui.page=="point","point targeting")
	var h: Fighter = ui.fight.units.healer
	var destination := h.position+Vector2(-2,0)
	var screen: Vector2 = ui.field.project(destination)
	tap(screen)
	check(ui.fight.orders.is_empty() and ui.menus.point.distance_to(destination)<0.001,"tap previews only")
	var alternate := destination+Vector2(-0.2,0)
	var next: Vector2 = ui.field.project(alternate)
	finger(screen,true)
	motion(next)
	finger(next,false)
	check(ui.menus.point.distance_to(alternate)<0.001 and ui.fight.orders.is_empty(),"drag updates preview only")
	button("confirm")
	check(ui.page=="queue" and ui.fight.orders.healer.size()==1,"explicit queue confirm")
	check(not ui.field.manual_camera and not ui.field.aim_locked,"point preview preserves camera follow after confirmation")
	choose("+   Add order")
	choose("Mending Light")
	check(ui.page=="aim","target aim")
	var tank: Fighter = ui.fight.tank
	tap(ui.hud.plates[tank.id].get_center())
	check(ui.menus.targets[ui.menus.target_index]==tank and ui.fight.orders.healer.size()==1,"target tap does not confirm")
	button("next")
	check(ui.menus.targets[ui.menus.target_index]!=tank,"target cycle")
	button("back")
	button("back")
	button("pause")
	ui._process(7)
	draw()
	check(ui.fight.outcome=="victory" and h.hp>84.24,"touch rescue completes")
	fixture(ROOM)
	var before: Vector2 = ui.field.camera
	finger(Vector2(310,310),true)
	motion(Vector2(390,340))
	finger(Vector2(390,340),false)
	check(ui.field.manual_camera and before.distance_to(ui.field.camera)>0.5,"pan unlocks follow")
	var prev: Vector2 = ui.field.scale
	finger(Vector2(250,300),true)
	finger(Vector2(350,300),true,1)
	motion(Vector2(420,300),1)
	finger(Vector2(420,300),false,1)
	finger(Vector2(250,300),false)
	check(ui.field.scale.x>prev.x and ui.page=="" and ui.fight.paused,"pinch zoom without tap")
	button("center")
	check(not ui.field.manual_camera,"recenter restores follow")
	draw()
	var enemy: Fighter = ui.fight.enemy
	var label: Rect2 = ui.hud.plates[enemy.id]
	finger(label.get_center(),true)
	ui.pointer.tick(ui,0.6)
	finger(label.get_center(),false)
	check(ui.page=="inspect" and ui.inspected==enemy,"hold nameplate inspects")
	button("back")
	var press := InputEventJoypadButton.new()
	press.pressed = true
	press.button_index = JOY_BUTTON_RIGHT_SHOULDER
	ui._input(press)
	draw()
	check(not ui.pointer.active and ui.selected==ui.fight.units.healer,"controller switches prompts and selects")

func cancellation() -> void:
	fixture(ROOM)
	var initial_position: Vector2 = Vector2(930,776)
	finger(initial_position,true)
	finger(Vector2(1160,776),false)
	check(ui.staged and ui.page=="","release on different button does not activate")
	finger(initial_position,true)
	finger(Vector2(1160,776),true,1)
	finger(initial_position,false)
	finger(Vector2(1160,776),false,1)
	check(ui.staged and ui.page=="","multitouch on menu is cancelled")
	button("pause")
	finger(Vector2(330,320),true)
	ui._process(3)
	draw()
	finger(Vector2(330,320),false)
	check(ui.fight.paused and ui.page=="pause" and ui.fight.orders.is_empty(),"auto-pause invalidates held gesture")
	fixture(MISSION)
	ui.book.options.mission_mark = 2
	button("pause")
	ui._process(44)
	draw()
	check(ui.page=="pause" and ui.fight.bounds.has_area(),"mission arena pause")
	choose(ui.label_for(ui.fight.tank))
	choose("+   Add order")
	choose("Move to")
	ui.menus.point = ui.fight.bounds.end+Vector2(2,2)
	draw()
	button("confirm")
	check(ui.page=="point" and ui.fight.orders.is_empty(),"off-floor point rejects confirmation")
	button("back")
	check(ui.page=="command" and ui.fight.orders.is_empty(),"back drops draft")

func editing() -> void:
	fixture(ROOM)
	button("sheet")
	choose("Tactical Directives")
	var first: String = ui.editor.member.rules[0].id
	var third: String = ui.editor.member.rules[2].id
	var grip: Rect2 = ui.hud.zones[0]
	var end: Rect2 = ui.hud.zones[2]
	finger(Vector2(grip.end.x-18,grip.get_center().y),true)
	motion(end.get_center())
	finger(end.get_center(),false)
	check(ui.editor.member.rules[2].id==first and ui.editor.member.rules[1].id==third and ui.page=="rules","reorder stable IDs")
	var initial := Playbook.pack(ui.editor.member.rules)
	grip = ui.hud.zones[0]
	finger(Vector2(grip.end.x-18,grip.get_center().y),true)
	motion(Vector2(400,400))
	finger(Vector2(400,400),false)
	check(Playbook.pack(ui.editor.member.rules)==initial,"drop outside cancels")
	var rect: Rect2 = ui.hud.zones[0]
	finger(rect.get_center(),true)
	ui.pointer.tick(ui,0.7)
	finger(rect.get_center(),false)
	check(ui.page=="rules" and ui.cursor==0,"hold displays detail without activation")
	tap(rect.get_center())
	check(ui.page=="rule","tap rule opens editor")
	choose("Condition")
	choose("Type")
	choose("All")
	choose("+   Add clause")
	check(ui.page=="condition" and ui.editor.path.size()==1,"nested condition touch navigation")
	button("back")
	button("back")
	choose("Apply changes")
	check(ui.page=="rules" and ui.editor.member.rules[0].condition.has("all"),"nested rule commit")
	button("menu")
	choose("Display and alerts")
	var old_cursor: int = ui.cursor
	var panel: Rect2 = ui.hud.zones[4]
	finger(panel.get_center(),true)
	motion(panel.get_center()-Vector2(0,260))
	finger(panel.get_center()-Vector2(0,260),false)
	check(ui.page=="options" and ui.cursor>old_cursor,"swipe list, no activation")
	ui.cursor = ui.rows.size()-1
	draw()
	var last: Rect2 = ui.hud.zones[ui.cursor]
	tap(Vector2(last.end.x-15,last.get_center().y))
	check(ui.book.options.ui_scale==2 and ui.hud.row_stride(ui)==62,"large UI setting")
	check(ui.hud.zones.size()<=8,"large UI preserves scroll")
	var current_cursor: int = ui.cursor
	finger(ui.hud.zones[current_cursor].get_center(),true)
	finger(ui.hud.zones[current_cursor].get_center(),false,0,true)
	check(ui.book.options.ui_scale==2,"cancelled touch no action")
	var m := InputEventMouseButton.new()
	m.button_index = MOUSE_BUTTON_WHEEL_UP
	m.pressed = true
	m.position = Vector2(930,390)
	ui._input(m)
	check(ui.cursor<current_cursor,"desktop wheel scroll")

func test() -> void:
	quick_controls()
	combat_gestures()
	cancellation()
	editing()
	if ui: ui.free()
	print("%d touch checks, %d failures" % [checks,failures])
	quit(int(failures>0))

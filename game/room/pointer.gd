class_name RoomPointer
extends RefCounted

## All pointer positions are in logical viewport coordinates. Draw and hit regions
## share the same layout. Pointer gestures never step the combat simulation.
const DRAG_DISTANCE := 12.0
const LONG_PRESS := 0.55
const FIELD := Rect2(0,62,1280,575)
const GOLD := Color("f5ce87")
const WHITE := Color("eaf2ef")
var active := false
var fingers := {}
var primary := -2
var start_at := Vector2.ZERO
var last := Vector2.ZERO
var page_at_start := ""
var fight_at_start: Battle
var mode := ""
var age := 0.0
var moved := false
var scroll_left := 0.0
var row_at_start := -1
var rule_id := ""
var rule_owner: Fighter
var drop_index := -1
var last_unit: Fighter
var long_fired := false

func clear() -> void:
	fingers.clear()
	mode = ""
	primary = -2
	rule_id = ""
	rule_owner = null
	drop_index = -1
	last_unit = null
	fight_at_start = null

func valid(ui) -> bool:
	return ui.fight == fight_at_start and ui.page == page_at_start

func button_defs(ui) -> Array:
	var b: Battle = ui.fight
	var result := []
	var label := "Begin" if ui.staged else ("Resume" if b.paused else "Pause")
	if ui.page:
		result.append(["back","Back",Rect2(16,753,130,46)])
	if not ui.on_map():
		result.append(["center","Recenter",Rect2(156,753,154,46)])
	if ui.page == "aim":
		result.append(["prev","‹ Target",Rect2(320,753,134,46)])
		result.append(["next","Target ›",Rect2(464,753,134,46)])
	elif not ui.page:
		result.append(["sheet","Sheet",Rect2(320,753,134,46)])
		result.append(["inspect","Inspect",Rect2(464,753,134,46)])
		if ui.book.options.meter or ui.on_map():
			result.append(["stats","Performance",Rect2(608,753,166,46)])
	elif ui.page == "point":
		result.append(["confirm","Queue move",Rect2(320,753,180,46)])
	if not b.outcome:
		result.append(["pause",label,Rect2(874,753,180,46)])
	result.append(["menu","Menu",Rect2(1064,753,200,46)])
	return result

func paint(ui,d: RoomInk) -> void:
	if not active: return
	d.box(0,752,1280,48,Color("0c141d"))
	for item in button_defs(ui):
		var rect: Rect2 = item[2]
		var emphasis: bool = item[0] == "pause"
		d.box(rect.position.x,rect.position.y,rect.size.x,rect.size.y,Color("ebc587") if emphasis else Color("263743"))
		d.text(rect.position.x+3,rect.position.y+29,item[1],Color("0c141d") if emphasis else WHITE,19,rect.size.x-6,1)

func button_at(ui,p: Vector2) -> String:
	for item in button_defs(ui):
		if item[2].has_point(p): return item[0]
	return ""

func invoke(ui,key: String) -> void:
	match key:
		"pause": RoomInput.press(ui,JOY_BUTTON_START)
		"menu": RoomInput.press(ui,JOY_BUTTON_BACK)
		"back": RoomInput.press(ui,JOY_BUTTON_B)
		"center": ui.field.recenter()
		"sheet": ui.menus.player_sheet(ui.selected)
		"inspect": ui.inspect(ui.highlighted)
		"stats": ui.push("performance")
		"prev": RoomInput.press(ui,JOY_BUTTON_LEFT_SHOULDER)
		"next": RoomInput.press(ui,JOY_BUTTON_RIGHT_SHOULDER)
		"confirm": RoomInput.press(ui,JOY_BUTTON_A)

func row_at(ui,p: Vector2) -> int:
	if ui.hud.drawn_page != ui.page or ui.hud.drawn_battle != ui.fight: return -1
	for i in ui.hud.zones:
		if ui.hud.zones[i].has_point(p): return i
	return -1

func over_panel(ui,p: Vector2) -> bool:
	if not ui.page: return false
	if ui.page in ["point","aim"]: return Rect2(366,570,548,173).has_point(p)
	return Rect2(789,75,474,669).has_point(p)

func ground(ui,p: Vector2) -> void:
	ui.field.aim_locked = true
	ui.menus.point = ui.field.unproject(p)

func unit_at(ui,p: Vector2) -> Fighter:
	if ui.hud.drawn_page != ui.page or ui.hud.drawn_battle != ui.fight: return null
	if ui.page not in ["","aim"]: return null
	if ui.page != "aim":
		for id in ui.hud.portraits:
			if ui.hud.portraits[id].has_point(p): return ui.fight.units.get(id)
	if ui.on_map(): return null
	# Nameplates are easier touch targets than the bodies of crowded melee units.
	for id in ui.hud.plates:
		if ui.hud.plates[id].has_point(p): return ui.fight.units.get(id)
	var closest: Fighter
	var best := 54.0
	for id in ui.field.pieces:
		var piece: RoomMiniature = ui.field.pieces[id]
		if not piece.visible: continue
		var dist := p.distance_to(piece.position-Vector2(0,30))
		if dist<best:
			best = dist
			closest = piece.actor
	return closest

func select_unit(ui,u: Fighter,inspect_now := false) -> void:
	if ui.page == "aim":
		var i: int = ui.menus.targets.find(u)
		if i>=0:
			ui.menus.target_index = i
			if inspect_now: ui.inspect(u)
		return
	var again := last_unit == u
	ui.highlighted = u
	if not u.enemy:
		ui.selected = u
		ui.field.recenter()
	if inspect_now or again:
		ui.inspect(u)
		last_unit = null
	else: last_unit = u

func down(ui,index: int,p: Vector2) -> void:
	active = true
	fingers[index] = p
	if fingers.size()>1:
		if mode in ["field","point","pinch"] and fingers.size()==2 and FIELD.has_point(p) and not over_panel(ui,p):
			mode = "pinch"
			moved = true
			ui.field.manual_camera = true
		else: mode = "cancelled"
		return
	primary = index
	start_at = p
	last = p
	page_at_start = ui.page
	fight_at_start = ui.fight
	age = 0
	moved = false
	long_fired = false
	scroll_left = 0
	row_at_start = row_at(ui,p)
	rule_id = ""
	rule_owner = null
	drop_index = -1
	var button := button_at(ui,p)
	if button:
		mode = "button"
	elif over_panel(ui,p):
		mode = "list"
		if ui.page=="rules" and row_at_start>=0 and row_at_start<ui.editor.member.rules.size():
			var rect: Rect2 = ui.hud.zones[row_at_start]
			if p.x>=rect.end.x-45:
				mode = "reorder"
				rule_owner = ui.editor.member
				rule_id = rule_owner.rules[row_at_start].id
				drop_index = row_at_start
	elif ui.page == "point" and FIELD.has_point(p) and not ui.on_map():
		mode = "point"
	elif not ui.on_map() and FIELD.has_point(p):
		mode = "field"
	else: mode = "tap"

func drag(ui,index: int,p: Vector2) -> void:
	if not fingers.has(index): return
	var prior: Vector2 = fingers[index]
	fingers[index] = p
	if not valid(ui) or long_fired:
		mode = "cancelled"
		return
	if mode=="pinch" and fingers.size()==2:
		var other: Vector2
		for k in fingers:
			if k!=index: other = fingers[k]
		var old_distance := prior.distance_to(other)
		if old_distance>8:
			ui.field.zoom_at((p+other)/2,(prior+other)/2,p.distance_to(other)/old_distance)
		return
	if index!=primary: return
	var delta := p-last
	last = p
	if p.distance_to(start_at)>=DRAG_DISTANCE: moved = true
	if not moved: return
	match mode:
		"list":
			scroll_left -= delta.y
			var stride: float = ui.hud.row_stride(ui)
			if absf(scroll_left)>=stride:
				var count := int(scroll_left/stride)
				scroll_left -= count*stride
				scroll(ui,count)
		"reorder":
			var i := row_at(ui,p)
			if i>=0: drop_index = clampi(i,0,rule_owner.rules.size()-1)
		"point": ground(ui,p)
		"field":
			ui.field.pan(delta if prior.distance_to(start_at)>=DRAG_DISTANCE else p-start_at)

func scroll(ui,count: int) -> void:
	ui.rebuild()
	if ui.page in ["point","aim"] or ui.rows.is_empty(): return
	var capacity: int = ui.hud.visible_rows(ui)
	var top: int = ui.hud.scroll_top if ui.hud.scroll_top>=0 else ui.hud.first_visible
	ui.hud.scroll_top = clampi(top+count,0,maxi(0,ui.rows.size()-capacity))
	ui.cursor = clampi(ui.cursor,ui.hud.scroll_top,mini(ui.rows.size()-1,ui.hud.scroll_top+capacity-1))

func tick(ui,delta: float) -> void:
	if fingers.size()!=1 or primary==-2 or not valid(ui): return
	age += delta
	if mode=="reorder" and moved and age>=0.18:
		var direction := -1 if last.y<155 else (1 if last.y>ui.hud.list_bottom(ui)-15 else 0)
		if direction:
			age = 0
			scroll(ui,direction)
			drop_index = clampi(ui.cursor,0,rule_owner.rules.size()-1)
	elif age>=LONG_PRESS and not moved and not long_fired:
		if mode=="list" and row_at_start>=0:
			ui.rebuild()
			ui.cursor = clampi(row_at_start,0,maxi(0,ui.rows.size()-1))
			long_fired = true
			# Selection reveals the existing row's detail without executing it.
		elif mode in ["tap","field"]:
			var u := unit_at(ui,start_at)
			if u:
				long_fired = true
				select_unit(ui,u,true)

func up(ui,index: int,p: Vector2,cancelled := false) -> void:
	if not fingers.has(index): return
	fingers.erase(index)
	if cancelled: mode = "cancelled"
	if fingers.size(): return
	if cancelled or not valid(ui) or long_fired:
		clear()
		return
	if index==primary and p.distance_to(start_at)>=DRAG_DISTANCE: moved = true
	match mode:
		"button":
			var key := button_at(ui,p)
			if not moved and key!="" and key==button_at(ui,start_at): invoke(ui,key)
		"list":
			if not moved:
				var i := row_at(ui,p)
				if i==row_at_start and i>=0:
					ui.rebuild()
					if i<ui.rows.size():
						ui.cursor = i
						var row: Dictionary = ui.rows[i]
						if not row.disabled:
							var rect: Rect2 = ui.hud.zones[i]
							if row.adjust.is_valid() and p.x>=rect.end.x-80:
								row.adjust.call(-1 if p.x<rect.end.x-40 else 1)
							else: RoomInput.press(ui,JOY_BUTTON_A)
		"reorder":
			if moved and over_panel(ui,p) and drop_index>=0 and ui.editor.member==rule_owner:
				var hovered := row_at(ui,p)
				if hovered>=0: drop_index = clampi(hovered,0,rule_owner.rules.size()-1)
				ui.editor.move_id(rule_id,drop_index)
		"point":
			if FIELD.has_point(p) and not over_panel(ui,p): ground(ui,p)
		"field","tap":
			if not moved:
				var u := unit_at(ui,p)
				if u: select_unit(ui,u)
				elif not ui.page and not ui.on_map() and ui.book.options.meter and Rect2(1050,76,210,142).has_point(p): ui.push("performance")
	var previous := last_unit if mode in ["field","tap"] and not moved else null
	clear()
	last_unit = previous

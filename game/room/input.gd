class_name RoomInput
extends RefCounted

const KEYS = {KEY_UP:JOY_BUTTON_DPAD_UP,KEY_DOWN:JOY_BUTTON_DPAD_DOWN,
	KEY_LEFT:JOY_BUTTON_DPAD_LEFT,KEY_RIGHT:JOY_BUTTON_DPAD_RIGHT,
	KEY_SPACE:JOY_BUTTON_START,KEY_TAB:JOY_BUTTON_BACK,KEY_ENTER:JOY_BUTTON_A,
	KEY_ESCAPE:JOY_BUTTON_B,KEY_X:JOY_BUTTON_X,KEY_Y:JOY_BUTTON_Y,
	KEY_Q:JOY_BUTTON_LEFT_SHOULDER,KEY_E:JOY_BUTTON_RIGHT_SHOULDER}
const DIR = {JOY_BUTTON_DPAD_LEFT:Vector2.LEFT,JOY_BUTTON_DPAD_RIGHT:Vector2.RIGHT,
	JOY_BUTTON_DPAD_UP:Vector2.UP,JOY_BUTTON_DPAD_DOWN:Vector2.DOWN}

static func handle(ui,event: InputEvent) -> void:
	var pointer: RoomPointer = ui.pointer
	if event is InputEventScreenTouch:
		if event.pressed: pointer.down(ui,event.index,event.position)
		else: pointer.up(ui,event.index,event.position,event.canceled)
	elif event is InputEventScreenDrag:
		pointer.drag(ui,event.index,event.position)
	elif event is InputEventMouseButton:
		if event.device == InputEvent.DEVICE_ID_EMULATION: return
		if event.button_index==MOUSE_BUTTON_LEFT:
			if event.pressed: pointer.down(ui,-1,event.position)
			else: pointer.up(ui,-1,event.position)
		elif event.pressed and event.button_index in [MOUSE_BUTTON_WHEEL_UP,MOUSE_BUTTON_WHEEL_DOWN]:
			pointer.active = true
			var sign_value := -1 if event.button_index==MOUSE_BUTTON_WHEEL_UP else 1
			if pointer.over_panel(ui,event.position): pointer.scroll(ui,sign_value*2)
			elif not ui.on_map(): ui.field.zoom_at(event.position,event.position,1.15 if sign_value<0 else 1.0/1.15)
	elif event is InputEventMouseMotion:
		if event.device == InputEvent.DEVICE_ID_EMULATION: return
		pointer.drag(ui,-1,event.position)
	else:
		if not event.is_pressed(): return
		var button := -1
		if event is InputEventJoypadButton: button = event.button_index
		elif event is InputEventKey:
			button = KEYS.get(event.keycode,-1)
			if event.echo and button not in DIR: return
		if button<0: return
		pointer.clear()
		pointer.active = false
		ui.hud.scroll_top = -1
		ui.field.recenter()
		ui.rebuild()
		press(ui,button)
	ui.get_viewport().set_input_as_handled()
	ui.queue_redraw()

static func press(ui,k: int) -> void:
	var b: Battle = ui.fight
	var m: RoomMenus = ui.menus
	var dir: Vector2 = DIR.get(k,Vector2.ZERO)
	var bump := int(k==JOY_BUTTON_RIGHT_SHOULDER)-int(k==JOY_BUTTON_LEFT_SHOULDER)
	match k:
		JOY_BUTTON_START: ui.start()
		JOY_BUTTON_BACK:
			if ui.page == "menu": ui.back()
			else:
				ui.close_pages()
				ui.push("menu")
		JOY_BUTTON_B: ui.back()
		JOY_BUTTON_X:
			if ui.page == "aim": ui.inspect(m.targets[m.target_index])
			elif not ui.page: ui.inspect(ui.highlighted)
		JOY_BUTTON_Y:
			if not ui.page: m.player_sheet(ui.selected)
		JOY_BUTTON_A:
			if not ui.page:
				if b.outcome: ui.push("results")
				elif ui.highlighted.enemy: ui.inspect(ui.highlighted)
				elif ui.selected != ui.highlighted: ui.selected = ui.highlighted
				elif ui.staged: ui.start()
				elif b.paused: ui.push("pause")
				else: ui.start()
			elif ui.rows.size():
				var r: Dictionary = ui.rows[ui.cursor]
				if not r.disabled and r.cb.is_valid(): r.cb.call()
		_:
			if ui.page == "point":
				if bump:
					m.snap_index = posmod(m.snap_index+bump,b.units.size())
					m.point = b.units.values()[m.snap_index].position
				else:
					m.point = (m.point+dir).clamp(Vector2(-10,-5),Vector2(7,5))
			elif ui.page == "aim":
				m.target_index = posmod(m.target_index+int(dir.x+dir.y)+bump,m.targets.size())
			elif ui.page:
				if ui.rows.is_empty(): return
				ui.cursor = posmod(ui.cursor+int(dir.y),ui.rows.size())
				var r: Dictionary = ui.rows[ui.cursor]
				if dir.x and r.adjust.is_valid(): r.adjust.call(int(dir.x))
			elif bump:
				ui.selected = b.party[posmod(b.party.find(ui.selected)+bump,b.party.size())]
				ui.highlighted = ui.selected
			elif dir != Vector2.ZERO:
				var origin: Vector2 = ui.highlighted.position
				var score := INF
				for u: Fighter in b.units.values():
					var offset := u.position-origin
					var alignment := dir.dot(offset.normalized())
					if alignment > 0.01 and offset.length()/alignment < score:
						score = offset.length()/alignment
						ui.highlighted = u

extends SceneTree
## Optional vector layout trace. No GPU, controller or display required.
func _init() -> void:
	call_deferred("preview")

func preview() -> void:
	var ui = load("res://room/room.tscn").instantiate()
	ui.book.file = ""
	root.add_child(ui)
	ui.set_process(false)
	snapshot(ui,"ready")
	ui.start()
	ui._process(3)
	snapshot(ui,"pause")
	ui.menus.queue_for(ui.fight.units.healer)
	ui.menus.begin(-1)
	ui.menus.ground()
	ui.menus.point.x -= 2
	snapshot(ui,"move")
	ui.close_pages()
	ui.edit(ui.fight.units.healer)
	snapshot(ui,"rules")
	ui.book.options.strategy = 2
	ui.launch()
	snapshot(ui,"departure")
	ui.start()
	ui._process(26)
	snapshot(ui,"sign")
	ui._process(13)
	snapshot(ui,"caster")
	ui._process(11)
	snapshot(ui,"fork")
	ui._process(45)
	snapshot(ui,"extraction")
	ui.pointer.active = true
	ui.book.options.ui_scale = 2
	ui.restart(true,true)
	snapshot(ui,"touch_ready")
	ui.start()
	ui._process(3)
	snapshot(ui,"touch_pause")
	ui.menus.queue_for(ui.fight.units.healer)
	ui.menus.begin(-1)
	ui.menus.ground()
	ui.menus.point.x -= 2
	snapshot(ui,"touch_move")
	ui.close_pages()
	ui.edit(ui.fight.units.healer)
	snapshot(ui,"touch_rules")
	ui.launch()
	snapshot(ui,"touch_departure")
	quit()

func snapshot(ui,tag: String) -> void:
	var d := RoomInk.new(ui)
	d.trace = true
	d.font = ui.get_theme_default_font()
	ui.rebuild()
	ui.field.update_camera(ui,0)
	if ui.on_map(): ui.travel_view.paint(ui,d)
	else: ui.field.paint(ui,d)
	for piece in ui.field.pieces.values():
		d.offset = piece.position
		piece.sketch(d)
	d.offset = Vector2.ZERO
	ui.hud.paint(ui,d)
	var path := OS.get_temp_dir().path_join("bellworks-"+tag+".svg")
	var file := FileAccess.open(path,FileAccess.WRITE)
	file.store_string('<svg xmlns="http://www.w3.org/2000/svg" width="1280" height="800" font-family="DejaVu Sans">'+d.svg+'</svg>')
	print(path)

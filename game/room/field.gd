class_name RoomField
extends RefCounted

var pieces := {}
var camera := Vector2.ZERO
var origin := Vector2.ZERO
var scale := Vector2(74,57)
var manual_camera := false
var aim_locked := false
const GOLD := Color("f6cd81")
const GREEN := Color("87e3c8")
const RED := Color("ff815c")

func setup(ui) -> void:
	recenter()
	for p in pieces.values():
		p.visible = false
		p.queue_free()
	pieces.clear()
	if ui.on_map(): return
	for u: Fighter in ui.fight.units.values():
		var piece := RoomMiniature.new()
		if u.id == "healer": piece.setup(u,ui.healer_sprite,ui.healer_offset,ui.healer_plate_height)
		else: piece.setup(u)
		pieces[u.id] = piece
		ui.add_child(piece)
	camera = ui.selected.position
	update_camera(ui,0)

func project(p: Vector2) -> Vector2:
	return origin+(p-camera)*scale

func unproject(p: Vector2) -> Vector2:
	return camera+(p-origin)/scale

func recenter() -> void:
	manual_camera = false
	aim_locked = false

func pan(delta: Vector2) -> void:
	manual_camera = true
	camera = (camera-delta/scale).clamp(Vector2(-20,-15),Vector2(20,15))

func zoom_at(position: Vector2,previous: Vector2,factor: float) -> void:
	if not is_finite(factor) or factor<=0: return
	manual_camera = true
	var anchor := unproject(previous)
	var multiplier := clampf(factor,maxf(36.0/scale.x,27.0/scale.y),minf(145.0/scale.x,110.0/scale.y))
	scale *= multiplier
	camera = (anchor-(position-origin)/scale).clamp(Vector2(-20,-15),Vector2(20,15))

func fit_camera(ui,delta: float) -> void:
	var sidebar: bool = ui.page != "" and ui.page not in ["aim","point"]
	var goal: Vector2 = ui.selected.position
	camera = camera.lerp(goal,1-exp(-9*delta))
	var l := 0.0
	var r := 0.0
	var t := 0.0
	var b := 0.0
	for unit: Fighter in ui.fight.units.values():
		var p := unit.position-camera
		l = minf(l,p.x)
		r = maxf(r,p.x)
		t = minf(t,p.y)
		b = maxf(b,p.y)
	var points: Array[Vector2] = []
	if ui.page == "point": points.append(ui.menus.point)
	for queue: Array in ui.fight.orders.values():
		for order in queue:
			if order.has("point"): points.append(order.point)
	for dest in points:
		l = minf(l,dest.x-camera.x)
		r = maxf(r,dest.x-camera.x)
		t = minf(t,dest.y-camera.y)
		b = maxf(b,dest.y-camera.y)
	var right := 679.0 if sidebar else 1160.0
	var bottom := 554.0 if ui.page in ["point","aim"] else 634.0
	scale.x = minf(83,(right-103)/maxf(1,r-l))
	scale.y = minf(64,(bottom-245)/maxf(1,b-t))
	origin = Vector2(clampf(428 if sidebar else 655,103-l*scale.x,right-r*scale.x),
		clampf(422,245-t*scale.y,bottom-b*scale.y))
func update_camera(ui,delta: float) -> void:
	if ui.on_map(): return
	if ui.page != "point": aim_locked = false
	if not manual_camera and not aim_locked: fit_camera(ui,delta)
	for unit: Fighter in ui.fight.units.values():
		var piece: RoomMiniature = pieces[unit.id]
		piece.position = project(unit.position)
		piece.scale = Vector2.ONE * (clampf(scale.x/83.0,0.6,1.7) if manual_camera else 1.0)
		piece.visible = unit.hp > 0
		piece.z_index = clampi(int(piece.position.y),1,900)

func floor_tiles(d: RoomInk) -> void:
	d.box(0,0,1280,800,Color("111820"))
	var shift := (origin-camera*scale).posmodv(Vector2(172,124))
	for j in range(-3,13):
		for i in range(-3,16):
			var x := i*86+shift.x+posmod(j,2)*43
			var y := j*62+shift.y
			var tone := posmod(i*7-j*3+i*j,5)*0.007
			d.box(x,y,84,60,Color(0.133+tone,0.171+tone,0.196+tone))
			d.box(x+1,y+1,82,1,Color("38434a"))
			d.box(x+1,y+58,82,2,Color("19232a"))
	for y in [93,702]:
		d.box(0,y-32,1280,64,Color("151d24"))
		for i in 16:
			d.box(i*84+1,y-29,81,49,Color("303b44"))
			d.box(i*84+4,y-26,75,4,Color("424c53"))
		d.box(0,y+22,1280,2,Color("736045"))
		for x in [326,953]:
			for i in range(7,0,-1): d.oval(Vector2(x,y),Vector2(18,15)*i,Color("ffa75008"))
			d.box(x-9,y-7,18,30,Color("181b1d"))
			d.poly([Vector2(x-7,y),Vector2(x+3,y-22),Vector2(x+7,y),Vector2(x,y+5)],GOLD)
	for x in [27,1252]:
		d.box(x-24,125,48,548,Color("121b22"))
		for i in 7: d.box(x-22,129+i*78,44,75,Color("303b42"))
	var pivot := project(Vector2.ZERO)
	for r in [3.55,3.65,4.35]:
		d.oval(pivot,scale*r,Color("baa57c42"),1.5)
	for i in 24:
		var p := Vector2.from_angle(TAU*i/24)*scale
		d.line(pivot+p*3.68,pivot+p*(4.3 if i%3 == 0 else 3.95),Color("baa57c66"),2)

func paint(ui,d: RoomInk) -> void:
	floor_tiles(d)
	var b: Battle = ui.fight
	var h := b.hazard
	var opt: Dictionary = ui.book.options
	if h.active:
		var p := project(h.center)
		var radius := scale*h.radius
		d.oval(p,radius,Color("d341254a"))
		d.oval(p,radius,RED,3)
		d.oval(p,radius*(1-(h.due-b.ms)/(1000*b.enemy.data.area_tell)),Color("ffbd90"),2)
		for i in 24:
			var v := Vector2.from_angle(i*TAU/24)*radius
			d.line(p+v*0.94,p+v,RED,3)
	for u: Fighter in b.units.values():
		var p := project(u.position)
		d.oval(p,Vector2(36,13),Color("04080a88"))
		if u.hp <= 0: continue
		var c := RED if u.enemy else (GOLD if u == ui.selected else GREEN)
		d.oval(p,Vector2(33,12),c,3.0 if u == ui.selected else 1.5)
		var focus: Fighter = ui.menus.targets[ui.menus.target_index] if ui.page == "aim" else ui.highlighted
		if u == focus and ui.page in ["","aim"]:
			d.poly([p+Vector2(-7,26),p+Vector2(7,26),p+Vector2(0,17)],GOLD)
		if not u.enemy and u != ui.selected and not (b.paused and opt.scope): continue
		var target: Fighter = b.units.get(u.patient) if u.cast else (b.threat.target if u.enemy else b.enemy)
		if opt.lines and target and (u.cast or u.auto_enabled) and not (u.enemy and h.active):
			var end := project(target.position)
			var v := p.direction_to(end)
			if p.distance_to(end) > 50:
				d.line(p+v*20,end-v*26,Color(c,0.6),2)
				d.line(end-v*34+v.orthogonal()*5,end-v*26,c,2)
				d.line(end-v*34-v.orthogonal()*5,end-v*26,c,2)
				if opt.paths and not u.cast and not u.holding and u.id not in b.orders and u.position.distance_to(target.position)>u.data.weapon.reach+0.01:
					d.line(p,p.lerp(end,1-u.data.weapon.reach/u.position.distance_to(target.position)),c,4)
		var q: Array = b.orders.get(u.id,[])
		for i in q.size():
			var order: Dictionary = q[i]
			if order.has("point"):
				var end := project(order.point)
				if opt.paths: d.line(p,end,GREEN,2)
				if opt.numbers: marker(d,end,str(i+1),GREEN)
				p = end
			elif opt.lines and order.has("target"):
				d.line(p,project(b.units[order.target].position),GOLD,1.5)
	if ui.page == "point":
		var dest := project(ui.menus.point)
		d.line(project(ui.menus.actor.position),dest,GOLD,2)
		marker(d,dest,"+",GOLD)

func marker(d: RoomInk,p: Vector2,s: String,c: Color) -> void:
	d.oval(p,Vector2(15,15),Color("111922"))
	d.oval(p,Vector2(15,15),c,2)
	d.text(p.x-14,p.y+6,s,c,18,28,1)

class_name RoomHUD
extends RefCounted

const GOLD := Color("f5ce87")
const ICE := Color("eaf2ef")
const MUTED := Color("abbcc7")
const DARK := Color("0c141d")
const MINT := Color("78d7bd")
const RED := Color("ff956e")
const WHITE_BUTTON := Color("eaf2ef")
const BLUE := Color("7eb2e3")
var zones := {}
var drawn_page := ""
var drawn_battle: Battle
var scroll_top := -1
var first_visible := 0
var portraits := {}
var plates := {}
var placed: Array[Rect2] = []

func plate(ui,d: RoomInk,u: Fighter) -> void:
	var piece: RoomMiniature = ui.field.pieces[u.id]
	var p := piece.position
	if not Rect2(-50,10,1380,704).has_point(p): return
	var color := RED if u.enemy else (GOLD if u == ui.selected else ICE)
	var multiplier: float = [0.92,1.0,1.16][ui.book.options.ui_scale]
	var plate_w := 154*multiplier
	var plate_h := 42*multiplier
	var head := piece.plate_height*piece.scale.y
	var rect := Rect2(p.x-plate_w/2,p.y-head-plate_h,plate_w,plate_h)
	var forbidden: Array[Rect2] = placed.duplicate()
	for other: RoomMiniature in ui.field.pieces.values():
		if other.visible: forbidden.append(Rect2(other.position-Vector2(31,other.plate_height*other.scale.y-5),Vector2(66,other.plate_height*other.scale.y+18)))
	if not ui.page and ui.book.options.meter: forbidden.append(Rect2(1040,66,230,160))
	var edge := 778 if ui.page and ui.page not in ["point","aim"] else 1270
	var anchor := rect.position
	for shift in [Vector2.ZERO,Vector2(0,-48),Vector2(122,42),Vector2(-122,42),Vector2(122,92),Vector2(-122,92),Vector2(0,152)]:
		var candidate := Rect2(anchor+shift,rect.size)
		if candidate.position.y<146 or candidate.position.x<6 or candidate.end.x>edge or candidate.end.y>651: continue
		if not forbidden.any(func(other): return candidate.grow(2).intersects(other)):
			rect = candidate
			break
	if rect.position != anchor:
		d.line(rect.get_center(),p+Vector2(0,-38),Color(color,0.45))
	placed.append(rect)
	plates[u.id] = rect
	var x := rect.position.x
	var y := rect.position.y
	d.box(x,y,plate_w,plate_h,Color("0d161eea"))
	d.text(x+3,y+19*multiplier,ui.label_for(u),color,roundi(16*multiplier),plate_w-6,1)
	d.meter(x+6,y+24*multiplier,plate_w-12,6,u.hp/u.max_hp(),RED if u.enemy else MINT)
	if not u.enemy:
		d.meter(x+6,y+33*multiplier,plate_w/2-8,4,u.free_mana()/u.max_mana(),BLUE)
		d.meter(x+plate_w/2+2,y+33*multiplier,plate_w/2-8,4,u.free_stamina()/u.cfg.max_stamina,GOLD)
	if u.cast:
		d.meter(x,y+plate_h,plate_w,6,1-(u.cast_due-ui.fight.ms)/(1000*u.cast.cast_seconds),GOLD)
	if ui.book.options.icons and (u.enemy or u==ui.selected or (ui.fight.paused and ui.book.options.scope)):
		var icon := "+" if u.cast else ("!" if u.enemy else ("II" if u.holding else ("S" if u.pending else "A")))
		if u.cast or u.holding or u.auto_enabled or u.pending:
			d.oval(p+Vector2(-33,-49),Vector2(13,13),DARK)
			d.text(p.x-46,p.y-43,icon,color,16,26,1)
	if u.id in ui.recent:
		var e: Dictionary = ui.recent[u.id]
		var age: int = ui.fight.ms-e.ms
		if age < 600:
			var s := ("+" if e.event=="heal" else "−")+str(roundi(e.amount))
			if e.amount == 0: s = e.result.capitalize()
			d.text(p.x+28,p.y-10-age*0.05,s,MINT if e.event=="heal" else GOLD,19,90)

func meter(ui,d: RoomInk) -> void:
	var b: Battle = ui.fight
	var m: int = ui.book.options.metric
	d.box(1050,76,210,142,Color("101922f0"))
	d.text(1064,103,["DPS","HPS","TPS"][m],GOLD,17)
	d.text(1122,103,"Details  ›",ICE,16,124,2)
	for i in b.party.size():
		var u := b.party[i]
		var y := 133+31*i
		d.text(1064,y,ui.label_for(u),MUTED,16,135)
		d.text(1198,y,ui.rate(u,m),ICE,16,48,2)

func strip(ui,d: RoomInk,sidebar: bool) -> void:
	var b: Battle = ui.fight
	var width := 251 if sidebar else 410
	var fs := int([15,17,19][ui.book.options.ui_scale])
	for i in b.party.size():
		var u := b.party[i]
		var x := 18+i*(width+7)
		var bright: bool = u == ui.selected
		portraits[u.id] = Rect2(x,657,width,88)
		d.box(x,657,width,88,ui.panel_color if not bright else Color("293943"))
		d.box(x,657,width,3,GOLD if bright else Color("465969"))
		d.text(x+13,684,ui.label_for(u),GOLD if bright else ICE,fs,width-110)
		d.text(x+width-97,684,"%.0f / %.0f" % [u.hp,u.max_hp()],ICE,fs-1,84,2)
		d.meter(x+13,693,width-26,7,u.hp/u.max_hp(),MINT)
		d.text(x+13,728,ui.intent(u),MUTED,fs-1,width-26 if sidebar else 205)
		if not sidebar:
			d.text(x+214,728,"MP %d" % u.free_mana(),BLUE,16,83,2)
			d.text(x+297,728,"STA %d" % u.free_stamina(),GOLD,16,99,2)

func row_stride(ui) -> float:
	return float([46,50,62][ui.book.options.ui_scale])

func visible_rows(ui) -> int:
	return maxi(1,int(500/row_stride(ui)))

func list_bottom(ui) -> float:
	return 139+visible_rows(ui)*row_stride(ui)

func panel(ui,d: RoomInk,compact: bool) -> void:
	var x := 366 if compact else 789
	var y := 570 if compact else 75
	var width := 548 if compact else 474
	var height := 173 if compact else 669
	var stride := 50.0 if compact else row_stride(ui)
	var font_size := 17 if compact else int([16,17,20][ui.book.options.ui_scale])
	d.box(x-5,y-5,width+10,height+10,Color("080e1588"))
	d.box(x,y,width,height,ui.panel_color)
	d.box(x,y,width,3,GOLD)
	d.text(x+20,y+43,ui.heading,ICE,23,width-110)
	var n: int = ui.rows.size()
	if n == 0:
		d.text(x+20,y+100,"No entries yet",MUTED)
		return
	if not compact: d.text(x+width-96,y+42,"%d / %d" % [ui.cursor+1,n],MUTED,16,72,2)
	var capacity := 1 if compact else visible_rows(ui)
	var first := clampi(ui.cursor-floori(capacity/2.0),0,maxi(0,n-capacity))
	if not compact and ui.pointer.active and scroll_top>=0:
		first = clampi(scroll_top,0,maxi(0,n-capacity))
		if ui.cursor<first: first = ui.cursor
		elif ui.cursor>=first+capacity: first = ui.cursor-capacity+1
		scroll_top = first
	first_visible = first
	for i in range(first,mini(n,first+capacity)):
		var r: Dictionary = ui.rows[i]
		var top := y+64+(i-first)*stride
		var active: bool = i == ui.cursor
		var rect := Rect2(x+12,top,width-24,stride-4)
		zones[i] = rect
		var drop: bool = ui.pointer.active and ui.pointer.mode=="reorder" and ui.pointer.moved and ui.pointer.drop_index==i
		d.box(rect.position.x,rect.position.y,rect.size.x,rect.size.y,Color("87c8ae") if drop else (Color("ebc587") if active else Color("202e39")))
		var c := DARK if active or drop else (Color("879ba6") if r.disabled else ICE)
		var grip: bool = ui.pointer.active and ui.page=="rules" and i<ui.editor.member.rules.size()
		var adjust: bool = ui.pointer.active and r.adjust.is_valid() and not r.disabled
		var reserve := 45.0 if grip else (80.0 if adjust else 0.0)
		var right := 0.0
		var baseline := top+(stride-4)/2+font_size*0.35
		if r.value:
			right = minf((width-reserve)*0.54,d.font.get_string_size(r.value,HORIZONTAL_ALIGNMENT_LEFT,-1,font_size-1).x+14)
			d.text(rect.end.x-12-reserve-right,baseline,r.value,c if active or drop else MUTED,font_size-1,right,2)
		d.text(x+25,baseline,r.caption,c,font_size,width-52-right-reserve)
		if grip:
			for dy in [-6,0,6]: d.line(Vector2(rect.end.x-31,rect.get_center().y+dy),Vector2(rect.end.x-13,rect.get_center().y+dy),c,2)
		if adjust:
			for j in 2:
				var left := rect.end.x-80+j*40
				d.box(left,top+3,37,stride-10,Color("354753"))
				d.text(left,baseline,"−" if j==0 else "+",WHITE_BUTTON,20,37,1)
	if capacity<n and not compact:
		var rail := capacity*stride
		d.box(x+width-7,y+64,3,rail,Color("38505b"))
		d.box(x+width-7,y+64+rail*first/n,3,rail*capacity/n,GOLD)
	var row: Dictionary = ui.rows[ui.cursor]
	var hint: String = row.hint
	if hint == "":
		if ui.pointer.active: hint = "Tap a row to select. Hold for details." if row.cb.is_valid() else ""
		else: hint = "B   Back" if not row.cb.is_valid() else "A   Select     ·     B   Back"
	if ui.pointer.active:
		hint = hint.replace("Left / right to change","Tap − or + to change").replace("Left / right to adjust","Tap − or + to adjust")
	if ui.pointer.active and ui.page=="rules" and ui.cursor<ui.editor.member.rules.size():
		hint = "Drag the handle to reorder. "+hint
	var words := hint.split(" ")
	var lines := PackedStringArray()
	var line := ""
	for word in words:
		var next := word if line.is_empty() else line+" "+word
		if d.font.get_string_size(next,HORIZONTAL_ALIGNMENT_LEFT,-1,16).x > width-44 and line:
			lines.append(line)
			line = word
		else: line = next
	if line: lines.append(line)
	var limit := 2 if compact else 4
	for i in mini(lines.size(),limit):
		d.text(x+22,y+height-14-(mini(lines.size(),limit)-1-i)*19,lines[i],MUTED,16,width-44)

func paint(ui,d: RoomInk) -> void:
	drawn_page = ui.page
	drawn_battle = ui.fight
	zones.clear()
	placed.clear()
	portraits.clear()
	plates.clear()
	var b: Battle = ui.fight
	if ui.on_map():
		strip(ui,d,ui.page!="")
		if ui.page: panel(ui,d,false)
		ui.travel_view.footer(ui,d)
		ui.pointer.paint(ui,d)
		return
	var compact: bool = ui.page in ["point","aim"]
	var sidebar: bool = ui.page != "" and not compact
	d.box(0,0,1280,62,DARK)
	d.box(0,61,1280,1,Color("76664a"))
	d.text(24,38,"THE BELLWORKS",GOLD,19)
	d.text(217,38,"/    "+("Ledger Office" if ui.ember else "Weigh House"),ICE,19)
	var mode := "Rescue drill" if ui.drill else "Full health"
	if ui.expedition: mode = ui.expedition.plan.mission.name
	d.text(480,38,mode,MUTED,18,320,1)
	var state := "READY" if ui.staged else ("PAUSED" if b.paused else "LIVE")
	if b.outcome: state = b.outcome.to_upper()
	d.text(934,38,state,GOLD if b.paused else MINT,18,180,2)
	d.text(1120,38,"%05.2f s" % (b.ms*0.001),ICE,20,130,2)
	for unit: Fighter in b.units.values():
		if ui.field.pieces.has(unit.id): plate(ui,d,unit)
	var center := 395 if sidebar else 640
	var title := ""
	var subtitle := ""
	if b.hazard.active:
		title = "MARKED FIRE    /    %.2f s" % ((b.hazard.due-b.ms)*0.001)
		subtitle = "Move Mira beyond the ring" if ui.drill and ui.book.options.labels!=1 else "Clear the marked ground"
		if ui.page=="point":
			subtitle = "Inside blast" if ui.menus.point.distance_to(b.hazard.center)<=b.hazard.radius else "Outside blast"
	elif ui.staged:
		title = "Begin encounter" if ui.pointer.active else "Start  /  Space    ·    Begin encounter"
		subtitle = "Move the healer when the fire circle appears." if ui.drill else "Watch the party follow its Directives."
	elif ui.message_left>0: title = ui.message
	elif ui.book.options.explain:
		var choice: Dictionary = ui.decisions.get(ui.selected.id,{})
		if choice.get("rule",""):
			title = ui.label_for(ui.selected)+"    /    "+choice.rule.capitalize()+" → "+choice.action.capitalize()
	if ui.message_left>0 and not ui.message.begins_with("Marked Fire") and not compact:
		subtitle = ui.message
	if ui.book.warning: title = ui.book.warning
	if title:
		d.box(center-232,74,464,68 if subtitle else 41,Color("0c141def"))
		d.text(center-224,101,title,RED if b.hazard.active else GOLD,19,448,1)
		if subtitle: d.text(center-224,129,subtitle,ICE,16,448,1)
	if not ui.page and ui.book.options.meter: meter(ui,d)
	if not compact:
		if ui.combat_log.size(): d.text(24,642,ui.combat_log.back(),ICE,16,725)
		strip(ui,d,sidebar)
	if ui.page: panel(ui,d,compact)
	d.box(0,753,1280,47,DARK)
	var help := "D-pad  Highlight     A  Select     X  Inspect     Y  Sheet     LB / RB  Follow"
	if ui.page: help = "D-pad  Navigate     A  Confirm     B  Back"
	if compact: help = "D-pad  Aim     A  Queue     B  Back"
	d.text(24,783,help,ICE,17,750)
	d.text(765,783,"Start / Space  "+("Begin" if ui.staged else ("Resume" if b.paused else "Pause"))+"      Select / Tab  Menu",GOLD,17,490,2)
	ui.pointer.paint(ui,d)

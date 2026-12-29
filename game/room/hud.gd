class_name RoomHUD
extends RefCounted

const GOLD := Color("f5ce87")
const ICE := Color("eaf2ef")
const MUTED := Color("abbcc7")
const DARK := Color("0c141d")
const MINT := Color("78d7bd")
const RED := Color("ff956e")
const BLUE := Color("7eb2e3")
var zones := {}
var placed: Array[Rect2] = []

func plate(ui,d: RoomInk,u: Fighter) -> void:
	var piece: RoomMiniature = ui.field.pieces[u.id]
	var p := piece.position
	var color := RED if u.enemy else (GOLD if u == ui.selected else ICE)
	var rect := Rect2(p.x-77,p.y-piece.plate_height-42,154,42)
	var forbidden: Array[Rect2] = placed.duplicate()
	for other: RoomMiniature in ui.field.pieces.values():
		if other.visible: forbidden.append(Rect2(other.position-Vector2(31,other.plate_height-5),Vector2(66,other.plate_height+18)))
	if not ui.page and ui.book.options.meter: forbidden.append(Rect2(1040,66,230,160))
	var edge := 778 if ui.page and ui.page not in ["point","aim"] else 1270
	var anchor := rect.position
	for shift in [Vector2.ZERO,Vector2(0,-48),Vector2(122,42),Vector2(-122,42),Vector2(122,92),Vector2(-122,92),Vector2(0,152)]:
		var candidate := Rect2(anchor+shift,rect.size)
		if candidate.position.y<146 or candidate.position.x<6 or candidate.end.x>edge or candidate.end.y>651: continue
		if not forbidden.any(func(other): return candidate.grow(2).intersects(other)):
			rect = candidate
			break
	if rect.position.y != p.y-piece.plate_height-42 or rect.position.x != p.x-77:
		d.line(rect.get_center(),p+Vector2(0,-38),Color(color,0.45))
	placed.append(rect)
	var x := rect.position.x
	var y := rect.position.y
	d.box(x,y,154,42,Color("0d161eea"))
	d.text(x+3,y+19,ui.label_for(u),color,16,148,1)
	d.meter(x+6,y+24,142,6,u.hp/u.max_hp(),RED if u.enemy else MINT)
	if not u.enemy:
		d.meter(x+6,y+33,69,4,u.free_mana()/u.max_mana(),BLUE)
		d.meter(x+79,y+33,69,4,u.free_stamina()/u.cfg.max_stamina,GOLD)
	if u.cast:
		d.meter(x,y+42,154,6,1-(u.cast_due-ui.fight.ms)/(1000*u.cast.cast_seconds),GOLD)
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
	for i in b.party.size():
		var u := b.party[i]
		var x := 18+i*(width+7)
		var bright: bool = u == ui.selected
		d.box(x,657,width,88,ui.panel_color if not bright else Color("293943"))
		d.box(x,657,width,3,GOLD if bright else Color("465969"))
		d.text(x+13,684,ui.label_for(u),GOLD if bright else ICE,17,width-110)
		d.text(x+width-97,684,"%.0f / %.0f" % [u.hp,u.max_hp()],ICE,16,84,2)
		d.meter(x+13,693,width-26,7,u.hp/u.max_hp(),MINT)
		d.text(x+13,728,ui.intent(u),MUTED,16,width-26 if sidebar else 205)
		if not sidebar:
			d.text(x+214,728,"MP %d" % u.free_mana(),BLUE,16,83,2)
			d.text(x+297,728,"STA %d" % u.free_stamina(),GOLD,16,99,2)

func panel(ui,d: RoomInk,compact: bool) -> void:
	var x := 366 if compact else 789
	var y := 570 if compact else 75
	var width := 548 if compact else 474
	var height := 173 if compact else 669
	d.box(x-5,y-5,width+10,height+10,Color("080e1588"))
	d.box(x,y,width,height,ui.panel_color)
	d.box(x,y,width,3,GOLD)
	d.text(x+20,y+43,ui.heading,ICE,23,width-110)
	var n: int = ui.rows.size()
	if n == 0:
		d.text(x+20,y+100,"No entries yet",MUTED)
		return
	if not compact: d.text(x+width-96,y+42,"%d / %d" % [ui.cursor+1,n],MUTED,16,72,2)
	var first := clampi(ui.cursor-5,0,maxi(0,n-10))
	for i in range(first,mini(n,first+10)):
		var r: Dictionary = ui.rows[i]
		var top := y+64+(i-first)*50
		var active: bool = i == ui.cursor
		zones[i] = Rect2(x+12,top,width-24,46)
		d.box(x+12,top,width-24,46,Color("ebc587") if active else Color("202e39"))
		var c := DARK if active else (Color("879ba6") if r.disabled else ICE)
		var right := 0.0
		if r.value:
			right = minf(width*0.54,d.font.get_string_size(r.value,0,-1,16).x+14)
			d.text(x+width-24-right,top+29,r.value,c if active else MUTED,16,right,2)
		d.text(x+25,top+29,r.caption,c,17,width-52-right)
	var row: Dictionary = ui.rows[ui.cursor]
	var hint: String = row.hint
	if hint == "": hint = "B   Back" if not row.cb.is_valid() else "A   Select     ·     B   Back"
	var lines := d.font.get_multiline_string_size(hint,0,width-45,16)
	if lines.y > 26:
		var split := hint.rfind(" ",min(43,hint.length()-1))
		if split > 0:
			d.text(x+22,y+height-56,hint.left(split),MUTED,16,width-44)
			hint = hint.substr(split+1)
	d.text(x+22,y+height-29,hint,MUTED,16,width-44)

func paint(ui,d: RoomInk) -> void:
	zones.clear()
	placed.clear()
	var b: Battle = ui.fight
	if ui.on_map():
		strip(ui,d,ui.page!="")
		if ui.page: panel(ui,d,false)
		ui.travel_view.footer(ui,d)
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
	for unit: Fighter in b.units.values(): plate(ui,d,unit)
	var center := 395 if sidebar else 640
	var title := ""
	var subtitle := ""
	if b.hazard.active:
		title = "MARKED FIRE    /    %.2f s" % ((b.hazard.due-b.ms)*0.001)
		subtitle = "Move Mira beyond the ring" if ui.drill and ui.book.options.labels!=1 else "Clear the marked ground"
		if ui.page=="point":
			subtitle = "Inside blast" if ui.menus.point.distance_to(b.hazard.center)<=b.hazard.radius else "Outside blast"
	elif ui.staged:
		title = "Start  /  Space    ·    Begin encounter"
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
		if ui.log.size(): d.text(24,642,ui.log.back(),ICE,16,725)
		strip(ui,d,sidebar)
	if ui.page: panel(ui,d,compact)
	d.box(0,753,1280,47,DARK)
	var help := "D-pad  Highlight     A  Select     X  Inspect     Y  Sheet     LB / RB  Follow"
	if ui.page: help = "D-pad  Navigate     A  Confirm     B  Back"
	if compact: help = "D-pad  Aim     A  Queue     B  Back"
	d.text(24,783,help,ICE,17,750)
	d.text(765,783,"Start / Space  "+("Begin" if ui.staged else ("Resume" if b.paused else "Pause"))+"      Select / Tab  Menu",GOLD,17,490,2)

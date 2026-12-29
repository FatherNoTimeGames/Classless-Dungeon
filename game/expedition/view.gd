class_name ExpeditionView
extends RefCounted

const GOLD := Color("f5ce87")
const WHITE := Color("e6efec")
const MINT := Color("80d7bf")
const MUTED := Color("a9bbc7")
const DARK := Color("0d161e")
const EDGE := Color("344853")
const RED := Color("e59170")
var center: Vector2
var zoom: Vector2

func project(p: Vector2) -> Vector2:
	return Vector2(388,360)+(p-center)*zoom

func paint(ui,d: RoomInk) -> void:
	var run: Expedition = ui.expedition
	var b := run.battle
	d.box(0,0,1280,800,Color("131f29"))
	for x in range(0,785,26): d.box(x,61,1,580,Color("1a2b36"))
	for y in range(67,640,26): d.box(0,y,783,1,Color("1a2b36"))
	d.box(0,0,1280,61,DARK)
	d.box(0,60,1280,1,Color("716247"))
	d.text(24,38,"THE BELLWORKS",GOLD,19)
	d.text(217,38,"/    "+run.plan.mission.get("name","Mission"),WHITE,19)
	var state := "READY" if ui.staged else ("PAUSED" if b.paused else "LIVE")
	if b.outcome: state = b.outcome.to_upper()
	d.text(900,38,state,GOLD if b.paused else MINT,18,214,2)
	d.text(1120,38,"%05.2f s" % (b.ms*0.001),WHITE,20,130,2)
	if run.nav:
		draw_map(ui,d,run)
	if not ui.page:
		card(ui,d,run)
	d.box(15,577,752,64,DARK)
	d.text(32,604,run.headline,GOLD,18,716)
	var detail := "Begin to depart   ·   Menu for Party Tactics" if ui.pointer.active else "Start / Space to depart   ·   Select / Tab for Party Tactics"
	if not ui.staged:
		detail = "Combat %.2f s     ·     %d rooms visited     ·     %d items" % [run.combat_ms*0.001,run.nav.visited.size() if run.nav else 0,run.items.size()]
	if ui.message_left>0: detail = ui.message
	if ui.book.warning: detail = ui.book.warning
	d.text(32,628,detail,MUTED,16,716)

func draw_map(ui,d: RoomInk,run: Expedition) -> void:
	var nav := run.nav
	var b := run.battle
	# A cleared chamber becomes the current room before regrouping finishes.
	# Its location and name are known from contact, but it is not surveyed yet.
	var surveyed: bool = nav.chart.has(run.here)
	var current: Vector2 = nav.chart[run.here].center if surveyed else run.origin
	var title: String = nav.chart[run.here].title if surveyed else run.plan.rooms[run.here].title
	var bounds := Rect2(current,Vector2.ZERO)
	for node in nav.chart.values(): bounds = bounds.expand(node.center)
	for u in b.party:
		if u.hp>0: bounds = bounds.expand(u.position)
	center = bounds.get_center()
	zoom = Vector2(minf(10,545/maxf(1,bounds.size.x)),minf(8,245/maxf(1,bounds.size.y)))
	d.text(28,97,title,WHITE,23,360)
	d.text(414,96,RouteKnowledge.MODES[run.settings.strategy]+"   /   "+run.phase.capitalize(),MINT,17,340,2)
	d.text(704,135,"N ↑",MUTED,16)
	# Remember explored corridors, without retaining mission clues or contents.
	for id in nav.chart:
		for to in nav.chart[id].links:
			if id not in nav.visited and to not in nav.visited and to in nav.chart:
				d.line(project(nav.chart[id].center),project(nav.chart[to].center),EDGE,3)
	for id in nav.doors:
		var start := project(nav.chart[id].center)
		for edge in nav.doors[id]:
			var dir: Vector2 = edge.direction
			var a := start+dir*33
			if not edge.open:
				d.line(a+dir*7-dir.orthogonal()*7,a+dir*7+dir.orthogonal()*7,RED,4)
				continue
			var end := project(nav.chart[edge.to].center) if nav.chart.has(edge.to) else start+dir*90
			var live: bool = id==run.here and edge.to==run.toward
			if live:
				var party := project(run.origin+run.heading*run.distance)
				if (party-start).length()>(end-start).length(): end = party
			d.line(start,end,DARK,16)
			d.line(start,end,GOLD if live else EDGE,6)
			if not nav.chart.has(edge.to):
				d.oval(end,Vector2(5,5),GOLD if edge.name else MUTED)
				if edge.name:
					var sign_position := end + Vector2(0,-19 if dir.y<=0 else 26)
					d.text(sign_position.x-68,sign_position.y,edge.name,GOLD,15,136,1)
	for id in nav.chart:
		var active: bool = id==run.here
		var color := GOLD if active else (MINT if id in nav.visited else MUTED)
		room_marker(d,project(nav.chart[id].center),nav.chart[id].title,color,id,active)
	if not surveyed:
		# Show the current chamber without publishing its passages or signs early.
		room_marker(d,project(current),title,GOLD,run.here,true)
	var anchor := project(run.origin+run.heading*run.distance) if run.phase=="travel" else project(current)
	if run.phase=="travel":
		var progress := run.distance/maxf(1,run.journey)
		d.meter(32,553,718,5,progress,GOLD)
	for i in b.party.size():
		var actor := b.party[i]
		if actor.hp<=0: continue
		var pos := anchor+Vector2((i-1)*16,0)
		if run.phase in ["regroup","form"]: pos = project(actor.position)
		d.oval(pos,Vector2(8,8),DARK)
		d.oval(pos,Vector2(6,6),GOLD if actor==ui.selected else MINT)

func room_marker(d: RoomInk,p: Vector2,title: String,color: Color,id: int,active: bool) -> void:
	d.box(p.x-31,p.y-24,62,48,color)
	d.box(p.x-28,p.y-21,56,42,Color("20343e"))
	d.box(p.x-69,p.y+27,138,24,DARK)
	d.text(p.x-68,p.y+45,title,color,16,136,1)
	if not active: d.text(p.x-28,p.y+6,"%02d"%id,color,17,56,1)

func card(ui,d: RoomInk,run: Expedition) -> void:
	d.box(789,77,474,564,ui.panel_color)
	d.box(789,77,474,3,GOLD)
	d.text(815,117,"MISSION    /    "+run.plan.mission.get("name","").to_upper(),GOLD,17,420)
	if not run.nav: return
	var m := run.plan.mission
	d.text(815,167,m.interaction.label,WHITE,24)
	d.text(815,199,"Recovered" if run.recovered else m.brief.get_slice(".",0),MINT if run.recovered else MUTED,17,425)
	d.text(815,239,"Extraction",WHITE,21)
	d.text(815,269,m.brief.get_slice(".",1).strip_edges(),MUTED,17,420)
	d.text(815,314,"Completion reward",WHITE,21)
	d.text(815,344,"T%d  ·  %s   +%d DEX" % [m.reward.tier,m.reward.item,m.reward.dex],GOLD,17,420)
	d.box(815,369,420,1,EDGE)
	d.text(815,404,"ROUTE JOURNAL",MUTED,16)
	var row := 0
	for i in range(maxi(0,run.journal.size()-6),run.journal.size()):
		d.text(815,436+row*32,run.journal[i],WHITE if i==run.journal.size()-1 else MUTED,16,425)
		row+=1

func footer(ui,d: RoomInk) -> void:
	d.box(0,753,1280,47,DARK)
	var hint := "LB / RB  Select     X  Inspect     Y  Sheet" if not ui.page else "D-pad  Navigate     A  Confirm     B  Back"
	d.text(24,783,hint,WHITE,17,750)
	var toggle := "Begin" if ui.staged else ("Resume" if ui.fight.paused else "Pause")
	d.text(760,783,("" if ui.fight.outcome else "Start / Space  "+toggle+"      ")+"Select / Tab  Menu",GOLD,17,490,2)

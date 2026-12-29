class_name RoomMenus
extends RefCounted

var ui
var actor: Fighter
var slot := -1
var action: CombatAbility
var targets: Array[Fighter] = []
var target_index := 0
var snap_index := 0
var point: Vector2
var purchase_choice: CombatAbility

func _init(view) -> void:
	ui = view

func queue_for(unit: Fighter) -> void:
	actor = unit
	ui.push("queue")

func begin(i: int) -> void:
	slot = i
	ui.push("command")

func submit(order: Dictionary) -> void:
	if TacticalOrders.submit(ui.fight,actor,order,slot):
		while ui.page != "queue":
			ui.back()
		ui.notice("Queued " + order.action.capitalize())
	else:
		ui.notice("Order unavailable")

func remove() -> void:
	TacticalOrders.remove(ui.fight,actor,slot)
	ui.back()

func stop() -> void:
	ui.fight.orders.erase(actor.id)
	actor.holding = false
	actor.manual_swing = false
	if actor.manual_cast:
		actor.manual_cast = false
	actor.next_check = 0
	ui.notice("Routine resumed")

func ground() -> void:
	point = actor.position
	snap_index = ui.fight.units.values().find(actor)
	ui.push("point")

func choose(a: CombatAbility) -> void:
	action = a
	targets.clear()
	if a.behavior == "heal":
		for member in ui.fight.party:
			if member.hp > 0:
				targets.append(member)
	else:
		targets.append(ui.fight.enemy)
	target_index = 0
	ui.push("aim")

func player_sheet(unit: Fighter) -> void:
	ui.editor.member = unit
	ui.push("sheet")

func assign_tank(unit: Fighter) -> void:
	ui.book.options.tank = unit.id
	ui.book.write()
	ui.fight.tank = unit
	ui.fight.brain.tank = unit
	ui.fight.wake_party()
	ui.back()

func confirm_purchase(a: CombatAbility) -> void:
	purchase_choice = a
	ui.push("purchase")

func purchase(a: CombatAbility) -> void:
	ui.back()
	if ui.editor.member.learn(a):
		ui.notice("Learned " + a.id.capitalize())
	else:
		ui.notice("Requires Shield 2 and 1 AP")

func describe_order(order: Dictionary) -> String:
	if order.action == "move":
		return "Move to (%.1f, %.1f)" % [order.point.x,order.point.y]
	return (order.action + "  " + order.get("target","")).capitalize()

func build(page: String) -> void:
	var b: Battle = ui.fight
	var opt: Dictionary = ui.book.options
	match page:
		"tactics":
			ui.heading = "Party Tactics"
			ui.cycle_row("Exploration","strategy",RouteKnowledge.MODES)
			ui.cycle_row("Risk tolerance","caution",["High","Normal","Low"])
			ui.toggle_row("Collect chest items","collect")
			ui.cycle_row("Marked fire in missions","mission_mark",["Ignore","Notify","Pause"])
			ui.row("Main Tank",b.tank.id.capitalize(),ui.push.bind("assign"))
			ui.row("Route journal","",ui.push.bind("journal"))
		"journal":
			ui.heading = "Route journal"
			var run: Expedition = ui.expedition
			for i in range(run.journal.size()-1,-1,-1):
				ui.row(run.journal[i],"",Callable(),run.journal[i])
			if run.nav:
				for fork in run.nav.trace:
					for alt in fork.options:
						ui.row(run.nav.chart[fork.from].title,alt.label,Callable(),"%s · score %d · %d tied for first" % [alt.why,alt.score,fork.ties])
		"abandon":
			ui.heading = "Abandon expedition?"
			ui.row("Keep going","",ui.back)
			ui.row("Abandon","Lose loot",abandon,"Keep earned XP. All items from this run are lost.")
		"pause":
			if ui.on_map():
				ui.heading = "Travel paused"
				ui.row("Resume","" if ui.pointer.active else "Start",ui.start)
				ui.row("Party Tactics","",ui.push.bind("tactics"))
				ui.row("Party","",ui.push.bind("party"))
				ui.row("Route journal","",ui.push.bind("journal"))
				ui.row("Combat log","",ui.push.bind("log"))
				return
			ui.heading = "Tactical pause"
			for member in b.party:
				var count: int = b.orders.get(member.id,[]).size()
				ui.row(ui.label_for(member),"%d / %d" % [count,b.cfg.order_limit],queue_for.bind(member),ui.intent(member),member.hp <= 0)
			if ui.expedition: ui.row("Party Tactics","",ui.push.bind("tactics"))
			ui.row("Party","",ui.push.bind("party"))
			ui.row("Combat log","",ui.push.bind("log"))
			ui.row("Resume","" if ui.pointer.active else "Start",ui.start)
		"queue":
			ui.heading = ui.label_for(actor) + "  /  Orders"
			var q: Array = b.orders.get(actor.id,[])
			for i in q.size():
				ui.row("%d   %s" % [i+1,describe_order(q[i])],"Edit",begin.bind(i),ui.intent(actor))
			if q.size() < b.cfg.order_limit:
				ui.row("+   Add order","",begin.bind(-1),ui.intent(actor))
			ui.row("Stop / clear orders","",stop,"Clear this character’s orders and release Hold.")
		"command":
			ui.heading = "Issue order" if slot < 0 else "Replace order"
			if slot >= 0:
				ui.row("Remove order","",remove)
			ui.row("Move to","Point",ground,"Tap or drag the marker, then confirm." if ui.pointer.active else "D-pad moves the marker. Bumpers snap to a unit.")
			for a: CombatAbility in b.brain.abilities.values():
				if a.behavior == "bulwark" or (a.point_cost and not actor.learned.has(a.id)):
					continue
				ui.row("Attack target" if a.behavior == "attack" else a.id.capitalize(),"",choose.bind(a),ui.action_help(a))
			ui.row("Hold position","",submit.bind({"action":"hold"}),"Stay in place until ordered to move, attack or stop.")
			ui.row("Retreat","",submit.bind({"action":"retreat"}),"Move away from the enemy and hold.")
		"aim":
			ui.heading = action.id.capitalize()
			var unit := targets[target_index]
			var warning := actor.free_mana() < action.mana or actor.free_stamina() < action.stamina
			ui.row(ui.label_for(unit),"Confirm",submit.bind({"action":action.id,"target":unit.id}),
				"Low resources. Confirm to wait up to %.1f s." % b.cfg.resource_wait if warning else ("Tap a target, then confirm" if ui.pointer.active else "D-pad or bumpers to cycle   ·   X to inspect"))
		"point":
			ui.heading = "Move "+ui.label_for(actor)
			var outside := b.bounds.has_area() and not b.bounds.has_point(point)
			ui.row("Confirm destination","%.1f m   ·   %.1f s" % [point.distance_to(actor.position),point.distance_to(actor.position)/maxf(0.01,actor.data.speed)],submit.bind({"action":"move","point":point}),
				"Outside this room. Choose a point on the floor." if outside else ("Tap or drag destination, then confirm" if ui.pointer.active else "D-pad to move   ·   LB / RB to snap   ·   A to queue"),outside)
		"menu","results":
			ui.heading = "Combat room" if page == "menu" else b.outcome.capitalize()
			if ui.expedition:
				if page=="results": results(ui.expedition)
				else:
					ui.heading = ui.expedition.plan.mission.get("name","Expedition")
					if ui.staged or b.outcome: ui.row("New expedition","",ui.launch)
				ui.row("Party Tactics",RouteKnowledge.MODES[opt.strategy],ui.push.bind("tactics"))
				ui.row("Route journal","",ui.push.bind("journal"))
				if not b.outcome and not ui.staged:
					ui.row("Head for exit","",request_exit,"Finish the current leg and seek the exit. Skip outstanding objectives.")
					ui.row("Abandon expedition","",ui.push.bind("abandon"))
			else:
				ui.row("Missing Wages","Expedition",ui.launch)
			if page == "results" and not ui.expedition:
				ui.row("Replay encounter","",ui.restart.bind(ui.ember,ui.drill),"Fresh characters with your saved Directives.")
			ui.row("Party","",ui.push.bind("party"))
			ui.row("Party performance","",ui.push.bind("performance"))
			ui.row("Combat log","",ui.push.bind("log"))
			ui.row("Display and alerts","",ui.push.bind("options"))
			if ui.expedition and not ui.staged and not b.outcome: return
			ui.row("Rescue drill","Ember Caster",ui.restart.bind(true,true),"Wounded tank, healer near the marked ground.")
			ui.row("Full health","Ember Caster",ui.restart.bind(true),"Restart the test with fresh characters.")
			ui.row("Weigh House","Ironclad Brute",ui.restart.bind(false),"Restart the test with fresh characters.")
			ui.row("Exit laboratory","",ui.push.bind("quit"))
		"quit":
			ui.heading = "Exit laboratory?"
			ui.row("Keep testing","",ui.back)
			ui.row("Exit","",func(): ui.get_tree().quit())
		"party":
			ui.heading = "Party"
			for member in b.party:
				ui.row(ui.label_for(member),"Sheet",player_sheet.bind(member),ui.intent(member))
				ui.row("   Tactical Directives",str(member.rules.size()),ui.edit.bind(member))
			ui.row("Main Tank",b.tank.id.capitalize(),ui.push.bind("assign"),"Changes the tank reference in all Directives.")
		"assign":
			ui.heading = "Assign Main Tank"
			for member in b.party:
				ui.row(ui.label_for(member),"",assign_tank.bind(member),"",member.hp <= 0)
		"sheet":
			var unit: Fighter = ui.editor.member
			ui.heading = ui.label_for(unit) + "   /   %d AP" % unit.progress.points
			ui.row("Tactical Directives",str(unit.rules.size()),ui.push.bind("rules"))
			ui.row("Inspect","",ui.inspect.bind(unit))
			for a: CombatAbility in b.brain.abilities.values():
				if a.point_cost > 0:
					var learned := unit.learned.has(a.id)
					ui.row(a.id.capitalize(),"Learned" if learned else "Shield 2 · 1 AP",confirm_purchase.bind(a),
						ui.action_help(a),learned or unit.progress.skill(a.required_skill)<a.required_level)
			for skill in unit.progress.earned:
				ui.row(skill.capitalize(),"Lv %d   ·   %.1f XP" % [unit.progress.skill(skill),unit.progress.earned[skill]],Callable(),"Earned during this encounter.")
		"purchase":
			ui.heading = ui.label_for(ui.editor.member)
			ui.row("Cancel","",ui.back)
			ui.row("Learn "+purchase_choice.id.capitalize(),"%d AP" % purchase_choice.point_cost,purchase.bind(purchase_choice),ui.action_help(purchase_choice))
		"performance":
			ui.heading = "Party performance"
			ui.cycle_row("Per combat second","metric",["Damage","Healing","Threat"])
			for m in b.party:
				var v: Array = ui.totals[m.id]
				ui.row(ui.label_for(m),ui.rate(m,opt.metric)+" / s",ui.inspect.bind(m),
					"Damage %.0f    Healing %.0f    Threat %.0f" % [v[0],v[1],v[2]])
		"log":
			ui.heading = "Combat log"
			for i in range(ui.combat_log.size()-1,-1,-1):
				ui.row(ui.combat_log[i],"",Callable(),ui.combat_log[i])
		"options":
			ui.heading = "Display and alerts"
			ui.cycle_row("Nameplates","labels",["Name","Role","Both"])
			ui.toggle_row("Compact meter","meter")
			ui.cycle_row("Meter statistic","metric",["DPS","HPS","TPS"])
			for key in ["mark","expired","down","mana"]:
				if key=="mark" and ui.expedition:
					ui.cycle_row("Marked fire in missions","mission_mark",["Ignore","Notify","Pause"])
					continue
				ui.cycle_row({"mark":"Marked fire","expired":"Expired order","down":"Downed","mana":"Low Mana"}[key],key,["Ignore","Notify","Pause"])
			for key in ["scope","paths","lines","icons","numbers","explain"]:
				ui.toggle_row({"scope":"All intents during pause","paths":"Movement paths","lines":"Target lines","icons":"Action icons","numbers":"Order numbers","explain":"Directive explanations"}[key],key)
			ui.cycle_row("UI scale","ui_scale",["Compact","Standard","Large"])
		"inspect":
			var unit: Fighter = ui.inspected
			ui.heading = ui.label_for(unit)
			ui.row("Health","%.0f / %.0f" % [unit.hp,unit.max_hp()],Callable(),ui.intent(unit))
			ui.row("Armor / Magic resist","%.1f%% / %.1f%%" % [unit.mitigation(false),unit.mitigation(true)],Callable())
			if not unit.enemy:
				ui.row("Mana / Stamina","%.0f / %.0f" % [unit.free_mana(),unit.free_stamina()],Callable(),"Available after reservations.")
				ui.row("Threat","%.1f" % b.threat.values[unit.id],Callable())
				ui.row("Weapon",unit.data.weapon.id.capitalize(),Callable())
				ui.row("Tactical Directives","",ui.edit.bind(unit))
			else:
				for member in b.party:
					ui.row(ui.label_for(member),"%.1f threat" % b.threat.values[member.id],Callable())
		_:
			ui.editor.build(page)

func request_exit() -> void:
	ui.expedition.request_exit()
	ui.close_pages()

func abandon() -> void:
	ui.expedition.finish("abandonment","Abandoned · expedition loot lost")
	ui.refresh_field()
	ui.close_pages()
	ui.push("results")

func results(run: Expedition) -> void:
	ui.row("Replay mission","",ui.launch,"Start a fresh party with saved tactics and charted rooms.")
	ui.row("Objective","Recovered" if run.recovered else "Outstanding",Callable(),run.headline)
	ui.row("Time fighting","%.2f s" % (run.combat_ms*0.001),ui.push.bind("performance"))
	for item in run.items:
		ui.row(item.item,"Tier %d" % item.tier,Callable(),"Retained in this result. Hub inventory comes later.")
	if run.items.is_empty(): ui.row("Loot","None",Callable())
	for u in run.battle.party:
		ui.row(ui.label_for(u),"Lv %d  ·  %.0f XP" % [u.progress.level,u.progress.character_xp],player_sheet.bind(u),"Character XP remaining toward the next level. Open sheet for practice.")

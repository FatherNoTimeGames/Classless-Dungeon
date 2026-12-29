class_name TacticalOrders
extends RefCounted

## Each actor owns a FIFO. The controller's unfinished selection is kept outside it.
static func submit(b: Battle, actor: Fighter, order: Dictionary, slot := -1) -> bool:
	if not actor or actor.enemy or actor.hp <= 0 or b.outcome != "" or not b.party.has(actor):
		return false
	var action: String = order.get("action","")
	if action == "move":
		if not order.get("point") is Vector2 or not order.point.is_finite():
			return false
	elif action not in ["hold","retreat"]:
		var a: CombatAbility = b.brain.abilities.get(action)
		var other: Fighter = b.units.get(order.get("target",""))
		if not a or a.behavior == "bulwark" or not other or other.hp <= 0:
			return false
		if a.point_cost > 0 and not actor.learned.has(a.id):
			return false
		if (a.behavior == "heal") == other.enemy:
			return false
	var q: Array = b.orders.get(actor.id,[])
	if slot >= q.size() or (slot < 0 and q.size() >= b.cfg.order_limit):
		return false
	var entry := order.duplicate()
	entry.wait = -1
	if slot < 0:
		q.append(entry)
	else:
		q[slot] = entry
	b.orders[actor.id] = q
	b.record("queued",actor.id,{"action":action,"slot":slot if slot >= 0 else q.size()-1})
	return true

static func remove(b: Battle, actor: Fighter, index: int) -> void:
	var q: Array = b.orders.get(actor.id,[])
	if index >= 0 and index < q.size():
		q.remove_at(index)
		if q.is_empty():
			b.orders.erase(actor.id)
		actor.next_check = b.ms

static func finish(b: Battle, actor: Fighter, reason := "") -> void:
	var event := "expired" if reason else "ordered"
	b.record(event,actor.id,{"action":b.orders[actor.id][0].action,"reason":reason})
	remove(b,actor,0)

static func move(b: Battle, actor: Fighter, dest: Vector2) -> bool:
	b.cancel(actor,"move")
	actor.holding = false
	actor.position = actor.position.move_toward(dest,actor.data.speed*Battle.STEP/1000.0)
	return actor.position.is_equal_approx(dest)

## True reserves this tick for a confirmed order. A waiting order allows a cast to finish.
static func tick(b: Battle, actor: Fighter) -> bool:
	if actor.manual_cast or actor.manual_swing:
		return true
	while actor.id in b.orders:
		var order: Dictionary = b.orders[actor.id][0]
		if order.action == "hold":
			actor.holding = true
			finish(b,actor)
			return true
		if order.action == "retreat" and not order.has("point"):
			var away := b.enemy.position.direction_to(actor.position)
			order.point = actor.position + (Vector2.LEFT if away == Vector2.ZERO else away)*b.cfg.retreat_distance
		if order.action in ["move","retreat"]:
			if b.bounds.has_area() and not b.bounds.has_point(order.point):
				finish(b,actor,"outside walkable floor")
				continue
			if actor.data.speed <= 0:
				finish(b,actor,"unreachable")
				continue
			if move(b,actor,order.point):
				actor.holding = order.action == "retreat"
				finish(b,actor)
			return true
		var other: Fighter = b.units.get(order.target)
		var a: CombatAbility = b.brain.abilities[order.action]
		if not other or other.hp <= 0:
			finish(b,actor,"invalid target")
			continue
		var reason := b.brain.blocked(actor,a,other,b.ms)
		if reason == "resource":
			if order.wait < 0:
				order.wait = b.ms
			if b.ms-order.wait >= roundi(b.cfg.resource_wait*1000):
				finish(b,actor,"insufficient resources")
				continue
			return true
		order.wait = -1
		if reason == "range" or (a.behavior == "attack" and actor.position.distance_to(other.position) > actor.data.weapon.reach+0.001):
			if actor.data.speed <= 0:
				finish(b,actor,"unreachable")
				continue
			move(b,actor,other.position)
			return true
		if reason == "unlearned":
			finish(b,actor,reason)
			continue
		if reason == "already casting":
			actor.manual_cast = true
			finish(b,actor)
			return true
		if reason == "modifier pending" and not actor.auto_enabled:
			finish(b,actor,"modifier already reserved")
			continue
		if reason != "":
			return true
		b.cancel(actor,"manual order")
		if a.behavior == "attack":
			actor.holding = false
			actor.manual_swing = true
		b.execute(actor,{"rule":"manual","action":a.id,"target":other.id})
		actor.manual_cast = actor.cast != null
		finish(b,actor)
		return true
	return false

class_name MarkedFire
extends RefCounted

var active := false
var center := Vector2.ZERO
var due := 0
var next := 0
var victim := ""
var radius: float

func _init(profile: UnitProfile) -> void:
	next = roundi(profile.area_delay * 1000)
	radius = profile.area_radius

## Only the original ground point is retained. The target can leave before delivery.
func tick(b: Battle) -> void:
	var source := b.enemy
	var data := source.data
	if data.area_damage <= 0.0 or not b.threat.target:
		return
	if not active and b.ms >= next:
		active = true
		victim = b.threat.target.id
		center = b.threat.target.position
		due = b.ms + roundi(data.area_tell * 1000)
		next = b.ms + roundi(data.area_cooldown * 1000)
		b.record("mark",source.id,{"target":victim,"x":center.x,"y":center.y,"due":due,"radius":radius})
	if not active or b.ms < due:
		return
	active = false
	var results := {}
	for unit in b.party:
		if unit.hp <= 0 or unit.position.distance_to(center) > radius:
			continue
		var hit := CombatResolution.fire_area(source,unit,b.rng)
		results[unit.id] = hit.result
		unit.hp -= hit.amount
		hit.target = unit.id
		hit.hp = unit.hp
		b.record("fire",source.id,hit)
		if unit.hp <= 0:
			b.down(unit)
	if not results.is_empty():
		for unit in b.party:
			var observer := not results.has(unit.id)
			if observer and unit.hp <= 0:
				continue
			var key: String = results.get(unit.id,"hit")
			if key == "hit":
				key = CombatResolution.favorite(unit.defenses(source.accuracy()))
			unit.progress.defense(key,observer)
	b.record("blast",source.id,{"x":center.x,"y":center.y,"hits":results.size()})
	b.update_target()
	b.wake_party()

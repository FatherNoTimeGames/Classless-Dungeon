class_name ThreatTable
extends RefCounted

## One instance per enemy. Threat continues to accrue underneath both timers.
var cfg: CombatTuning
var owner: Fighter
var party: Array[Fighter]
var values := {}
var target: Fighter
var grace_until := 0
var forced_until := 0
var delayed := ""

func _init(foe: Fighter, members: Array[Fighter], first: Fighter) -> void:
	cfg = first.cfg
	party = members
	owner = foe
	target = first if foe else null
	for unit in members:
		values[unit.id] = 0.0

func taunt(unit: Fighter, ms: int, duration: float) -> void:
	values[unit.id] = values.values().max() + 1.0
	target = unit
	forced_until = ms + roundi(duration*1000)
	grace_until = 0
	delayed = ""

func add(unit: Fighter, amount: float, ms: int, healing := false) -> void:
	values[unit.id] += amount
	if healing and cfg.heal_grace > 0 and delayed.is_empty() and ms >= forced_until:
		if unit != target and exceeds(unit):
			delayed = unit.id
			grace_until = ms + roundi(cfg.heal_grace*1000)
	refresh(ms)

func exceeds(unit: Fighter) -> bool:
	if not target:
		return true
	var close := unit.position.distance_to(owner.position) <= cfg.melee_distance
	var margin := cfg.melee_margin if close else cfg.ranged_margin
	return values[unit.id] > values[target.id] * (1.0 + margin)

func refresh(ms: int) -> void:
	if target and target.hp <= 0:
		values[target.id] = 0.0
		target = null
		forced_until = 0
		grace_until = 0
	if ms >= grace_until:
		delayed = ""
	if ms < forced_until:
		return
	var best := target
	for member in party:
		if member.hp <= 0 or member.id == delayed or member == target:
			continue
		if exceeds(member) and (not best or values[member.id] > values[best.id]):
			best = member
	target = best

class_name Playbook
extends RefCounted

## Data-only player copy. Campaign progression is never saved by this lab.
var presets := {}
var edits := {}
var options := {
	"hide":false,"allow":true,"scope":true,"paths":true,"lines":true,"icons":true,
	"numbers":true,"explain":true,"mark":2,"expired":0,"down":1,"mana":1,
	"strategy":0,"caution":1,"collect":true,"mission_mark":1,
	"ui_scale":1,"labels":2,"meter":true,"metric":0,"tank":"tank"
}
var file := "user://room_tactics_v1.json"
var warning := ""

static func pack(rules: Array[TacticalRule]) -> Array:
	var result := []
	for r in rules:
		result.append({"id":r.id,"enabled":r.enabled,"interrupt":r.interrupt,
			"target":r.target,"action":r.action,"condition":r.condition.duplicate(true)})
	return result

static func unpack_rules(rows: Array) -> Array[TacticalRule]:
	var result: Array[TacticalRule] = []
	for row in rows:
		if not row is Dictionary or not row.get("id") is String or not row.get("action") is String \
			or not row.get("target") is String or not row.get("condition") is Dictionary \
			or not row.get("interrupt") is bool or not row.get("enabled") is bool:
			return []
		var rule := TacticalRule.new()
		rule.id = row.id
		rule.enabled = row.enabled
		rule.interrupt = row.interrupt
		rule.action = row.action
		rule.target = row.target
		rule.condition = row.condition.duplicate(true)
		result.append(rule)
	return result

static func valid(rows: Variant, spec: EncounterSpec) -> bool:
	if not rows is Array:
		return false
	var rules := unpack_rules(rows)
	if rules.size() != rows.size():
		return false
	var probe := spec.duplicate_deep(Resource.DEEP_DUPLICATE_ALL) as EncounterSpec
	probe.party[0].preset = rules
	return probe.validate().is_empty()

func read(spec: EncounterSpec) -> void:
	if file == "" or not FileAccess.file_exists(file):
		return
	var parsed := JSON.new()
	if parsed.parse(FileAccess.get_file_as_string(file)) != OK or not parsed.data is Dictionary:
		warning = "Could not read saved tactics."
		return
	var data: Dictionary = parsed.data
	if data.get("version") != 1 or not data.get("options") is Dictionary:
		warning = "Incompatible tactics version."
		return
	for key in options:
		var value = data.options.get(key)
		if options[key] is bool and value is bool:
			options[key] = value
		elif options[key] is int and (value is float or value is int):
			options[key] = clampi(int(value),0,2)
		elif key == "tank" and value is String:
			for u in spec.party:
				if u.id == value:
					options[key] = value
	for kind in ["presets","edits"]:
		if not data.get(kind) is Dictionary:
			continue
		for key in data[kind]:
			var rows = data[kind][key]
			if valid(rows,spec):
				get(kind)[key] = rows
			else:
				warning = "Skipped incompatible tactics."

func write() -> void:
	if file == "":
		return
	var stream := FileAccess.open(file+".tmp",FileAccess.WRITE)
	if stream:
		stream.store_string(JSON.stringify({"version":1,"options":options,"presets":presets,"edits":edits}))
		stream.flush()
		var ok := stream.get_error() == OK
		stream.close()
		if ok and DirAccess.rename_absolute(file+".tmp",file) == OK:
			warning = ""
			return
	warning = "Tactics save failed. Changes remain in this session."

func apply(spec: EncounterSpec) -> void:
	spec.tank_id = options.tank
	for member in spec.party:
		if edits.has(member.id):
			member.preset = unpack_rules(edits[member.id])

func commit(member: Fighter, rules: Array[TacticalRule], spec: EncounterSpec) -> bool:
	var rows := pack(rules)
	if not valid(rows,spec):
		return false
	edits[member.id] = rows
	member.rules = unpack_rules(rows)
	member.next_check = 0
	write()
	return true

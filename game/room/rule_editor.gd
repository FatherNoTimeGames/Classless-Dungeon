class_name RuleEditor
extends RefCounted

## Menu pages share a draft. Back leaves the live rule untouched until Apply.
var ui
var member: Fighter
var draft: TacticalRule
var at := -1
var path: Array[int] = []
var selected_preset := ""

func _init(view) -> void:
	ui = view

func new_id() -> String:
	var used := {}
	for r in member.rules:
		used[r.id] = true
	var n := 1
	while used.has("custom_%d" % n):
		n += 1
	return "custom_%d" % n

func start(index: int) -> void:
	at = index
	path.clear()
	if at < 0:
		draft = TacticalRule.new()
		draft.id = new_id()
		draft.action = "attack"
	else:
		draft = member.rules[at].duplicate(true)
	ui.push("rule")

func apply(list: Array[TacticalRule], focus: int) -> void:
	if ui.book.commit(member,list,ui.base):
		ui.back()
		ui.cursor = clampi(focus,0,member.rules.size())
		ui.notice("Directives updated")
	else:
		ui.notice("Check the target and conditions")

func modify(operation: String) -> void:
	var list: Array[TacticalRule] = member.rules.duplicate()
	var dest := at
	match operation:
		"apply":
			if at < 0:
				dest = list.size()
				list.append(draft)
			else:
				list[at] = draft
		"duplicate":
			dest = at+1
			var copy: TacticalRule = draft.duplicate(true)
			copy.id = new_id()
			list.insert(dest,copy)
		"delete":
			list.remove_at(at)
		"up","down":
			dest = clampi(at+(-1 if operation == "up" else 1),0,list.size()-1)
			list.remove_at(at)
			list.insert(dest,draft)
	apply(list,dest)

## Direct manipulation uses the same validated commit as controller reordering.
func move_id(id: String,destination: int) -> void:
	var list: Array[TacticalRule] = member.rules.duplicate()
	for i in list.size():
		if list[i].id==id:
			var rule := list[i]
			list.remove_at(i)
			list.insert(clampi(destination,0,list.size()),rule)
			if ui.book.commit(member,list,ui.base):
				ui.cursor = clampi(destination,0,list.size()-1)
				ui.notice("Directives updated")
			else: ui.notice("Could not reorder Directives")
			return

static func describe(tree: Dictionary) -> String:
	if tree.is_empty():
		return "Always"
	var k: String = tree.keys()[0]
	var v = tree[k]
	match k:
		"any","all":
			var parts := PackedStringArray()
			for child in v:
				parts.append(describe(child))
			return "(" + (" or " if k == "any" else " and ").join(parts) + ")"
		"hp_below": return "HP < %d%%" % v
		"mana_at_least": return "Mana ≥ %d" % v
		"stamina_at_least": return "Stamina ≥ %d" % v
	return "Targeting ally" if v else "Targeting self"

func node() -> Dictionary:
	var branch := draft.condition
	for i in path:
		branch = branch.values()[0][i]
	return branch

func group(branch: Dictionary) -> bool:
	return branch.has("all") or branch.has("any")

func change(kind: String) -> void:
	var branch := node()
	var old := branch.duplicate(true)
	branch.clear()
	match kind:
		"always": pass
		"all","any":
			if group(old):
				branch[kind] = old.values()[0]
			else:
				branch[kind] = [old if not old.is_empty() else {"hp_below":70}]
		"targeting_other": branch[kind] = true
		_: branch[kind] = 70 if kind == "hp_below" else 15
	ui.back()
	ui.cursor = 0

func adjust(delta: int) -> void:
	var branch := node()
	var key: String = branch.keys()[0]
	if key == "targeting_other":
		branch[key] = not branch[key]
	else:
		branch[key] = clampi(int(branch[key])+delta,0,100 if key == "hp_below" else 500)

func open_child(i: int) -> void:
	path.append(i)
	ui.push("condition")

func add_child() -> void:
	var children: Array = node().values()[0]
	children.append({"hp_below":50})
	open_child(children.size()-1)

func remove_child() -> void:
	var index: int = path.pop_back()
	node().values()[0].remove_at(index)
	path.append(index)
	ui.back()
	ui.cursor = 0

func set_action(a: CombatAbility) -> void:
	draft.action = a.id
	if a.behavior != "heal":
		draft.target = "enemy"
	elif draft.target == "enemy":
		draft.target = "lowest"
	ui.back()

func set_target(key: String) -> void:
	draft.target = key
	ui.back()

func save_copy() -> void:
	var n := 1
	while ui.book.presets.has("Plan %02d" % n):
		n += 1
	var key := "Plan %02d" % n
	ui.book.presets[key] = Playbook.pack(member.rules)
	ui.book.write()
	ui.notice("Saved " + key)

func load_copy(rows: Array) -> void:
	apply(Playbook.unpack_rules(rows),0)

func delete_copy() -> void:
	ui.book.presets.erase(selected_preset)
	ui.book.write()
	ui.back()

func preset_page(key: String) -> void:
	selected_preset = key
	ui.push("preset")

func build(page: String) -> void:
	var options: Dictionary = ui.book.options
	var actions: Dictionary = ui.fight.brain.abilities
	match page:
		"rules":
			ui.heading = ui.label_for(member) + "  /  Tactics"
			for i in member.rules.size():
				var r := member.rules[i]
				var a: CombatAbility = actions[r.action]
				var flag := "Off" if not r.enabled else ("Interrupt" if r.interrupt else "Standard")
				if a.point_cost and a.id not in member.learned:
					flag += " · Unlearned"
				ui.row("%02d   %s" % [i+1,r.action.capitalize()],flag,start.bind(i),
					"%s   ·   %s" % [r.target.capitalize(),describe(r.condition)])
			ui.row("+   Add directive","",start.bind(-1))
			ui.row("Presets","Save / Load",ui.push.bind("presets"))
			ui.row("Settings","",ui.push.bind("picker"))
		"picker":
			ui.heading = "Action picker"
			ui.toggle_row("Hide unlearned abilities","hide")
			ui.toggle_row("Allow selection of unlearned abilities","allow")
		"presets":
			ui.heading = "Directive presets"
			ui.row("Save new preset","",save_copy)
			for name in ui.book.presets:
				ui.row(name,"Saved",preset_page.bind(name))
			for unit in ui.base.party:
				ui.row("Load " + unit.id.capitalize(),"Default",load_copy.bind(Playbook.pack(unit.preset)))
		"preset":
			ui.heading = selected_preset
			ui.row("Apply to " + member.id.capitalize(),"",load_copy_from_menu)
			ui.row("Delete preset","",delete_copy)
		"rule":
			ui.heading = "New directive" if at < 0 else "Directive %02d" % (at+1)
			ui.row("Action",draft.action.capitalize(),ui.push.bind("actions"))
			ui.row("Target",draft.target.capitalize(),ui.push.bind("targets"))
			ui.row("Condition",describe(draft.condition),ui.push.bind("condition"),describe(draft.condition))
			ui.row("Type","Interrupt" if draft.interrupt else "Standard",func(): draft.interrupt = not draft.interrupt)
			ui.row("Enabled","Yes" if draft.enabled else "No",func(): draft.enabled = not draft.enabled)
			ui.row("Apply changes","",modify.bind("apply"))
			if at >= 0:
				if at > 0:
					ui.row("Move up","",modify.bind("up"))
				if at+1 < member.rules.size():
					ui.row("Move down","",modify.bind("down"))
				ui.row("Duplicate","",modify.bind("duplicate"))
				ui.row("Delete directive","",modify.bind("delete"))
		"actions":
			ui.heading = "Choose action"
			for a: CombatAbility in actions.values():
				if a.behavior == "bulwark":
					continue
				var locked := a.point_cost > 0 and a.id not in member.learned
				if locked and options.hide:
					continue
				var tip: String = "Requires Shield 2 and purchase. This rule waits until learned." if locked else ui.action_help(a)
				ui.row(a.id.capitalize(),"Unlearned" if locked else "",set_action.bind(a),tip,locked and not options.allow)
		"targets":
			ui.heading = "Choose target"
			for key in (["lowest","tank","self"] if actions[draft.action].behavior == "heal" else ["enemy"]):
				ui.row(ui.target_label(key),"",set_target.bind(key))
		"condition":
			condition_rows()
		"kinds":
			ui.heading = "Condition type"
			for key in ["always","hp_below","mana_at_least","stamina_at_least","targeting_other","all","any"]:
				if (key == "always" and path.size()) or (key in ["all","any"] and path.size() >= 32):
					continue
				ui.row(key.capitalize(),"Group" if key in ["any","all"] else "",change.bind(key))

func load_copy_from_menu() -> void:
	ui.back()
	load_copy(ui.book.presets[selected_preset])

func condition_rows() -> void:
	var branch := node()
	ui.heading = "Condition" if path.is_empty() else "Nested condition · %d" % path.size()
	var key: String = "always" if branch.is_empty() else branch.keys()[0]
	ui.row("Type",key.capitalize(),ui.push.bind("kinds"))
	if group(branch):
		var children: Array = branch.values()[0]
		for i in children.size():
			ui.row("Clause %d" % (i+1),describe(children[i]),open_child.bind(i),describe(children[i]))
		ui.row("+   Add clause","",add_child)
	elif key != "always":
		ui.row("Value",describe(branch),adjust.bind(1),"Left / right to adjust",false,adjust)
		if key != "targeting_other":
			ui.row("Decrease by 5","−5",adjust.bind(-5))
			ui.row("Increase by 5","+5",adjust.bind(5))
	if path.size():
		var index: int = path.pop_back()
		var siblings: Array = node().values()[0]
		path.append(index)
		if siblings.size() > 1:
			ui.row("Remove clause","",remove_child)
	ui.row("Done","",ui.back)

extends Node

@export var fixture: EncounterSpec
@export var combat_seed := 1

func _ready() -> void:
	var trace := false
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--seed="):
			combat_seed = arg.get_slice("=",1).to_int()
		trace = trace or arg == "--trace"
	var fight := Battle.new(fixture,combat_seed)
	fight.run_until(120000)
	print("Classless Dungeon  |  Weigh House  |  Seed ",combat_seed)
	for event in fight.events:
		if trace:
			print(JSON.stringify(event))
		elif event.event == "practice" and event.level > event.previous:
			print("%6.2fs  %-8s  %s reaches %s %d" % [event.ms/1000.0,"level",event.actor,event.skill,event.level])
		elif event.event in ["aggro","heal","down","pickup","error","grace"]:
			print("%6.2fs  %-8s  %s -> %s  %s" % [event.ms/1000.0,event.event,event.actor,
				event.get("target",""),event.get("reason",event.get("amount",""))])
	print("Outcome: ",fight.outcome if fight.outcome else "timeout"," at ",fight.ms/1000.0,"s")
	for member in fight.party:
		print("%-8s  HP %3.0f/%3.0f   MP %3.0f   STA %3.0f   XP %3.0f   practice %s" %
			[member.id,member.hp,member.max_hp(),member.mana,member.stamina,member.progress.character_xp,member.progress.earned])
	get_tree().quit(0 if fight.outcome in ["victory","wipe"] else 1)

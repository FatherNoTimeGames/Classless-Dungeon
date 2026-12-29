extends SceneTree

## Optional balance sample of fresh, uncontrolled parties.
func _init() -> void:
	var spec := preload("res://content/brute.tres")
	var profiles := {"Ironclad Brute":spec.enemy,"Ember Caster":preload("res://content/ember.tres")}
	var successes := 0
	var reveals := 0
	var casualties := 0
	var elapsed := 0
	var combat := 0
	var fastest := 999999
	var slowest := 0
	for seed_id in 100:
		var run := Expedition.new(FloorPlan.new(),spec,profiles,seed_id,Playbook.new().options)
		for i in 15000:
			if run.finished: break
			run.step()
		if run.battle.outcome=="success":
			successes += 1
			elapsed += run.battle.ms
			combat += run.combat_ms
			fastest = mini(run.battle.ms,fastest)
			slowest = maxi(run.battle.ms,slowest)
		else: print("Seed ",seed_id," · ",run.battle.outcome," · ",run.headline)
		if run.battle.tank.progress.skill("shield")>=2: reveals+=1
		if run.battle.party.any(func(m): return m.hp<=0): casualties+=1
	print("Seeds 0–99 · success ",successes," · Shield 2 ",reveals," · runs with downed members ",casualties)
	if successes:
		print("Mean %.2f s · combat %.2f s · range %.2f–%.2f s" % [elapsed*0.001/successes,combat*0.001/successes,fastest*0.001,slowest*0.001])
	quit()

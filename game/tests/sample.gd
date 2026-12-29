extends SceneTree

const SPEC: EncounterSpec = preload("res://content/brute.tres")
const RUNS := 100

func _initialize() -> void:
	for threshold in [70,85]:
		var wins := 0
		var healed := 0
		var cast := 0
		var first_heal_seed := -1
		var duration := 0.0
		var switched := 0
		var unlocked := 0
		var grace := 0
		var lowest := 1.0
		var low_time := 120000
		var high_time := 0
		var practice := [0.0,0.0,0.0]
		for n in RUNS:
			var b := Battle.new(SPEC,n)
			b.party[1].rules[2].condition.hp_below = threshold
			b.run_until(120000)
			wins += int(b.outcome == "victory")
			if b.outcome.is_empty():
				printerr("Timeout at seed ",n)
				quit(1)
				return
			low_time = mini(b.ms,low_time)
			high_time = maxi(b.ms,high_time)
			duration += b.ms
			unlocked += int(b.tank.progress.skill("shield") >= 2)
			var healed_once := false
			var cast_once := false
			var grace_once := false
			var changed := false
			for event in b.events:
				if event.event == "heal" and event.amount > 0:
					healed_once = true
					if first_heal_seed == -1:
						first_heal_seed = n
				if event.event == "casting":
					cast_once = true
				if event.event == "grace" and event.target != "":
					grace_once = true
				if event.event == "aggro" and event.target != b.tank.id:
					changed = true
				if event.event == "strike" and event.actor == b.enemy.id:
					lowest = minf(lowest,event.hp / b.units[event.target].max_hp())
			healed += int(healed_once)
			cast += int(cast_once)
			grace += int(grace_once)
			switched += int(changed)
			for i in 3:
				var a := b.party[i]
				practice[i] += a.progress.earned.get(a.data.weapon.skill,0.0)/RUNS
		print("Threshold ",threshold,"% / ",RUNS," seeds, wins ",wins,", mean s ",duration/RUNS/1000,
			", range ms ",low_time,"-",high_time,", min HP fraction ",lowest)
		print("Target changed ",switched,", cast ",cast,", effective heal ",healed,", first healing seed ",first_heal_seed,
			", grace ",grace,", Shield 2 ",unlocked,", mean weapon XP ",practice)
	quit()

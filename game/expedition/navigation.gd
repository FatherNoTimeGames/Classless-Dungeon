class_name RouteKnowledge
extends RefCounted

## This planner receives observations only. Unexplored doorway IDs are opaque.
const MODES := ["Objective","Balanced","Thorough"]
var chart := {}
var visited := {}
var doors := {}
var exit_seen := 0
var rng := RandomNumberGenerator.new()
var trace: Array[Dictionary] = []

func _init(nav_seed: int,layout: String,memory: Dictionary = {}) -> void:
	rng.seed = nav_seed
	chart = memory.get(layout,{}).duplicate(true)
	memory[layout] = chart

func observe(id: int,title: String,center: Vector2,visible: Array,is_exit: bool) -> void:
	visited[id] = true
	var links := {}
	for door in visible:
		if door.open:
			links[door.to] = true
	chart[id] = {"title":title,"center":center,"links":links}
	doors[id] = visible.duplicate(true)
	if is_exit: exit_seen = id

## Search visited rooms for all reachable unexplored doors, keeping the
## shortest revealed return path to each. Never read geometry across a frontier.
func choose(here: int,done: bool,mode: int,condition: float,caution: int) -> Dictionary:
	var queue := [here]
	var paths := {here:[]}
	var candidates := []
	while queue:
		var room: int = queue.pop_front()
		var via: Array = paths[room]
		if room == exit_seen and done:
			candidates.append({"path":via,"score":1000-via.size(),"label":chart[room].title,"why":"Known exit"})
		for edge in doors[room]:
			if not edge.open: continue
			var to: int = edge.to
			var path := via+[to]
			if to in visited:
				if not paths.has(to):
					paths[to] = path
					queue.append(to)
				continue
			var label: String = edge.name if edge.name else chart.get(to,{}).get("title","Uncharted")
			var score := 100
			var why := "Unexplored passage"
			if not done and edge.hint=="objective":
				score = 1500
				why = "Follow the objective sign"
			elif edge.hint=="exit":
				score = 1000 if done else 0
				why = "Follow the exit sign" if done else "Objective outstanding"
			elif mode==2:
				score = 1200
				why = "Explore remaining branches"
			elif mode==1 and edge.hint=="branch" and via.is_empty():
				var threshold := [0.35,0.65,0.85][caution] as float
				score = 1100 if condition>=threshold else 90
				why = "Party fit for detour" if score>1000 else "Conserve resources"
			candidates.append({"path":path,"score":score-via.size(),"label":edge.bearing+" · "+label,"why":why})
	var best := -100000
	var tied := []
	for choice in candidates:
		if choice.score > best:
			best = choice.score
			tied.clear()
		if choice.score==best: tied.append(choice)
	var index := rng.randi_range(0,tied.size()-1) if tied.size()>1 else 0
	var pick: Dictionary = tied[index] if tied else {"path":[],"label":"","why":"No reachable unexplored passage"}
	var result := {"from":here,"mode":mode,"options":candidates,"ties":tied.size(),"index":index,
		"health":condition,"risk":caution,"next":pick.path[0] if pick.path else 0,"why":pick.why,"label":pick.label}
	if pick.path.size()>1:
		result.label = chart[result.next].title
		result.why = "Backtrack · "+pick.why
	trace.append(result)
	return result

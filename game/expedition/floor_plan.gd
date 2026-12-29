class_name FloorPlan
extends Resource

## Ground geometry and mission truth. Only observe() supplies facts to the planner.
@export var source: JSON = preload("res://content/bellworks.json")
@export var mission_id := "ledger"
@export var detection_metres := 8.0
@export var actor_radius := 0.35
@export var look_seconds := 1.8
var layout_id: String
var rooms := {}
var passages := {}
var mission: Dictionary
var closed := {}
var encounters := {}
var signs := {}
var entry: int
var goal: int
var exit_room: int

class Chamber:
	var id: int
	var title: String
	var center: Vector2
	var area: Rect2
	func _init(row: Array) -> void:
		id = int(row[0])
		title = row[1]
		center = Vector2(row[2],row[3])
		var size := Vector2(row[4],row[5])
		area = Rect2(center-size/2,size)

func load_map(data: Dictionary) -> String:
	rooms.clear()
	passages.clear()
	encounters.clear()
	signs.clear()
	closed.clear()
	mission = {}
	if not data.get("layout") is Dictionary or not data.get("missions") is Dictionary: return "Missing floor or mission data"
	if detection_metres<=0 or look_seconds<0 or actor_radius<=0: return "Invalid travel tuning"
	var layout: Dictionary = data.layout
	for field in ["rooms","portals","passages"]:
		if not layout.get(field) is Array: return "Missing "+field
	if not layout.get("id") is String or not data.missions.get("missions") is Array: return "Missing layout ID or missions"
	layout_id = layout.id
	if layout_id != data.missions.get("layout"): return "Incorrect layout"
	for row in layout.rooms:
		if not row is Array or row.size()!=6 or not row[1] is String: return "Invalid room"
		var room := Chamber.new(row)
		if room.id<=0 or room.id in rooms or not room.area.has_area(): return "Invalid room geometry or ID"
		rooms[room.id] = room
		passages[room.id] = {}
	for edge in layout.passages:
		if not edge is Array or edge.size()<2: return "Malformed connection"
		var a := int(edge[0])
		var b := int(edge[1])
		if a not in rooms or b not in rooms or a==b or b in passages[a]: return "Invalid passage"
		var offset: Vector2 = rooms[a].center-rooms[b].center
		if edge.size()!=3 or offset==Vector2.ZERO or offset.x*offset.y != 0 or edge[2]<=actor_radius*2: return "Passage lacks clearance"
		passages[a][b] = float(edge[2])
		passages[b][a] = float(edge[2])
	var portals := {}
	for id in layout.portals:
		portals[int(id)] = true
		if int(id) not in rooms: return "Unknown portal"
	for record in data.missions.missions:
		if record is Dictionary and record.get("id") == mission_id: mission = record.duplicate(true)
	if mission.is_empty(): return "Unknown mission"
	for key in ["entry","goal","exit","closed","chests","encounters","name"]:
		if not mission.has(key): return "Missing mission field "+key
	if not mission.closed is Array or not mission.chests is Array or not mission.encounters is Dictionary: return "Malformed mission bindings"
	entry = int(mission.entry)
	goal = int(mission.goal)
	exit_room = int(mission.exit)
	if entry not in portals or exit_room not in portals: return "Invalid portal"
	for edge in mission.closed:
		if not edge is Array or edge.size()<2: return "Malformed connection"
		var a := int(edge[0])
		var b := int(edge[1])
		if a not in rooms or b not in passages[a]: return "Invalid closure"
		closed[Vector2i(a,b)] = true
		closed[Vector2i(b,a)] = true
	for key: String in mission.encounters:
		if not key.is_valid_int() or not mission.encounters[key] is Array: return "Invalid encounter"
		encounters[int(key)] = mission.encounters[key]
	for marker in mission.get("signs",[]):
		if not marker is Dictionary or not marker.has_all(["room","toward","kind","text"]): return "Malformed sign"
		var a := int(marker.room)
		var b := int(marker.toward)
		if not open(a,b) or marker.kind not in ["objective","exit","branch"]: return "Invalid sign"
		if not signs.has(a): signs[a] = {}
		signs[a][b] = marker
	var seen := {entry:true}
	var queue := [entry]
	while queue:
		var a: int = queue.pop_front()
		for b in passages[a]:
			if open(a,b) and not seen.has(b):
				queue.append(b)
				seen[b] = true
	for id in [goal,exit_room]+mission.chests+encounters.keys()+signs.keys():
		if int(id) not in seen: return "Unreachable room %s" % id
	return ""

func open(a: int,b: int) -> bool:
	return passages.has(a) and passages[a].has(b) and not closed.has(Vector2i(a,b))

func direction(a: int,b: int) -> Vector2:
	return rooms[a].center.direction_to(rooms[b].center)

func observe(room: int) -> Array:
	var result := []
	for id in passages[room]:
		var vec := direction(room,id)
		var label: String = {Vector2.LEFT:"West",Vector2.RIGHT:"East",Vector2.UP:"North",Vector2.DOWN:"South"}[vec]
		var marker: Dictionary = signs.get(room,{}).get(id,{})
		result.append({"to":id,"open":open(room,id),"direction":vec,"bearing":label,
			"hint":marker.get("kind",""),"name":marker.get("text","")})
	return result

func playable_issue() -> String:
	if not mission.get("brief") is String: return "Mission brief required"
	for group in ["interaction","box","reward"]:
		if not mission.get(group) is Dictionary: return "Missing "+group+" data"
	var action: Dictionary = mission.interaction
	if not action.has_all(["label","seconds","exitSeconds"]) or min(action.seconds,action.exitSeconds)<0: return "Invalid interaction"
	if not mission.box.has_all(["label","seconds","item","tier"]) or mission.box.seconds<0: return "Invalid chest"
	if not mission.reward.has_all(["item","tier","dex","xp"]) or mission.reward.xp<0: return "Invalid completion reward"
	return ""

class_name RoomMiniature
extends Node2D

## One stable foot pivot per unit. A texture replaces only the drawing child.
var actor: Fighter
var sprite := Sprite2D.new()
var plate_height := 80.0

func setup(u: Fighter, texture: Texture2D = null, shift := Vector2.ZERO, height := 80.0) -> void:
	actor = u
	add_child(sprite)
	sprite.texture = texture
	sprite.centered = false
	plate_height = height
	if texture:
		sprite.position = Vector2(-texture.get_width()*0.5,-texture.get_height())+shift
		plate_height = maxf(height,-sprite.position.y+8)

func _draw() -> void:
	if not sprite.texture: sketch(RoomInk.new(self))

func sketch(d: RoomInk) -> void:
	var pale := Color("d3e3e5") if not actor.enemy else Color("ffbb89")
	var cloth := Color("416779") if not actor.enemy else Color("843938")
	var shade := Color("19232b")
	var gold := Color("f9cf85")
	var hood := actor.id in ["healer","ember"]
	d.poly([Vector2(-9,-44),Vector2(10,-44),Vector2(21,-5),Vector2(6,-2),Vector2(0,-8),Vector2(-16,-2)],shade)
	d.poly([Vector2(-10,-43),Vector2(9,-43),Vector2(18,-9),Vector2(-15,-5)],cloth)
	d.poly([Vector2(0,-42),Vector2(7,-37),Vector2(10,-10),Vector2(-4,-7)],shade)
	d.poly([Vector2(-17,-31),Vector2(-12,-44),Vector2(3,-48),Vector2(16,-40),Vector2(14,-33),Vector2(0,-29)],pale)
	d.poly([Vector2(-11,-42),Vector2(-7,-57),Vector2(2,-63),Vector2(12,-54),Vector2(10,-40)],cloth if hood else pale)
	d.poly([Vector2(-7,-43),Vector2(-4,-52),Vector2(4,-56),Vector2(9,-49),Vector2(8,-41)],shade)
	d.line(Vector2(0,-48),Vector2(7,-48),gold,2)
	d.line(Vector2(-9,-22),Vector2(10,-24),gold,3)
	if hood:
		d.line(Vector2(20,-2),Vector2(23,-56),gold,3)
		d.oval(Vector2(23,-58),Vector2(7,7),gold,2)
		d.poly([Vector2(23,-67),Vector2(27,-58),Vector2(23,-52),Vector2(19,-58)],Color("ff743c") if actor.enemy else Color("9afee1"))
		d.line(Vector2(10,-31),Vector2(21,-35),pale,5)
	else:
		d.line(Vector2(11,-17),Vector2(30,-62),gold,4)
		if actor.enemy:
			d.poly([Vector2(16,-62),Vector2(19,-69),Vector2(46,-58),Vector2(42,-48)],pale)
		else:
			d.poly([Vector2(11,-32),Vector2(34,-69),Vector2(24,-29)],pale)
			d.line(Vector2(8,-35),Vector2(27,-27),gold,4)
		if actor.id == "tank":
			d.poly([Vector2(-21,-36),Vector2(-9,-39),Vector2(4,-34),Vector2(3,-16),Vector2(-9,-7),Vector2(-20,-15)],gold)
			d.poly([Vector2(-18,-33),Vector2(-9,-36),Vector2(1,-32),Vector2(0,-18),Vector2(-9,-11),Vector2(-17,-17)],cloth)
			d.line(Vector2(-9,-34),Vector2(-9,-15),pale,3)

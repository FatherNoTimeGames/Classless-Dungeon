class_name RoomInk
extends RefCounted

var surface: CanvasItem
var font: Font
var trace := false
var svg := ""
var offset := Vector2.ZERO

func _init(item: CanvasItem) -> void:
	surface = item

func box(x: float,y: float,w: float,h: float,c: Color) -> void:
	if trace:
		svg += '<rect x="%f" y="%f" width="%f" height="%f" fill="#%s" opacity="%f"/>' % [x+offset.x,y+offset.y,w,h,c.to_html(false),c.a]
	else:
		surface.draw_rect(Rect2(x,y,w,h),c)

func line(a: Vector2,b: Vector2,c: Color,w := 1.0) -> void:
	if trace:
		svg += '<line x1="%f" y1="%f" x2="%f" y2="%f" stroke="#%s" stroke-width="%f" opacity="%f"/>' % [a.x+offset.x,a.y+offset.y,b.x+offset.x,b.y+offset.y,c.to_html(false),w,c.a]
	else:
		surface.draw_line(a,b,c,w,true)

func poly(points: PackedVector2Array,c: Color) -> void:
	if trace:
		svg += '<polygon fill="#%s" opacity="%f" points="' % [c.to_html(false),c.a]
		for p in points: svg += '%f,%f ' % [p.x+offset.x,p.y+offset.y]
		svg += '"/>'
	else:
		surface.draw_colored_polygon(points,c)

func oval(p: Vector2,r: Vector2,c: Color,stroke := 0.0) -> void:
	var pts := PackedVector2Array()
	for i in 64:
		pts.append(p+Vector2.from_angle(TAU*i/64.0)*r)
	if stroke:
		if trace:
			for i in pts.size(): line(pts[i-1],pts[i],c,stroke)
		else:
			pts.append(pts[0])
			surface.draw_polyline(pts,c,stroke,true)
	else: poly(pts,c)

func text(x: float,y: float,s: String,c: Color,size := 18,w := 500.0,align: int = HORIZONTAL_ALIGNMENT_LEFT) -> void:
	if not font: font = ThemeDB.fallback_font
	if font.get_string_size(s,HORIZONTAL_ALIGNMENT_LEFT,-1,size).x > w:
		while s and font.get_string_size(s+"…",HORIZONTAL_ALIGNMENT_LEFT,-1,size).x > w: s = s.left(-1)
		s += "…"
	if trace:
		var dx := [0.0,w/2.0,w][align] as float
		svg += '<text x="%f" y="%f" text-anchor="%s" font-size="%d" fill="#%s">%s</text>' % [x+dx,y,["start","middle","end"][align],size,c.to_html(false),s.xml_escape()]
	else:
		surface.draw_string(font,Vector2(x,y),s,align as HorizontalAlignment,w,size,c)

func meter(x: float,y: float,w: float,h: float,value: float,c: Color) -> void:
	box(x,y,w,h,Color("070e14"))
	box(x,y,w*clampf(value,0,1),h,c)

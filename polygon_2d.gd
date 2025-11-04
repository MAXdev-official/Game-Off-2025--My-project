extends Polygon2D

@export var amplitude := 15.0
@export var wavelength := 80.0
@export var speed := 2.0
@export var width := 3000.0
@export var height := 400.0
@export var color_top := Color.from_string("#4da6ff", Color.BLUE)
@export var color_bottom := Color.from_string("#1a66cc", Color.DARK_BLUE)

var time := 0.0

func _ready():
	color = color_top

func _process(delta):
	time += delta * speed
	var points = []
	var step = 10
	for x in range(0, int(width), step):
		var y = sin((x / wavelength) + time) * amplitude
		points.append(Vector2(x, y))
	points.append(Vector2(width, height))
	points.append(Vector2(0, height))
	polygon = PackedVector2Array(points)

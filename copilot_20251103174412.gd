# scripts/Boat.gd
extends Node2D

@export var sway_amplitude := 1.0
@export var sway_speed := 1.5

var _time := 0.0

func _process(delta):
	_time += delta * sway_speed
	rotation = deg_to_rad(sway_amplitude * sin(_time))

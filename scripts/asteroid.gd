extends RigidBody2D

class_name Asteroid

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var random_force_x = get_random_force(100.0)
	var random_force_y = get_random_force()
	var impulse := Vector2(random_force_x, random_force_y)
	apply_impulse(impulse)

func get_random_force(force_range := 50.0) -> float:
	return randf_range(-force_range, force_range)

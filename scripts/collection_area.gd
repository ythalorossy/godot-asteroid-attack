extends Area2D

@export var collect_sound_effect: AudioStream:
	get:
		# Fallback to the node's stream if not explicitly set in inspector
		return collect_sound_effect if collect_sound_effect else $CollectSound.stream

func _on_body_entered(body: Node2D) -> void:
	
	# Code safety check: only run if a sound file was put in the Inspector
	if not collect_sound_effect:
		push_error("Missing collect_sound_effect in Inspector for: ", name)
		return
	
	if body is Asteroid:
		# 1. Save the position and destroy the asteroid
		var explosion_position: Vector2 = body.global_position
		body.queue_free()
		
		# 2. Spawn a self-destructive 2D sound at that exact spot
		var temp_player := AudioStreamPlayer2D.new()
		temp_player.stream = collect_sound_effect
		temp_player.global_position = explosion_position
		
		# 3. Add to scene, play, and auto-delete when done
		get_tree().current_scene.add_child(temp_player)
		temp_player.play()
		temp_player.finished.connect(temp_player.queue_free)
		
		# Add the score
		ScoreManager.add(1)
	else:
		print("Ignored unexpected collision with: {node_name}".format({"node_name": body.name}))

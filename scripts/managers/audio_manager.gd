extends Node

signal music_changed(is_on: bool)
signal music_volume_changed(volume: float)

# Cleaned up setter; default getter is automatic in Godot 4
var is_playing: bool = true:
	set(value):
		if is_playing == value: return # Optimization: Do nothing if value hasn't changed
		is_playing = value
		music_changed.emit(is_playing)

var music_volume: float = 50.0:
	set(volume):
		music_volume = volume
		music_volume_changed.emit(volume)

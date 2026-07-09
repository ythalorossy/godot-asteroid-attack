extends Node

@onready var audio_manager: Node = AudioManager
@onready var music_player: AudioStreamPlayer = $Music

func _ready() -> void:
	audio_manager.music_changed.connect(_on_music_changed)
	audio_manager.music_volume_changed.connect(_on_music_volume_changed)
	_on_music_changed(audio_manager.is_playing)
	
func _on_music_changed(is_music_playing: bool) -> void:
	if is_music_playing:
		music_player.play()
	else:
		music_player.stop()

func _on_music_volume_changed(volume: float) -> void:
	# Normalize the 0-100 scale to a 0.0-1.0 scale
	var linear_volume: float = volume / 100.0
	
	# Convert to decibels and apply it to the player
	music_player.volume_db = linear_to_db(linear_volume)

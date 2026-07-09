extends CanvasLayer

@onready var score_manager: Node = ScoreManager
@onready var audio_manager: Node = AudioManager

func _ready() -> void:
	# Score
	score_manager.score_changed.connect(_on_score_changed)
	_on_score_changed(score_manager.score)
	
	# Fix: Sync UI state without triggering the toggle signal recursively
	$MusicCheck.set_pressed_no_signal(audio_manager.is_playing)
	$MusicCheck.toggled.connect(_on_check_music_toggled)
	
	# Music Volume Slider
	$MusicVolumeHSlider.value_changed.connect(_on_music_volume_changed)
	
func _on_score_changed(new_score: int) -> void:
	$ScoreLabel.text = "Score: %d" % new_score

func _on_check_music_toggled(is_playing: bool) -> void:
	audio_manager.is_playing = is_playing
	$MusicVolumeHSlider.visible = is_playing

func _on_music_volume_changed(volume: int) -> void:
	audio_manager.music_volume =  min(max(volume, 0), 100)

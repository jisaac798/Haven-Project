extends Node

var ambient_music: AudioStreamPlayer
var menu_music: AudioStreamPlayer

func _ready() -> void:
	ambient_music = AudioStreamPlayer.new()
	ambient_music.stream = load("res://assets/Audio/Envioroment_sound.ogg")
	ambient_music.volume_db = -15.0
	if ambient_music.stream is AudioStreamOggVorbis:
		(ambient_music.stream as AudioStreamOggVorbis).loop = true
	add_child(ambient_music)
	if ambient_music.stream:
		ambient_music.play()
	menu_music = AudioStreamPlayer.new()
	menu_music.stream = load("res://assets/Audio/Menu_sound.ogg")
	menu_music.volume_db = -10.0
	add_child(menu_music)

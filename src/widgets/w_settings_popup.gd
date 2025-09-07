extends MarginContainer

@onready var btn_audio: TextureButton = %btn_audio
@onready var slider_audio: HSlider = %slider_audio
@onready var btn_music: TextureButton = %btn_music
@onready var slider_music: HSlider = %slider_music

var is_open_audio : bool = false
var is_open_music : bool = false

const AUDIO_OFF = preload("res://assets/textures/widgets/icons/audioOff.png")
const AUDIO_ON = preload("res://assets/textures/widgets/icons/audioOn.png")
const MUSIC_OFF = preload("res://assets/textures/widgets/icons/musicOff.png")
const MUSIC_ON = preload("res://assets/textures/widgets/icons/musicOn.png")

signal confirm_pressed

func _ready() -> void:
	slider_audio.value_changed.connect(_on_slider_audio_value_changed)
	slider_music.value_changed.connect(_on_slider_music_value_changed)
	btn_audio.pressed.connect(_on_btn_audio_pressed)
	btn_music.pressed.connect(_on_btn_music_pressed)
	slider_audio.value = AudioServer.get_bus_volume_db(AudioServer.get_bus_index("SFX"))
	slider_music.value = AudioServer.get_bus_volume_db(AudioServer.get_bus_index("BGM"))
	set_audio()
	set_music()

func _on_slider_audio_value_changed(value : float) -> void:
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("SFX"), value)

func _on_slider_music_value_changed(value : float) -> void:
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("BGM"), value)

func set_audio() -> void:
	btn_audio.texture_normal = AUDIO_ON if is_open_audio else AUDIO_OFF
	AudioServer.set_bus_mute(AudioServer.get_bus_index("SFX"), !is_open_audio)

func set_music() -> void:
	btn_music.texture_normal = MUSIC_ON if is_open_music else MUSIC_OFF
	AudioServer.set_bus_mute(AudioServer.get_bus_index("BGM"), !is_open_music)

func _on_btn_audio_pressed() -> void:
	is_open_audio = not is_open_audio
	set_audio()

func _on_btn_music_pressed() -> void:
	is_open_music = not is_open_music
	set_music()

func _on_texture_button_pressed() -> void:
	confirm_pressed.emit()

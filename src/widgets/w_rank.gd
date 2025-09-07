extends MarginContainer

@onready var lab_empty: Label = %lab_empty
@onready var real_medal: MarginContainer = %real_medal
@onready var lab_name: Label = %lab_name
@onready var lab_score: Label = %lab_score
@onready var tr_medal: TextureRect = $real_medal/HBoxContainer/tr_medal

@export var medal_texture : Texture = null

func _ready() -> void:
	tr_medal.texture = medal_texture

func update_rank(name : String, score : int) -> void:
	if score!= null and score != 0:
		lab_empty.hide()
		real_medal.show()
		lab_name.text = "name: " + name
		lab_score.text = "score: " + str(score)
	else:
		lab_empty.show()
		real_medal.hide()

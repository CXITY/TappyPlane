extends Node2D

@onready var plane: CharacterBody2D = %plane
@onready var audio_game_over: AudioStreamPlayer = $audio_game_over
@onready var game_state_machine: GameStateMachine = %GameStateMachine
@onready var ui_layer: CanvasLayer = %UILayer

@export var min_spawn_rock_time : float = 1.0
@export var max_spawn_rock_time : float = 3.0

const ROCK = preload("res://src/entities/rock.tscn") # 预加载场景
const PLANE = preload("res://src/entities/plane.tscn")

var current_score : int = 0
var timer : Timer = Timer.new()
var score_timer : Timer = Timer.new()

func _ready() -> void:
	game_state_machine.lanch()
	#retry_game()

## 初始化
func init_game() -> void:
	RankBoard.load_rank_board()

func ready_game() -> void:
	ui_layer.ready_game()

## 开始新游戏
func new_game() -> void:
	game_state_machine.set_value("is_new_game", true)

## 重置游戏
func retry_game() -> void:
	if not plane:
		plane = PLANE.instantiate()
		plane.position = Vector2(72,152)
		add_child(plane)
	timer.timeout.connect(_on_timer_timeout)
	timer.wait_time = randf_range(min_spawn_rock_time, max_spawn_rock_time)
	self.add_child(timer)
	timer.one_shot = true
	timer.start()
	current_score = 0
	#game_form.update_score_display(current_score)
	ui_layer.update_score_display(current_score)
	score_timer.timeout.connect(_on_score_timer)
	score_timer.wait_time = 1
	self.add_child(score_timer)
	score_timer.start()
	#game_form.retry_game()
	ui_layer.retry_game()
	$Background.retry_game()
	get_tree().paused = false

## 退出游戏
func exit_game() -> void:
	game_state_machine.set_value("is_quit_game", true)

## 退出程序
func end_game() -> void:
	get_tree().quit()

func _process(delta: float) -> void:
	if not plane:
		return
	if plane.position.y <= 0 or plane.position.y >= get_viewport_rect().size.y:
		game_over()

func spwan_rock() -> void:
	var random_choice : int = randf_range(0, 2)
	var rock : Node2D = ROCK.instantiate()
	rock.rock_entered.connect(_on_rock_entered)
	if random_choice == 0:
		rock.position = Vector2(632, randf_range(216, 316))
	else:
		rock.rotation_degrees = 180
		rock.position = Vector2(632, randf_range(20, 116))
	self.add_child(rock)

## 游戏失败
func game_over() -> void:
	get_tree().paused = true
	plane.queue_free()
	for rock in get_tree().get_nodes_in_group("rock"):
		rock.queue_free()
	#game_form.game_over()
	if RankBoard.check_rank_board(current_score):
		ui_layer.show_name_input_popup()
	else:
		ui_layer.game_over()
	audio_game_over.play()

func _on_timer_timeout() -> void:
	spwan_rock()
	timer.wait_time = randf_range(min_spawn_rock_time, max_spawn_rock_time)
	timer.start()


func _on_rock_entered() -> void:
	game_over()

func _on_score_timer() -> void:
	current_score += 1
	ui_layer.update_score_display(current_score)

func _on_ui_layer_btn_new_game_pressed() -> void:
	new_game()

func _on_ui_layer_btn_quit_game_pressed() -> void:
	exit_game()

func _on_game_form_w_name_input_popup_confirm(playername: String) -> void:
	if RankBoard.check_rank_board(current_score):
		RankBoard.update_rank_board(playername, current_score)

func _on_ui_layer_game_form_retry_game_pressed() -> void:
	game_state_machine.set_value("is_retry_game", true)

func _on_ui_layer_gane_form_quit_game_pressed() -> void:
	game_state_machine.set_value("is_over_game", true)

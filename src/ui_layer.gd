extends CanvasLayer

@onready var game_form: Control = %GameForm
@onready var menu_form: Control = %MenuForm

signal btn_new_game_pressed
signal btn_quit_game_pressed
signal w_name_input_popup_confirm(playername : String)
signal game_form_retry_game_pressed
signal gane_form_quit_game_pressed

func ready_game() -> void:
	menu_form.show()
	game_form.hide()

func retry_game() -> void:
	menu_form.hide()
	game_form.show()
	game_form.retry_game()

func game_over() -> void:
	game_form.game_over()

func update_score_display(current_score : int) -> void:
	game_form.update_score_display(current_score)

## 提示玩家更新排行榜ui
func show_name_input_popup() -> void:
	game_form.show_name_input_popup()

func _on_menu_form_btn_new_game_pressed() -> void:
	btn_new_game_pressed.emit()

func _on_menu_form_btn_quit_game_pressed() -> void:
	btn_quit_game_pressed.emit()

func _on_game_form_w_name_input_popup_confirm(playername: String) -> void:
	w_name_input_popup_confirm.emit(playername)

func _on_game_form_quit_pressed() -> void:
	gane_form_quit_game_pressed.emit()

func _on_game_form_ready_pressed() -> void:
	game_form_retry_game_pressed.emit()

extends BaseStateMachine
class_name GameStateMachine

## 游戏流程状态机:负责管理整个游戏的流程

## 游戏流程状态枚举
enum GAME_STATE_TYPE {
	INIT,     ## 初始化阶段
	READY,    ## 准备阶段 MenuForm
	PLAYING,  ## 初游戏中阶段
	PAUSE,    ## 暂停阶段
	END,      ## 结束阶段
}

class InitState:
	extends BaseState

	func enter(_msg : Dictionary = {}) -> void:
		agent.init_game()
		transition_to(GAME_STATE_TYPE.READY)

## 准备状态,显示MenuForm
class ReadyState:
	extends BaseState
	var is_new_game : bool  = false
	var is_quit_game : bool  = false

	func enter(_msg : Dictionary = {}) -> void:
		agent.ready_game()

	func exit() -> void:
		state_machine.set_value("is_new_game", false)
		state_machine.set_value("is_quit_game", false)

	func update(delta: float) -> void:
		if state_machine.has_value("is_new_game"):
			is_new_game = state_machine.get_value("is_new_game")
		if state_machine.has_value("is_quit_game"):
			is_quit_game = state_machine.get_value("is_quit_game")
		if is_new_game:
			transition_to(GAME_STATE_TYPE.PLAYING)
		if is_quit_game:
			transition_to(GAME_STATE_TYPE.END)

## 实际的游戏状态
class PlayingState:
	extends BaseState
	var is_over_game : bool = false
	var is_retry_game : bool = false

	func enter(_msg : Dictionary = {}) -> void:
		agent.retry_game()

	func exit() -> void:
		state_machine.set_value("is_over_game", false)
		state_machine.set_value("is_retry_game", false)

	func update(delta: float) -> void:
		if state_machine.has_value("is_over_game"):
			is_over_game = state_machine.get_value("is_over_game")
		if is_over_game:
			transition_to(GAME_STATE_TYPE.READY)
		if state_machine.has_value("is_retry_game"):
			is_retry_game = state_machine.get_value("is_retry_game")
		if is_retry_game:
			transition_to(GAME_STATE_TYPE.PLAYING)

class PauseState:
	extends BaseState

class EndState:
	extends BaseState

	func enter(_msg : Dictionary = {}) -> void:
		agent.end_game()

func _ready() -> void:
	add_status(GAME_STATE_TYPE.INIT, InitState.new(self))
	add_status(GAME_STATE_TYPE.READY, ReadyState.new(self))
	add_status(GAME_STATE_TYPE.PLAYING, PlayingState.new(self))
	add_status(GAME_STATE_TYPE.PAUSE, PauseState.new(self))
	add_status(GAME_STATE_TYPE.END, EndState.new(self))

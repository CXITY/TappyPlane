extends RefCounted
class_name BaseState

var state_machine = null
var agent : Node :
	get:
		assert(state_machine and state_machine.agent, "状态机或者代理不存在")
		return state_machine.agent
	set(value):
		agent = value

func _init(machine : BaseStateMachine) -> void:
	state_machine = machine

# 进入时可传入多个参数或者不传
func enter(_msg : Dictionary = {}) -> void:
	pass

func exit() -> void:
	pass

func update(delta: float) -> void:
	pass

func transition_to(state_index : int, msg : Dictionary = {}) -> void:
	state_machine.current_state.exit()
	state_machine.current_state_index = state_index
	state_machine.current_state.enter(msg)

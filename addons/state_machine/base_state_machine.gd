extends Node
class_name BaseStateMachine

# 状态标记码
var current_state_index : int
# 当前状态具体的值
var current_state : BaseState :
	get:
		return states[current_state_index]

# 维护所有状态的字典
var states : Dictionary = {}
## 代理
@export var agent : Node
# 当前状态机是否运行
var is_run : bool =false
# 状态机的所有参数
var values : Dictionary = {}

func _enter_tree() -> void:
	self.process_mode = Node.PROCESS_MODE_ALWAYS

func _process(delta: float) -> void:
	current_state.update(delta)

func lanch(state_index : int = 0) -> void:
	assert(agent, "代理不能为空")
	is_run = true
	#current_state = states[state_index]
	current_state.enter()

func add_status(state_type : int, state : BaseState) -> void:
	states[state_type] = state

func set_value(name : StringName, value : Variant) -> void:
	values[name] = value

func get_value(name : StringName) -> Variant:
	if values.has(name):
		return values[name]
	return null

func has_value(name : StringName) -> bool:
	return values.has(name)

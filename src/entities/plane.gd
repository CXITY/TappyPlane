extends CharacterBody2D

@export var min_tilt_angle : int = -45 # 最小倾斜角度
@export var max_tilt_angle : int = 45 # 最大倾斜角度
@export var flap_power = 175
@export var max_velocity_y = 250

@onready var audio_flap: AudioStreamPlayer = $audio_flap

func _physics_process(delta: float) -> void:
	# Add the gravity.
	velocity.y += get_gravity().y * delta

	# 设置当前的倾斜角度
	# 最开始get_gravity().y为0导致除以0了图片消失
	if get_gravity().y != 0:
		var velocity_ratio : float = velocity.y / get_gravity().y
		var tilt_angle = clamp(velocity_ratio * max_tilt_angle, min_tilt_angle, max_tilt_angle)
		self.rotation_degrees = tilt_angle
	
	move_and_slide()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("flap"):
		flap()

func flap() -> void:
	self.velocity.y = clamp(self.velocity.y - flap_power, max_velocity_y * -1, max_velocity_y) # 向上所以需要减取
	audio_flap.play()

extends CharacterBody2D

const SPEED = 200.0

signal rock_entered

func _physics_process(delta: float) -> void:
	self.velocity.x =  -SPEED
	move_and_slide()
	if position.x <= -56:
		queue_free()

func _on_area_2d_body_entered(body: Node2D) -> void:
	rock_entered.emit()

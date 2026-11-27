class_name AttackComponent
extends Node

@export var damage: int = 1
@export var couldown: float = 1

var timer: Timer

func _ready() -> void:
	timer = Timer.new()
	add_child(timer)
	timer.wait_time = couldown
	timer.one_shot = true

func attack(target: HurtboxComponent) -> void:
	if not timer.is_stopped(): return
	target.take_damage(damage)
	timer.start()

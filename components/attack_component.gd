class_name AttackComponent
extends Node

@export var damage: int = 1
@export var cooldown: float = 1.0

var _timer: Timer

func _ready() -> void:
	_timer = Timer.new()
	add_child(_timer)
	_timer.wait_time = cooldown
	_timer.one_shot = true

func is_ready() -> bool:
	return _timer.is_stopped()

func attack(target: HurtboxComponent) -> void:
	if not target: return
	if not is_ready(): return
	target.take_damage(damage)
	_timer.start()

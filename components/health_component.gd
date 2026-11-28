class_name HealthComponent
extends Node

signal died

@export var max_health: int = 10

var _dead: bool = false
var _health: int

var health: int:
	get: return _health
	set(_value): push_error("[ LOGG ] HealthComponent.health is read-only")


func _ready() -> void:
	_health = max_health


func is_dead() -> bool:
	return _dead


func heal(amount: int) -> void:
	if _dead: return
	_health = min(max_health,_health + amount)
	print("[ LOGG ] ", self, " regene ", amount, " HP and have ", _health, " HP")


func take_damage(amount: int) -> void:
	if _dead: return
	_health -= amount
	print("[ LOGG ] ", self, " take ", amount, " HP and have ", _health, " HP")
	if _health <= 0:
		_dead = true
		died.emit()
		print("[ LOGG ] ", self, " is dead")

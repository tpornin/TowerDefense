class_name HealthComponent
extends Node

signal died

@export var max_health: int = 10

var _dead: bool = false
var _health: int

func _ready() -> void:
	_health = max_health


func heal(amount: int) -> void:
	if _dead: return
	_health = min(max_health,_health + amount)
	print("[ LOGG ] ", self, " regene ", amount, " HP and have ", _health, " HP")


func take_damage(amount: int) -> void:
	if _dead: return
	_health -= amount
	print("[ LOGG ] ", self, " take ", amount, " HP and have ", _health, " HP")
	check_death()


func check_death() -> void:
	if _dead: return
	_dead = _health <= 0
	if _dead:
		died.emit()
		print("[ LOGG ] ", self, " is dead")

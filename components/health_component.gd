class_name HealthComponent

extends Node

@export var max_health: int = 10

var dead: bool = false

var health: int

signal died

func _ready() -> void:
	health = max_health


func heal(amount: int) -> void:
	if dead: return
	health = min(max_health,health + amount)
	print("[ LOGG ] Character regene ", amount, "HP and have ", health, "HP")


func take_damage(amount: int) -> void:
	if dead: return
	health -= amount
	print("[ LOGG ] Character take ", amount, "HP and have ", health, "HP")
	check_death()


func check_death() -> void:
	if dead: return
	dead = health <= 0
	if dead:
		died.emit()
		print("[ LOGG ] Character is dead")

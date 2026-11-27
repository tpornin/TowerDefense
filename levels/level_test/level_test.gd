extends Node2D

signal game_lose

@export var start_gold:int = 100
@export var start_health: int = 20

var game_over: bool = false
var gold_player: int
var health_player: int

func _ready() -> void:
	gold_player = start_gold
	health_player = start_health
	for child in get_children():
		if child is EnemyPath:
			child.died.connect(_on_died)
			child.arrived.connect(_on_arrived)

func _on_died(gold: int) -> void:
	if game_over: return
	gold_player += gold
	print("[ LOGG ] Player gain ", gold, " gold and have ", gold_player, " gold")

func _on_arrived(damage_player:  int) -> void:
	if game_over: return
	health_player -= damage_player
	check_death_player()
	print("[ LOGG ] Player lose ", damage_player, " HP and have ", health_player, " HP")

func check_death_player() -> void:
	if health_player <= 0:
		game_over = true
		game_lose.emit()

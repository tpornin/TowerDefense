class_name EnemyPath
extends Path2D

signal arrived(damage_player: int)
signal died(gold: int)

@export var wave_period: float = 2.0

# Pour l'insant on laisse, quand faudra importer d'autre enemis on changera
const ENEMY_SCENE: Resource = preload("res://enemies/enemy.tscn")

var _timer: Timer

func _ready() -> void:
	_timer = Timer.new()
	_timer.autostart = true
	_timer.wait_time = wave_period
	add_child(_timer)
	_timer.timeout.connect(_on_timeout)


func _on_timeout() -> void:
	var enemy: Enemy = ENEMY_SCENE.instantiate()
	add_child(enemy)
	enemy.died.connect(_on_enemy_died)
	enemy.arrived.connect(_on_enemy_arrived)

func _on_enemy_died(gold: int) -> void:
	died.emit(gold)

func _on_enemy_arrived(damage_player: int) -> void:
	arrived.emit(damage_player)

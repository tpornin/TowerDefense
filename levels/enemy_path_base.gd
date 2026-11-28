class_name EnemyPath
extends Path2D

signal arrived(damage_player: int)
signal died(gold: int)

@export var wave_period: float = 2.0

var timer: Timer

const ENEMY_SCENE: Resource = preload("res://enemies/enemy_base.tscn")

func _ready() -> void:
	timer = Timer.new()
	timer.autostart = true
	timer.wait_time = wave_period
	add_child(timer)
	timer.timeout.connect(_on_timeout)


func _on_timeout() -> void:
	var enemy = ENEMY_SCENE.instantiate()
	add_child(enemy)
	enemy.died.connect(_on_died)
	enemy.arrived.connect(_on_arrived)

func _on_died(gold: int) -> void:
	died.emit(gold)

func _on_arrived(damage_player) -> void:
	arrived.emit(damage_player)

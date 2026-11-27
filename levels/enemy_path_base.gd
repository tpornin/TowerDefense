class_name EnemyPath
extends Path2D

signal arrived(damage_player: int)
signal died(gold: int)

@onready var timer: Timer = $Timer

const enemy_scene = preload("res://enemies/enemy_base.tscn")

func _ready() -> void:
	timer.timeout.connect(_on_timeout)


func _process(delta: float) -> void:
	pass


func _on_timeout() -> void:
	var enemy = enemy_scene.instantiate()
	add_child(enemy)
	enemy.died.connect(_on_died)
	enemy.arrived.connect(_on_arrived)

func _on_died(gold: int):
	died.emit(gold)

func _on_arrived(damage_player) -> void:
	arrived.emit(damage_player)

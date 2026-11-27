class_name Enemy
extends PathFollow2D

signal died(gold: int)
signal arrived(damage_player: int)

@export var gold: int = 10
@export var speed: float = 100.0
@export var damage_player: int = 1

@onready var health_component: HealthComponent = $HealthComponent

func _ready() -> void:
	health_component.died.connect(_on_health_component_died)
	loop = false


func _physics_process(delta: float) -> void:
	progress += speed * delta
	if is_equal_approx(progress_ratio, 1.0):
		arrive()


func arrive() -> void:
	arrived.emit(damage_player)
	queue_free()


func _on_health_component_died() -> void:
	# eventuellement jouer une animaton
	died.emit(gold)
	queue_free()

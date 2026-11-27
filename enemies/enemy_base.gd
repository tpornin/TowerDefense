class_name Enemy
extends PathFollow2D

signal died(gold: int)
signal arrived(damage_player: int)

@export var gold: int = 10
@export var speed: float = 100.0
@export var damage_player: int = 1

var is_finished: bool = false

@onready var health_component: HealthComponent = $HealthComponent

func _ready() -> void:
	health_component.died.connect(_on_health_component_died)
	loop = false


func _physics_process(delta: float) -> void:
	if is_finished: return
	progress += speed * delta
	if Input.is_action_just_pressed("button_damage"):
		take_damage(1)
	if Input.is_action_just_pressed("button_heal"):
		heal(1)
	if is_equal_approx(progress_ratio, 1.0):
		arrive()

# The enemy pass the road
func arrive() -> void:
	if is_finished: return
	is_finished = true
	arrived.emit(damage_player)
	print("[ LOGG ] ", self, " arrived at the end of the road")
	queue_free()

# The enemy die
func _on_health_component_died() -> void:
	if is_finished: return
	is_finished = true
	# eventuellement jouer une animaton
	died.emit(gold)
	queue_free()

# Debug
func take_damage(amount: int) -> void:
	health_component.take_damage(amount)

func heal(amount: int) -> void:
	health_component.heal(amount)

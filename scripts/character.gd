@abstract
class_name Character

extends RigidBody2D

@export var health = 10
@export var speed = 10

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var velocity = Vector2.ZERO
	velocity.x += 1
	velocity = velocity.normalized() * speed


func set_health(health_point) -> bool:
	health = health_point
	return is_alive()


func is_alive() -> bool:
	return health <= 0

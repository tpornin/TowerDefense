class_name Tower
extends Node2D

@onready var attack_component: AttackComponent = $AttackComponent
@onready var detection_area: Area2D = $DetectionArea

func _process(_delta: float) -> void:
	if not attack_component.is_ready(): return
	var target: HurtboxComponent = select_target()
	if not target: return
	attack_component.attack(target)
	
func select_target() -> HurtboxComponent:
	var enemies: Array[Area2D] = detection_area.get_overlapping_areas()
	if enemies.is_empty(): return null
	
	var target: HurtboxComponent
	var target_progress: float = 0.0
	for hurtbox in enemies:
		var enemy: Enemy = hurtbox.get_owner()
		if enemy.progress > target_progress:
			target = hurtbox
			target_progress = enemy.progress
	return target
	

class_name HudInGame
extends CanvasLayer

@onready var label_health: Label = $Health
@onready var label_gold: Label = $Gold

func update_gold(amount_gold: int) -> void:
	label_gold.text = "Gold : %d" % amount_gold

func update_health(amount_health: int) -> void:
	label_health.text = "HP : %d" % amount_health

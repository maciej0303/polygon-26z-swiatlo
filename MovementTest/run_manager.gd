class_name RunManager
extends Node3D

## base is no more more
signal base_death()

@export var base_collider:Area3D


func _ready() -> void:
	reset_base_health()
	GameData.base_health.changed_to.connect(_on_base_hp_changed_to)
	base_collider.area_entered.connect(_on_base_enemy_entered)


func _on_base_hp_changed_to(new:int) -> void:
	if new <= 0:
		base_death.emit()
		GameData.base_health.changed_to.disconnect(_on_base_hp_changed_to)
		

func reset_base_health() -> void:
	GameData.base_health.value = GameData.max_base_health.value


func _on_base_enemy_entered(_en:Enemy) -> void:
	# TODO add enemy dmg to base ?
	GameData.base_health.value -= 20

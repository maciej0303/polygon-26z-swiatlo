class_name BaseHealthDisplay
extends MarginContainer


@export var progress_bar:Range

var t:Tween

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameData.base_health.changed_to.connect(_on_base_health_changed_to)
	_on_base_health_changed_to(GameData.base_health.value)


func _on_base_health_changed_to(new:int) -> void:
	if t:  t.kill()
	var prop:float = float(new) / float(GameData.max_base_health.value)
	t = create_tween()
	t.tween_property(progress_bar, "value", prop * 100.0, 0.3)

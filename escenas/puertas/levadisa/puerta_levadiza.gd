extends Node2D

@export var area_2d: Area2D

	
func _abrir_puerta():
	var tween: Tween = create_tween()
	tween.tween_property(self, "position:y", position.y -50, 1)
	

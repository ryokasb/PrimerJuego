extends Node2D


@export var area_2d: Area2D

var contenedor_monedas : ContenedorMonedas


func _ready() -> void:
	area_2d.body_entered.connect(_recoger)
	_iniciar_animacion()

func _recoger(_body):
	contenedor_monedas.moneda_recogida()
	Sfx.play("moneda")
	queue_free()


func _iniciar_animacion():
	var tween: Tween = create_tween()
	tween.set_loops(0)
	tween.tween_property(self, "position:y", position.y - 5, 0.5)
	tween.tween_property(self, "position:y", position.y + 5, 0.5)

extends StaticBody2D


@export var animacion: AnimatedSprite2D
@export var colicion_jugador:Area2D
@export var power_ups: Array[PackedScene]
var power_up_disponible := 3
var caja_usada := false
	
func _ready() -> void:
	colicion_jugador.body_entered.connect(_dropear_powerup)
	
	if caja_usada == false:
		animacion.play("idle")

func _dropear_powerup(body):
	if caja_usada:
		return
		
	var posicion_jugador = body.global_position
	var escena = power_ups.pick_random()
	var power_up = escena.instantiate()
	var direccion = 0
	
	if posicion_jugador.x > global_position.x:
		direccion = -1
	else:
		direccion = 1
		
	call_deferred("add_child", power_up)
	await get_tree().process_frame
	power_up.global_position = global_position + Vector2(0, -16)
	power_up.dar_direccion(direccion)
	power_up.velocity.y = -200

	animacion.play("vacio")
	caja_usada = true

	var y_original = position.y
	var tween = create_tween()
	tween.tween_property(self, "position:y", y_original - 3, 0.1)
	tween.tween_property(self, "position:y", y_original, 0.1)
	 



	

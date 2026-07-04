extends Node

var puerta_nivel := 0
@export var fondo:Sprite2D
@export var jugador_instancia : PackedScene
@export var spawn: Node2D
@export var zona_muerte:Area2D
#camara
@export var camara: Camera2D
@export var masmorra:Node2D
#saber si esta en las puertas o no
var jugador_en_puerta_fuera : bool = false
var jugador_en_puerta_dentro : bool = false

var jugador: CharacterBody2D
func _ready() -> void:
	#musica de nivel
	_instanciar_jugador()
	Music.play("nivel1")
	#_-----------------
	zona_muerte.body_entered.connect(_matar_jugador)
func _process(_delta):
	#fondo que se mueve por jugador
	#fondo.global_position.x = jugador.global_position.x * -20 * delta
	#fondo.global_position.y  = jugador.global_position.y * 0.5 * delta
	pass
#puerta de dentro castillo
func _on_puerta_castillo_dentro_entered(body):
	jugador_en_puerta_dentro = true
	body.toggle_salto(true)
		
func _on_puerta_castillo_dentro_exited(body):
	jugador_en_puerta_dentro = false
	body.toggle_salto(false)
#puerta de fuera castillo
func _on_puerta_castillo_entered(body):
	jugador_en_puerta_fuera = true
	body.toggle_salto(true)
		
func _on_puerta_castillo_exited(body):
	jugador_en_puerta_fuera = false
	body.toggle_salto(false)
	
func _pasar_puerta():
	$"nivel/PuertaNormal".pasar(puerta_nivel)
	jugador.queue_free()
func _matar_jugador(body):
	body._matar()
func _on_todas_las_monedas():
	pass
func _instanciar_jugador() -> CharacterBody2D:
	jugador = jugador_instancia.instantiate()
	call_deferred("add_child", jugador)
	jugador.global_position = spawn.global_position
	jugador.personaje_muerto.connect(_reiniciar_nivel)
	return jugador
	
func get_jugador_global_position() -> Vector2:
	if !is_instance_valid(jugador):
		return Vector2.ZERO

	return jugador.global_position
	
func _reiniciar_nivel():
	$"../".get_parent()._reiniciar_nivel()
	

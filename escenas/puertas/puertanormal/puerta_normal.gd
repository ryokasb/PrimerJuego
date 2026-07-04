extends Node2D

@export var puerta: Area2D
var jugador: CharacterBody2D = null
signal jugador_tocando

var jugador_cerca := false

func _ready() -> void:
	puerta.body_entered.connect(_on_puerta_body_entered)
	puerta.body_exited.connect(_on_puerta_body_exited)
	

func _on_puerta_body_entered(body):
	if body.is_in_group("personajes"):
		jugador = body
		jugador_cerca = true
		body.toggle_salto(true)
		jugador_cerca = true

func _on_puerta_body_exited(body):
	if body.is_in_group("personajes"):
		jugador = null
		jugador_cerca = false
		body.toggle_salto(false)

func _process(_delta):
	if  jugador_cerca and jugador.is_on_floor() and Input.is_action_just_pressed("saltar"):
		jugador_tocando.emit()
		

func pasar(nivel : int = 0):
	if nivel != 0:
		get_parent().get_parent().get_parent().nivel_peticion(nivel)
	else:
		get_parent().get_parent().get_parent().siguiente_nivel()
	

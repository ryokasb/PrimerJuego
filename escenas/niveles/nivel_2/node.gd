extends Node

@export var jugador_instancia : PackedScene
@export var spawn: Node2D
var jugador: CharacterBody2D
var puerta_nivel := 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	

func _pasar_puerta():
	$"../nivel/PuertaNormal".pasar(puerta_nivel)

func _on_todas_las_monedas():
	pass
func _instanciar_jugador() -> CharacterBody2D:
	jugador = jugador_instancia.instantiate()
	get_tree().current_scene.add_child(jugador)
	jugador.global_position = spawn.global_position
	jugador.personaje_muerto.connect(_reiniciar_nivel)
	return jugador

func _reiniciar_nivel():
	jugador._matar()
	$"../".get_parent()._reiniciar_nivel()

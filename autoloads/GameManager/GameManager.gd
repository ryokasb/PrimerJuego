extends Node2D

@export var niveles: Array[PackedScene]

var _nivel_actual: int = 1
var _nivel_intanciado: Node

func _ready() -> void:
	pass



func _crear_nivel(numero_nivel :int):
	_nivel_intanciado = niveles[numero_nivel - 1].instantiate()
	add_child(_nivel_intanciado)
	
	var hijos := _nivel_intanciado.get_children()
	for i in hijos.size():
		if hijos[i].is_in_group("personajes"):
			hijos[i].personaje_muerto.connect(_reiniciar_nivel())
			break

func _eliminar_nivel():
	_nivel_intanciado.queue_free()

func _reiniciar_nivel():
	_eliminar_nivel()
	_crear_nivel.call_deferred(_nivel_actual)
	
func nivel_peticion(nivel:int):
	_nivel_actual = nivel
	_eliminar_nivel()
	_crear_nivel.call_deferred(_nivel_actual)
	
func siguiente_nivel():
	_nivel_actual += 1
	_eliminar_nivel()
	_crear_nivel.call_deferred(_nivel_actual)
func get_cantidad_niveles() -> int:
	return niveles.size()

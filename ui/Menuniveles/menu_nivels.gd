extends Control

@onready var contenedor: GridContainer = $GridContainer

const BOTON_NIVEL = preload("res://ui/Botones/boton_nivel.tscn")

func _ready():
	var cantidad_niveles := GameManager.get_cantidad_niveles()

	for i in range(cantidad_niveles):
		var boton = BOTON_NIVEL.instantiate()

		boton.get_node("Label").text = str(i + 1)
		boton.pressed.connect(_nivel_seleccionado.bind(i + 1))

		contenedor.add_child(boton)

func _nivel_seleccionado(nivel:int):
	queue_free()
	GameManager._crear_nivel(nivel)

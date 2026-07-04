extends Node

@export var area_mouse_click:Area2D
@export var jugador : CharacterBody2D
@export var btn_salir:TextureButton
@export var area_btn_salir:Area2D
@export var camara:Camera2D
var click_jugador := 0
func _ready() -> void:
	Music.play("menu")
	print("Conectando señal")
	area_btn_salir.body_entered.connect(_falso_salir)
	jugador.desactivar_controles(true)
	jugador.animacion.flip_h = false
	area_mouse_click.input_pickable = true
	area_mouse_click.input_event.connect(_on_area_input_event)

func _on_area_input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			jugador.reproducir_animacion("susto")
			click_jugador += 1
			if click_jugador == 3:
				jugador.velocity.x += 60
				await get_tree().create_timer(2.0).timeout
				jugador.velocity.x = 0
				jugador.velocity.y = -150
				await get_tree().create_timer(0.5).timeout
				get_tree().quit()
				
func _falso_salir(_body):
	btn_salir.grab_focus()


func _on_btn_jugar_pressed() -> void:
	queue_free()
	GameManager._crear_nivel(1)


func _on_btn_opciones_pressed() -> void:
	pass # Replace with function body.


func _on_btn_salir_pressed() -> void:
	get_tree().quit()

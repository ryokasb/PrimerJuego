extends Camera2D

@onready var nivel = $"../logica"
var seguir := true


func _ready():
	limit_left = 1
	limit_bottom = 25
func _physics_process(delta: float) -> void:
	if !seguir:
		return

	if !is_instance_valid(nivel.jugador):
		return

	var posicion_jugador = nivel.get_jugador_global_position()

	global_position.x = clamp(posicion_jugador.x + 30, 0, 4000)

	var objetivo_y = global_position.y

	if posicion_jugador.y > -150.0:
		objetivo_y = posicion_jugador.y
	else:
		objetivo_y = -150.0

	if abs(objetivo_y - global_position.y) > 10:
		global_position.y = lerp(global_position.y, objetivo_y, 5.0 * delta)

func sw_seguir(valor : bool):
	seguir = valor
	
	

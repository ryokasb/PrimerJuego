extends CharacterBody2D


var velocidad := 100
var direccion := -1
@export var animacion : AnimatedSprite2D
@export var area:Area2D
var rango_maximo := 3.00
var contador_rango_maximo : float
var colision : Area2D

func _ready() -> void:
	animacion.play("idle")
	area.body_entered.connect(_chocar_enemigo)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	contador_rango_maximo += 1.0 * delta
	if is_on_wall():
		queue_free()
	velocity.x = velocidad * direccion
	if contador_rango_maximo >= rango_maximo:
		queue_free()
	if direccion == 1:
		animacion.flip_h = true
		
	move_and_slide()
func lanzar(direccion_:int):
	Sfx.play("fuegoazul")
	direccion = direccion_
	animacion.flip_h = direccion == 1
	
func _chocar_enemigo(body):
	if body.is_in_group("enemigos"):
		body.hacer_daño()
		queue_free()
			

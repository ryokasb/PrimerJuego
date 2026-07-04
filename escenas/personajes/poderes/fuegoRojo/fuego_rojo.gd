extends CharacterBody2D


var velocidad := 150
var direccion := -1
var rebotes_maximos :=4
@export var area:Area2D
var colision : Area2D

func _ready() -> void:
	area.body_entered.connect(_chocar_enemigo)


func _physics_process(delta):
	velocity += get_gravity() * delta
	if is_on_floor():
		velocity.y = -150
		rebotes_maximos -= 1
	if rebotes_maximos == 0:
		queue_free()
	if is_on_wall():
		queue_free()
	velocity.x = velocidad * direccion
	
	if direccion == 1:
		pass
	
	move_and_slide()
func lanzar(direccion_:int):
	direccion = direccion_
	
func _chocar_enemigo(body):
	if body.is_in_group("enemigos"):
		body.hacer_daño()
		queue_free()
			

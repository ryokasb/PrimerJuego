extends CharacterBody2D

@export var cuerpo:Area2D
@export var cabeza:Area2D
@export var animacion:AnimatedSprite2D
var vida := 1
var direccion := 1
var velocidad := 50
var muerto := false

func _ready() -> void:
	cuerpo.body_entered.connect(_atacar)
	cabeza.body_entered.connect(_hacer_daño)



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	if vida == 0:
		queue_free()
		
	velocity.y += get_gravity().y * delta

	if is_on_wall():
		direccion *= -1
	
	if is_on_floor():
		velocity.x = velocidad * direccion

	if direccion == -1:
		animacion.flip_h = true
	else:
		animacion.flip_h = false

	if velocity.x == 0:
		animacion.play("idle")
	else:
		animacion.play("avanzar")
	
		
	move_and_slide()
	
func _hacer_daño(body):
	if muerto:
		return
	body.velocity.y = -250
	muerto = true
	vida -= 1

func _atacar(body):
	if muerto:
		return
	if body.has_method("hacer_daño"):
		var direccion_enemigo = sign(body.global_position.x - global_position.x)
		body.hacer_daño(direccion_enemigo)

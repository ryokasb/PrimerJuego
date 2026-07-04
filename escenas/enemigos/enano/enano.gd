extends CharacterBody2D

@export var area_zquierda: Area2D
@export var area_derecha: Area2D
@export var animacion:AnimatedSprite2D
@export var zona_daño:Area2D
@export var colicion_daño:CollisionShape2D
var atacando := false
var vida := 1

var velocidad := 50.0
var direccion := 0
var tocando_algo := false
var tocando_jugador := false

func _ready():
	add_to_group("enemigos")
	#hitbox 
	zona_daño.body_entered.connect(_atacar)
	#area de vision
	area_zquierda.body_entered.connect(_on_vision_left)
	area_zquierda.body_exited.connect(_on_vision_exit)
	area_derecha.body_entered.connect(_on_vision_right)
	area_derecha.body_exited.connect(_on_vision_exit)
	#area de golpes

	if vida == 0:
		queue_free()


func _on_vision_exit(body):
	if body.is_in_group("personajes"):
		direccion = 0


func _on_vision_left(body):
	if body.is_in_group("personajes"):
		direccion = -1
		animacion.flip_h = true

func _on_vision_right(body):
	if body.is_in_group("personajes"):
		direccion = 1
		animacion.flip_h = false
		
func _on_animated_sprite_2d_animation_finished(_body):
	if animacion.animation == "golpe":
		atacando = false
func hacer_daño():
	vida -= 1
	if vida == 0:
		zona_daño.monitoring = false
		await get_tree().create_timer(0.4).timeout
		queue_free()
	
func _atacar(body):
	if body.has_method("hacer_daño"):
		var direccion_enemigo = sign(body.global_position.x - global_position.x)
		body.hacer_daño(direccion_enemigo)

func _physics_process(delta):
	if vida == 0:
		velocity = Vector2.ZERO
		animacion.play("muerte")
		move_and_slide()
		return
	

	if vida == 0:
		animacion.play("muerte")
	elif velocity.x == 0:
		animacion.play("idle")
	else: 
		animacion.play("correr")
		
		
	
	if !is_on_floor():
		velocity += get_gravity() * delta
	
	move_and_slide()
	
	
	tocando_jugador = false
	
	for i in range(get_slide_collision_count()):
		var collision = get_slide_collision(i)
		var body = collision.get_collider()
		if body.is_in_group("personajes"):
			tocando_jugador = true
			break
			
	if tocando_jugador:
		velocity.x = 0
	else:
		velocity.x = velocidad * direccion


	

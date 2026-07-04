extends CharacterBody2D

@export var area_zquierda: Area2D
@export var area_derecha: Area2D
@export var area_golpe_I: Area2D
@export var area_golpe_D: Area2D
@export var sonido_dolor: AudioStreamPlayer2D
@export var hitbox_mano: CollisionShape2D
@export var animacion:AnimatedSprite2D
@export var mano:Area2D
var atacando := false
var vida := 2

var velocidad := 30.0
var direccion := 0
var tocando_algo := false
var tocando_jugador := false

func _ready():
	add_to_group("enemigos")
	#hitbox mano
	mano.body_entered.connect(_on_mano_body_entered)
	#area de vision
	area_zquierda.body_entered.connect(_on_vision_left)
	area_zquierda.body_exited.connect(_on_vision_exit)
	area_derecha.body_entered.connect(_on_vision_right)
	area_derecha.body_exited.connect(_on_vision_exit)
	#area de golpes
	area_golpe_I.body_entered.connect(_on_golpe_left)
	area_golpe_I.body_exited.connect(_on_animated_sprite_2d_animation_finished)
	area_golpe_D.body_entered.connect(_on_golpe_right)
	area_golpe_D.body_exited.connect(_on_animated_sprite_2d_animation_finished)
	if vida == 0:
		queue_free()

func activar_hitbox():
	hitbox_mano.set_deferred("disabled", false)

func desactivar_hitbox():
	hitbox_mano.set_deferred("disabled", true)
	
func _on_golpe_left(_body):
	activar_hitbox()
	atacando = true
	animacion.play("golpe")
	
func _on_golpe_right(_body):
	activar_hitbox()
	atacando = true
	animacion.play("golpe")
	
func _on_golpe_exit(_body):
	desactivar_hitbox()
	atacando = false
	animacion.play("idle")
	
	
func _on_mano_body_entered(body):
	body._hacer_daño()
	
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
		desactivar_hitbox()
		atacando = false
func hacer_daño():
	sonido_dolor.reparent(get_parent().get_parent().get_parent())
	sonido_dolor.play()
	vida -= 1
	if vida == 0:
		queue_free()

func _physics_process(delta):
	
	if !atacando:
		if velocity.x == 0:
			animacion.play("idle")
		
	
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


	

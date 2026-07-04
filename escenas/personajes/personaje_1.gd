extends CharacterBody2D

signal personaje_muerto


#areas
@export var area_2d = Area2D
@export var cabeza = Area2D
#coliciones
@export var colicion_cuerpo:CollisionShape2D
#animacion
@export var animacion : AnimatedSprite2D
#packedscene
@export var escena_proyectil: PackedScene
@export var escena_proyectil_fuego_rojo: PackedScene
#Node/Node2D
@export var punto_disparo = Node2D
#shaders
@export var material_personaje_rojo: ShaderMaterial
#audio
@export var audio_muerte: AudioStreamPlayer2D
@export var sonido_muerte:AudioStreamPlayer2D

#desactivar controles
var controles_desactivados:bool = false
#poder activo actual
var poder_activo := ""
#timers
var knockback_timer := 0.0
const KNOCKBACK_TIME := 0.2

var tiempo_correr:= 0.0

var bloque_salto := false
var vida_total := 1

var _velocidad : float = 100.0
#variables de salto
var altura_salto :  float = -300.0
var tiempo_salto := 0.4
#---------------------------
var wall_timer := 0.0
var wall_jump_timer := 0.0
const WALL_JUMP_TIME := 0.05
const WALL_COYOTE := 0.05
const WALL_SLIDE_SPEED := 50
var direccion := 0
var animacion_bloqueada := false
var _muerto : bool

func _ready():
	add_to_group("personajes")
	area_2d.body_entered.connect(_on_area_2d_body_entered)
	area_2d.body_exited.connect(_on_area_2d_body_exited)
	cabeza.body_entered.connect(_golpe_cabeza)
	

func _physics_process(delta):
	if animacion_bloqueada:
		return
	
	if _muerto:
		return
	#gravedad
	velocity += get_gravity() * delta
	
	#contador de salto
	
	if controles_desactivados == false:
		 #salto
		if bloque_salto == false and Input.is_action_just_pressed("saltar") and is_on_floor():
			velocity.y = altura_salto
		if Input.is_action_just_released("saltar") and velocity.y < 0:
			velocity.y *= tiempo_salto
		#wallkick(salto en pared)
		if is_on_wall() and !is_on_floor():
			wall_timer = WALL_COYOTE
			# Wall slide
			if velocity.y >  WALL_SLIDE_SPEED:
				velocity.y = WALL_SLIDE_SPEED
			else:
				wall_timer -= delta
			if wall_timer > 0 and Input.is_action_just_pressed("saltar"):
				var normal = get_wall_normal()
				velocity.y = -300
				velocity.x = normal.x * 100
				wall_jump_timer = WALL_JUMP_TIME
				wall_timer = 0
		#movimiento lateral 
		if knockback_timer > 0 || wall_jump_timer > 0: 
			wall_jump_timer -= delta 
			knockback_timer -= delta
		else:
			if Input.is_action_pressed("derecha"):
				animacion.flip_h = false
				tiempo_correr += delta
				if tiempo_correr >= 1:
					velocity.x = _velocidad + 40
				else:
					velocity.x = _velocidad
			elif Input.is_action_pressed("izquierda"):
				animacion.flip_h = true
				tiempo_correr += delta
				if tiempo_correr >= 1:
					velocity.x = -_velocidad - 40
				else:
					velocity.x = -_velocidad
			else:
				tiempo_correr = 0.0
				velocity.x = 0
		if Input.is_action_just_pressed("disparar"):
			if poder_activo != "":
				disparar()
	move_and_slide()
	
		
	
	
	
	if is_on_wall() and !is_on_floor():
		animacion.play("wallslide")
	elif !is_on_floor():
		animacion.play("saltar")
	elif Input.is_action_pressed("disparar") and controles_desactivados == false:
		animacion.play("golpear")
	elif Input.is_action_pressed("abajo") and controles_desactivados == false:
		animacion.play("agachar")
	elif tiempo_correr >= 1.0:
		animacion.play("ultracorrer")
	elif velocity.x != 0:
		animacion.play("correr")
	else:
		animacion.play("idle")
		


func _matar():
		_muerto = true
		set_physics_process(false)
		colicion_cuerpo.set_deferred("disabled", true)
		sonido_muerte.play()
		var tween = create_tween()
		tween.tween_property(self, "position:y", position.y - 30, 0.2)
		animacion.play("muerte")
		await get_tree().create_timer(0.6).timeout
		personaje_muerto.emit()
		queue_free()
	
	
func disparar():
	var proyectil

	match poder_activo:
		"fuego_rojo":
			proyectil = escena_proyectil_fuego_rojo.instantiate()
		"fuego_azul":
			proyectil = escena_proyectil.instantiate()
		_:
			return

	# Guardar la posición antes de añadirlo
	var pos = punto_disparo.global_position
	if !animacion.flip_h:
		pos += Vector2(20, 1)
	# Añadirlo al mismo padre que el jugador (el nivel)
	get_parent().add_child(proyectil)
	proyectil.global_position = pos
	if animacion.flip_h:
		direccion = -1
	else:
		direccion = 1
	proyectil.lanzar(direccion)



func _on_area_2d_body_exited(_body: Node2D)-> void:
	animacion.modulate = Color(1, 1, 1, 1)
	
func _on_area_2d_body_entered(_body: Node2D) -> void:
	if vida_total > 1:
		_hacer_daño()
	else:
		_matar()
		
# funciones de poderes
func dar_poder(poder:String):
	poder_activo = poder
	vida_total += 1
	print(vida_total)
	if poder == "fuego_azul":
		animacion.modulate = Color(0.469, 0.933, 1.637, 1.0)
	elif poder == "fuego_rojo":
		animacion.modulate = Color(4.249, 1.809, 0.855, 1.0)
	
func _golpe_cabeza(_body: Node2D) -> void:
	_matar()
	audio_muerte.play()
	
func toggle_salto(activo:bool):
	bloque_salto = activo
	
func desactivar_poderes():
	poder_activo = ""
	
func _hacer_daño():
	desactivar_poderes()
	vida_total = vida_total - 1
	if vida_total <= 0:
		_matar()
		
func hacer_daño(direccion_enemigo: int):
	vida_total -= 1
	desactivar_poderes()
	if vida_total <= 0:
		_matar()
	velocity.x = direccion_enemigo * 150
	velocity.y = -200
	knockback_timer = KNOCKBACK_TIME
	animacion.modulate = Color(11.295, 0.0, 0.0, 1.0)
	await get_tree().create_timer(0.3).timeout
	animacion.modulate = Color(1, 1, 1, 1)
	#---------------------------------------------
	#---------------------------------------------
func desactivar_controles(valor:bool):
	controles_desactivados = valor
func reproducir_animacion(nombre: String):
	animacion_bloqueada = true
	animacion.play(nombre)
func _on_animated_sprite_2d_animation_finished():
	if animacion.animation == "susto":
		animacion_bloqueada = false

extends CharacterBody2D

@export var area: Area2D
@export var sprite:Sprite2D
@export var animacion:AnimatedSprite2D
var tipo_poder := "fuego_rojo"
@export var area_recoger: Area2D

var velocidad := 60.0
var direccion := 0
func _ready() -> void:
	animacion.play("idle")
	area_recoger.monitoring = false
	await get_tree().create_timer(0.2).timeout
	area_recoger.monitoring = true
	area.body_entered.connect(_on_coliccion_entered)

func _physics_process(delta):
	if !is_on_floor():
		velocity += get_gravity() * delta
	velocity.x = velocidad * direccion
	move_and_slide()
	if is_on_wall():
		direccion *= -1
func dar_direccion(_direccion:int):
	direccion = _direccion
	
func _on_coliccion_entered(body):
	print("Entró:", body.name)
	print(body.is_in_group("personajes"))
	if body.is_in_group("personajes"):
		body.dar_poder(tipo_poder)
		queue_free()

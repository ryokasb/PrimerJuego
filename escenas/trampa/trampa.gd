extends RigidBody2D

@export var raycast: RayCast2D

var posicion_inicial: Vector2
var reiniciado := false

func _ready():
	posicion_inicial = global_position

func _physics_process(_delta):
	if raycast.get_collider() != null:
		freeze = false

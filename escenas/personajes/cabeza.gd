extends RigidBody2D


@export var cabeza: RigidBody2D
@export var sonido: AudioStreamPlayer2D


func _ready() -> void:
	cabeza.body_entered.connect(_golpe) 

func _golpe(_body):
	sonido.reparent(get_parent().get_parent().get_parent())
	sonido.play()

extends CollisionShape2D

@export var area_2d: Area2D
@export var sonido: AudioStreamPlayer2D

func _ready() -> void:
	area_2d.body_entered.connect(_golpe)
	
func _golpe(_body):
	sonido.reparent(get_parent().get_parent().get_parent())
	sonido.play()

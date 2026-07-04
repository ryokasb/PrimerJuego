extends RigidBody2D

@export var colicion: Area2D

func _ready() -> void:
	colicion.area_entered.connect(_caer)

func _caer(_body: Area2D) -> void:
	set_deferred("freeze", false)  

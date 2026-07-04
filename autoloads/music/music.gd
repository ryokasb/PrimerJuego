extends Node

@onready var player: AudioStreamPlayer = $AudioStreamPlayer

var canciones := {
	"nivel1": "res://audio/musica/nivel1_cancion.wav",
	"masmorra": "res://audio/musica/musica_cueva_mario.wav",
	"menu": "res://audio/musica/musica_menu.mp3"
}

func play(nombre: String):
	if !canciones.has(nombre):
		push_error("No existe la canción: " + nombre)
		return
	player.stream = load(canciones[nombre])
	player.play()
func stop():
	player.stop()
func change_song(nombre:String):
	player.stop()
	if !canciones.has(nombre):
		push_error("No existe la canción: " + nombre)
		return
	player.stream = load(canciones[nombre])
	player.play()
	

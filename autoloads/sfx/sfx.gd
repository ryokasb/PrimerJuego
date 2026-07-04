extends Node

@onready var players := [
	$Player1,
	$Player2,
	$Player3,
	$Player4,
	$Player5,
	$Player6
]
var efectos := {
	"moneda": "res://sonidos/SonidoMoneda.wav",
	"fuegoazul": "res://sonidos/proyectiles/sonidofuegoazul.wav"
}
func play(nombre: String):
	if !efectos.has(nombre):
		return
	for p in players:
		if !p.playing:
			p.stream = load(efectos[nombre])
			p.play()
			return

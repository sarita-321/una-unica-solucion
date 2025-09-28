# res://scenes/Puzzle1.gd
extends Node2D

var opcion_correcta = "Option2"  # París

func _ready() -> void:
	$CanvasLayer/Option1.pressed.connect(func(): _on_option_pressed("Option1"))
	$CanvasLayer/Option2.pressed.connect(func(): _on_option_pressed("Option2"))
	$CanvasLayer/Option3.pressed.connect(func(): _on_option_pressed("Option3"))
	var gm = get_node("/root/GameManager")
	$CanvasLayer/VivosLabel.text = "Vivos: " + str(gm.get_vivos())

func _on_option_pressed(opcion: String) -> void:
	if opcion == opcion_correcta:
		$CanvasLayer/ResultLabel.text = "¡Correcto!"
		var gm = get_node("/root/GameManager")
		gm.matar_personaje("Axel")
		gm.siguiente_escena()
	else:
		$CanvasLayer/ResultLabel.text = "Incorrecto. Intenta otra vez."

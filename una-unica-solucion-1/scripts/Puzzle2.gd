extends Node2D

var secuencia_correcta = ["B2","B1","B3"]
var entrada: Array = []

func _ready() -> void:
	$CanvasLayer/B1.pressed.connect(func(): _on_pressed("B1"))
	$CanvasLayer/B2.pressed.connect(func(): _on_pressed("B2"))
	$CanvasLayer/B3.pressed.connect(func(): _on_pressed("B3"))
	var gm = get_node("/root/GameManager")
	$CanvasLayer/VivosLabel.text = "Vivos: " + str(gm.get_vivos())

func _on_pressed(nombre: String) -> void:
	entrada.append(nombre)
	if entrada.size() == secuencia_correcta.size():
		if entrada == secuencia_correcta:
			$CanvasLayer/ResultLabel.text = "¡Secuencia correcta!"
			var gm = get_node("/root/GameManager")
			gm.matar_personaje("Camila")
			gm.siguiente_escena()
		else:
			$CanvasLayer/ResultLabel.text = "Mal. Reiniciando."
			entrada.clear()

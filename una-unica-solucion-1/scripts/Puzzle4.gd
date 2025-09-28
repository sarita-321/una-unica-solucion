extends Node2D

var numero_secreto = 7

func _ready() -> void:
	$CanvasLayer/CheckButton.pressed.connect(_comprobar)
	var gm = get_node("/root/GameManager")
	$CanvasLayer/VivosLabel.text = "Vivos: " + str(gm.get_vivos())

func _comprobar() -> void:
	var text = $CanvasLayer/InputNumber.text
	if text == "":
		$CanvasLayer/ResultLabel.text = "Escribe un número."
		return
	var intento = int(text)
	if intento == numero_secreto:
		$CanvasLayer/ResultLabel.text = "¡Correcto!"
		var gm = get_node("/root/GameManager")
		gm.matar_personaje("Maria")
		gm.siguiente_escena()
	else:
		$CanvasLayer/ResultLabel.text = "Número incorrecto."

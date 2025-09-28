extends Node2D

var clave = "ESCAPAR"

func _ready() -> void:
	$CanvasLayer/CheckButton.pressed.connect(_comprobar)
	var gm = get_node("/root/GameManager")
	$CanvasLayer/VivosLabel.text = "Vivos: " + str(gm.get_vivos())
	$CanvasLayer/HintLabel.text = "Pista: la clave está escrita en mayúsculas y es lo que estas intentando hacer."

func _comprobar() -> void:
	if $CanvasLayer/Input.text == clave:
		$CanvasLayer/ResultLabel.text = "¡Correcto!"
		var gm = get_node("/root/GameManager")
		gm.matar_personaje("Mateo")
		gm.siguiente_escena()
	else:
		$CanvasLayer/ResultLabel.text = "Clave incorrecta."

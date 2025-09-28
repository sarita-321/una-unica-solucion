extends Node2D

var cartas = {"Card1":"A","Card2":"B","Card3":"A","Card4":"B"}
var seleccionadas: Array = []

func _ready() -> void:
	$CanvasLayer/Card1.pressed.connect(func(): _revelar("Card1"))
	$CanvasLayer/Card2.pressed.connect(func(): _revelar("Card2"))
	$CanvasLayer/Card3.pressed.connect(func(): _revelar("Card3"))
	$CanvasLayer/Card4.pressed.connect(func(): _revelar("Card4"))
	var gm = get_node("/root/GameManager")
	$CanvasLayer/VivosLabel.text = "Vivos: " + str(gm.get_vivos())

func _revelar(nombre: String) -> void:
	var btn = $CanvasLayer.get_node(nombre)
	btn.text = cartas[nombre]
	seleccionadas.append(nombre)
	if seleccionadas.size() == 2:
		if cartas[seleccionadas[0]] == cartas[seleccionadas[1]]:
			$CanvasLayer/ResultLabel.text = "¡Pareja!"
			var gm = get_node("/root/GameManager")
			gm.matar_personaje("Lola")
			gm.siguiente_escena()
		else:
			$CanvasLayer/ResultLabel.text = "No coinciden."
			await get_tree().create_timer(1.0).timeout
			for n in seleccionadas:
				$CanvasLayer.get_node(n).text = "?"
		seleccionadas.clear()

# res://scripts/Puzzle5.gd
extends Node2D

var respuesta_correcta: String = "El reloj"

func _ready() -> void:
	$CanvasLayer/AdivinanzaLabel.text = "Tengo una cara, pero no tengo ojos ni nariz.\nTengo las manecillas, pero no tengo brazos.\nEstoy lleno de números, pero no sé contar.\n¿Qué soy?"
	$CanvasLayer/ComprobarButton.pressed.connect(_on_comprobar_button_pressed)
	var gm = get_node("/root/GameManager")
	$CanvasLayer/VivosLabel.text = "Vivos: " + ", ".join(gm.get_vivos())

func _on_comprobar_button_pressed() -> void:
	var respuesta = $CanvasLayer/Input.text.strip_edges().to_lower()
	var respuesta_correcta_lower = respuesta_correcta.to_lower()
	
	if respuesta == respuesta_correcta_lower:
		$CanvasLayer/MensajeLabel.text = "¡Correcto! La puerta se abre."
		var gm = get_node("/root/GameManager")
		gm.matar_personaje("Juan")
		await get_tree().create_timer(1.0).timeout
		gm.siguiente_escena()
	else:
		$CanvasLayer/MensajeLabel.text = "Respuesta incorrecta. Intenta otra vez."

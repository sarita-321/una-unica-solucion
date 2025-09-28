extends Node2D

func _ready() -> void:
	var gm = get_node("/root/GameManager")
	var texto := "Final.\nMuertos:\n"
	for m in gm.muertos:
		texto += "- " + m + "\n"
	texto += "\nFINAL: LOS SACRIFICIOS DEBEN HACERSE\" SIEMPRE FUISTE TU,
	MATASTE A TUS AMIGOS\"."
	$CanvasLayer/FinalLabel.text = texto
	$CanvasLayer/RestartButton.pressed.connect(_on_restart_pressed)
	$CanvasLayer/QuitButton.pressed.connect(_on_quit_pressed)

func _on_restart_pressed() -> void:
	get_node("/root/GameManager").reiniciar()

func _on_quit_pressed() -> void:
	get_tree().quit()

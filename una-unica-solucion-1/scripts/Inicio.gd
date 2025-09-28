# res://scenes/Inicio.gd
extends Node2D

func _on_ShowPaperButton_pressed() -> void:
	$CanvasLayer/PaperLabel.text = "¿Eres tú? recuerda no decirle a 
	nadie mas o moriras."
	$CanvasLayer/PaperLabel.visible = true

func _on_ContinueButton_pressed() -> void:
	get_node("/root/GameManager").siguiente_escena()

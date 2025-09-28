# res://scripts/GameManager.gd
extends Node

var personajes: Array = ["Axel","Camila","Mateo","Juan","Maria","Lola","Tu"]
var muertos: Array = []
var escena_actual: int = 0  # 0 = Inicio, 1..6 = puzzles, 7 = Final
var current_scene_node: Node = null

# Mapa index -> ruta de escena
var scene_paths := {
	0: "res://scenes/Inicio.tscn",
	1: "res://scenes/Puzzle1.tscn",
	2: "res://scenes/Puzzle2.tscn",
	3: "res://scenes/Puzzle3.tscn",
	4: "res://scenes/Puzzle4.tscn",
	5: "res://scenes/Puzzle5.tscn",
	6: "res://scenes/Puzzle6.tscn",
	7: "res://scenes/Final.tscn"
}

func _ready() -> void:
	# Asegurarnos de que el nodo se llame GameManager para poder referenciarlo por /root/GameManager
	name = "GameManager"
	# Cargar la escena inicial como hijo (no cambiar toda la escena global)
	cargar_escena_por_indice(0)


func siguiente_escena() -> void:
	var sig = escena_actual + 1
	if sig > 7:
		sig = 7
	cargar_escena_por_indice(sig)

func matar_personaje(nombre: String) -> void:
	if nombre in personajes and nombre not in muertos:
		muertos.append(nombre)
		print("Murió:", nombre)

func get_vivos() -> Array:
	var vivos: Array = []
	for p in personajes:
		if not muertos.has(p):
			vivos.append(p)
	return vivos

func reiniciar() -> void:
	muertos.clear()
	cargar_escena_por_indice(0)
func cargar_escena_por_indice(index: int) -> void:
	if current_scene_node:
		current_scene_node.queue_free()
		current_scene_node = null

	var path = scene_paths.get(index, "")
	print("[GameManager] cargar_escena_por_indice -> índice:", index, " ruta:", path)  # <-- DEBUG

	if path == "":
		push_error("[GameManager] Índice de escena inválido: %s" % str(index))
		return

	var packed = ResourceLoader.load(path)
	if not packed:
		push_error("[GameManager] No se pudo cargar la escena: %s" % path)
		return

	var inst = packed.instantiate()
	add_child(inst)
	current_scene_node = inst
	escena_actual = index

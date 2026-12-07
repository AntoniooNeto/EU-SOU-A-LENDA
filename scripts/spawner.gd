extends Node2D

@export var cena_inimigo: PackedScene
@export var intervalo: float = 5.0
@export var max_inimigos: int = 8
@export var area_min: Vector2 = Vector2(0, 0)
@export var area_max: Vector2 = Vector2(1600, 1000)
@export var distancia_minima: float = 250.0

var tempo: float = 0.0

func spawnar() -> void:
	print("tentando spawnar")
	if get_tree().get_nodes_in_group("inimigos").size() >= max_inimigos:
		return
	var jogador = get_tree().get_first_node_in_group("jogador")
	print("jogador encontrado: ", jogador)
	if jogador == null:
		print("parou: jogador não está no grupo")
		return
	var pos = Vector2.ZERO
	for i in 10:
		pos = Vector2(randf_range(area_min.x, area_max.x), randf_range(area_min.y, area_max.y))
		if pos.distance_to(jogador.global_position) >= distancia_minima:
			break
	var inimigo = cena_inimigo.instantiate()
	get_parent().add_child(inimigo)
	inimigo.global_position = pos
	
func _process(delta: float) -> void:
	tempo += delta
	if tempo >= intervalo:
		tempo = 0.0
		spawnar()

extends Node2D

@export var cena_kit: PackedScene
@export var intervalo: float = 15.0 # Nasce um kit a cada 15 segundos
@export var max_kits_no_mapa: int = 3 # Evita encher a tela de kits
@export var area_min: Vector2 = Vector2(50, 50) # Canto superior esquerdo do mapa
@export var area_max: Vector2 = Vector2(1100, 600) # Canto inferior direito do mapa

var tempo: float = 0.0


func spawnar_kit() -> void:
	if cena_kit == null:
		return
		
	var kits_atuais = get_tree().get_nodes_in_group("kits_medicos").size()
	if kits_atuais >= max_kits_no_mapa:
		return
	var kit = cena_kit.instantiate()
	kit.add_to_group("kits_medicos")
	
	var pos_x = randf_range(area_min.x, area_max.x)
	var pos_y = randf_range(area_min.y, area_max.y)
	kit.global_position = Vector2(pos_x, pos_y)
	
	get_parent().add_child(kit)
	
func _ready() -> void:
	pass # Replace with function body.
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	tempo += delta
	if tempo >= intervalo:
		tempo = 0.0
		spawnar_kit()

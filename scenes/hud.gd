extends CanvasLayer

@onready var barra_vida: ProgressBar = $BarraVida

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().process_frame
	
	var jogador = get_tree().get_first_node_in_group("jogador")
	if jogador:
		barra_vida.max_value = jogador.vida_maxima
		barra_vida.value = jogador.vida
		jogador.vida_alterada.connect(_atualizar_barra)

func _atualizar_barra(nova_vida: int, vida_max: int) -> void:
	barra_vida.max_value = vida_max
	barra_vida.value = nova_vida

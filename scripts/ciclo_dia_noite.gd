extends CanvasModulate

@export var duracao_dia: float = 30.0
@export var duracao_noite: float = 30.0
@export var cor_dia: Color = Color(1.0, 1.0, 1.0, 1.0) # Claro normal
@export var cor_noite: Color = Color(0.05, 0.05, 0.12, 1.0) # Escuro quase total (azul bem escuro)
@export var energia_luz_noite: float = 1.2 # Força do círculo de luz do jogador à noite

var tempo: float = 0.0
var eh_noite: bool = false
var luz_jogador: PointLight2D = null

func mudar_periodo(cor_alvo: Color, energia_alvo: float) -> void:
	# Faz o anoitecer/amanhecer acontecer suavemente em 3 segundos
	var tween = create_tween().set_parallel(true)
	tween.tween_property(self, "color", cor_alvo, 3.0)
	
	if luz_jogador and is_instance_valid(luz_jogador):
		tween.tween_property(luz_jogador, "energy", energia_alvo, 3.0)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	color = cor_dia
	await get_tree().process_frame
	var jogador = get_tree().get_first_node_in_group("jogador")
	if jogador:
		luz_jogador = jogador.get_node_or_null("PointLight2D")
		if luz_jogador:
			luz_jogador.energy = 0.0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	tempo += delta
	
	if not eh_noite and tempo >= duracao_dia:
		tempo = 0.0
		eh_noite = true
		mudar_periodo(cor_noite, energia_luz_noite)
		
	elif eh_noite and tempo >= duracao_noite:
		tempo = 0.0
		eh_noite = false
		mudar_periodo(cor_dia, 0.0)

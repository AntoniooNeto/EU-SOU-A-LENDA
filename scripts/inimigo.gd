extends CharacterBody2D

@export var velocidade: float = 80.0
@export var dano: int = 10
@export var intervalo_ataque: float = 1.0

@onready var area_ataque: Area2D = $AreaAtaque

var alvo: Node2D = null
var tempo_ataque: float = 0.0

func _ready() -> void:
	add_to_group("inimigos")
	alvo = get_tree().get_first_node_in_group("jogador")

func tentar_atacar() -> void:
	if tempo_ataque > 0:
		return
	for corpo in area_ataque.get_overlapping_bodies():
		if corpo.is_in_group("jogador"):
			corpo.receber_dano(dano)
			tempo_ataque = intervalo_ataque
			break	

func _physics_process(delta: float) -> void:
	if alvo == null or not is_instance_valid(alvo):
		return
	var direcao = global_position.direction_to(alvo.global_position)
	velocity = direcao * velocidade
	move_and_slide()
	tempo_ataque -= delta
	tentar_atacar()

	move_and_slide()

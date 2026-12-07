extends CharacterBody2D

@export var velocidade: float = 80.0
@export var dano: int = 10
@export var intervalo_ataque: float = 1.0

@onready var area_ataque: Area2D = $AreaAtaque
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var alvo: Node2D = null
var tempo_ataque: float = 0.0
var atacando: bool = false

func _ready() -> void:
	add_to_group("inimigos")
	alvo = get_tree().get_first_node_in_group("jogador")
	anim.animation_finished.connect(_on_animacao_terminou)
 
func tentar_atacar() -> void:
	if tempo_ataque > 0:
		return
	for corpo in area_ataque.get_overlapping_bodies():
		if corpo.is_in_group("jogador"):
			atacando = true
			anim.play("ataque")
			corpo.receber_dano(dano)
			tempo_ataque = intervalo_ataque
			break	
func _on_animacao_terminou() -> void:
	if anim.animation == "ataque":
		atacando = false
		
func _physics_process(delta: float) -> void:
	if alvo == null or not is_instance_valid(alvo):
		velocity = Vector2.ZERO
		if not atacando:
			anim.play("parado")
		move_and_slide()
		return
		
	var direcao = global_position.direction_to(alvo.global_position)

	if direcao.x != 0:
		anim.flip_h = direcao.x < 0

	if not atacando:
		velocity = direcao * velocidade
		if velocity.length() > 0:
			anim.play("andando")
		else:
			anim.play("parado")
	else:
		velocity = Vector2.ZERO
		
	tentar_atacar()
	move_and_slide()
	tempo_ataque -= delta
	

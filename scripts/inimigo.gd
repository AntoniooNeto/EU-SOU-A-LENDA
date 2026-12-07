extends CharacterBody2D

@export var velocidade: float = 80.0
@export var dano: int = 10
@export var intervalo_ataque: float = 1.0
@export var vida_maxima: int = 30

@onready var area_ataque: Area2D = $AreaAtaque
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var colisao: CollisionShape2D = $CollisionShape2D
@onready var barra_vida: ProgressBar = $BarraVida

var alvo: Node2D = null
var tempo_ataque: float = 0.0
var atacando: bool = false
var vida: int
var morto: bool = false

func _ready() -> void:
	vida = vida_maxima
	barra_vida.max_value = vida_maxima
	barra_vida.value = vida
	add_to_group("inimigos")
	alvo = get_tree().get_first_node_in_group("jogador")
	anim.animation_finished.connect(_on_animacao_terminou)

func receber_dano(valor: int) -> void:
	if morto:
		return
	vida -= valor
	barra_vida.value = vida
	if vida <= 0:
		morrer()
 
func morrer() -> void:
	morto = true
	atacando = false
	velocity = Vector2.ZERO
	barra_vida.value = vida
	remove_from_group("inimigos")
	colisao.set_deferred("disabled", true)
	if anim.sprite_frames.has_animation("morte"):
		anim.sprite_frames.set_animation_loop("morte", false)
		anim.play("morte")
		await anim.animation_finished
		
	queue_free()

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
	if morto:
		return
		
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
	

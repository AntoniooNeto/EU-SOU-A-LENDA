extends CharacterBody2D

@export var velocidade: float = 300.0
@export var vida_maxima: int = 100
@export var dano_ataque: int = 15
@export var cooldown_ataque: float = 0.4

@onready var area_ataque: Area2D = $AreaAtaque
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D


signal vida_alterada(nova_vida: int, vida_max: int)
var pode_atacar: bool = true
var ultima_direcao:String = "baixo"
var vida: int = 100
var atacando: bool = false

func _ready() -> void:
	vida = vida_maxima
	add_to_group("jogador")
	anim.animation_finished.connect(_on_animacao_terminou)
	
func curar(valor: int) -> void:
	vida += valor
	vida = clamp(vida, 0, vida_maxima)
	vida_alterada.emit(vida, vida_maxima)
	
func receber_dano(valor: int) -> void:
	vida -= valor
	vida = clamp(vida, 0, vida_maxima)
	vida_alterada.emit(vida, vida_maxima)
	if vida <= 0:
		get_tree().change_scene_to_file("res://scenes/tela_inicial.tscn")

func movimento() -> void:
	if atacando:
		velocity = Vector2.ZERO
		return
	var direcao = Input.get_vector("esquerda", "direita", "cima", "baixo")
	velocity =  direcao * velocidade
	
func resetar() -> void:
	if Input.is_action_just_pressed("resetar"):
		position = Vector2(50, 50)
		
func atacar() -> void:
	print("Apertou atacar! Direção: ", ultima_direcao)
	pode_atacar = false
	atacando = true
	anim.play("atacando_" + ultima_direcao)
	for corpo in area_ataque.get_overlapping_bodies():
		if corpo.is_in_group("inimigos") and corpo.has_method("receber_dano"):
			corpo.receber_dano(dano_ataque)
			
	await get_tree().create_timer(cooldown_ataque).timeout
	pode_atacar = true
	
func _on_animacao_terminou() -> void:
	if anim.animation.begins_with("atacando_"):
		atacando = false			
		
func atualizar_animacao() -> void:
	if atacando:
		return
	if velocity == Vector2.ZERO:
		anim.play("parado_lado")
		return
	if abs(velocity.y) > abs(velocity.x):
		ultima_direcao = "baixo" if velocity.y > 0 else "cima"
		anim.flip_h = false
	else:
		ultima_direcao = "lado"
		anim.flip_h = velocity.x < 0
	anim.play("andar_" + ultima_direcao)

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("atacar") and pode_atacar:
		atacar()
	movimento()
	atualizar_animacao()
	resetar()
	move_and_slide()

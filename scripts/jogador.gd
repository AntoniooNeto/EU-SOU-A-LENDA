extends CharacterBody2D

@export var velocidade: float = 300.0

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var ultima_direcao:String = "baixo"

func movimento() -> void:
	var direcao = Input.get_vector("esquerda", "direita", "cima", "baixo")
	velocity =  direcao * velocidade
	
func resetar() -> void:
	if Input.is_action_just_pressed("resetar"):
		position = Vector2(50, 50)
		
func atualizar_animacao() -> void:
	if velocity == Vector2.ZERO:
		anim.play("parado_lado")
		return
	if velocity.x != 0:
		anim.flip_h = velocity.x > 0
	anim.play("andar_lado")		

func _physics_process(delta: float) -> void:
	movimento()
	atualizar_animacao()
	resetar()
	move_and_slide()

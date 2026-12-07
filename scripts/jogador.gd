extends CharacterBody2D

@export var velocidade: float = 300.0

func movimento() -> void:
	var direcao = Input.get_vector("esquerda", "direita", "cima", "baixo")
	velocity =  direcao * velocidade
	
func resetar() -> void:
	if Input.is_action_just_pressed("resetar"):
		position = Vector2(50, 50)

func _physics_process(delta: float) -> void:
	movimento()
	resetar()
	move_and_slide()

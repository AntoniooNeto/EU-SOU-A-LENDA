extends Area2D

@export var cura: int = 20

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(_on_corpo_entrou)

func _on_corpo_entrou(corpo: Node2D) -> void:
	if corpo.is_in_group("jogador"):
		if corpo.vida < corpo.vida_maxima:
			corpo.curar(cura)
			queue_free()
				

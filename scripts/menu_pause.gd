extends CanvasLayer

@onready var botao_voltar: Button = $Fundo/ColorRect/BotaoVoltar
@onready var botao_sair: Button = $Fundo/ColorRect/BotaoSair

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pausar"):
		alternar_pause()

func alternar_pause() -> void:
	var novo_estado = not get_tree().paused
	get_tree().paused = novo_estado
	visible = novo_estado

func _on_sair_pressed() -> void:

	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/tela_inicial.tscn")
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	botao_voltar.pressed.connect(alternar_pause)
	botao_sair.pressed.connect(_on_sair_pressed)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

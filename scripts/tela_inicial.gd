extends Control

@onready var botao_jogar: Button = $Button

func _on_jogar_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/mundo.tscn")
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().paused = false
	botao_jogar.pressed.connect(_on_jogar_pressed)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

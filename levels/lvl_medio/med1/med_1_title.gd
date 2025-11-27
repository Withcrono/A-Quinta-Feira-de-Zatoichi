extends Control

@onready var narracao: AudioStreamPlayer = $narracao
@onready var seguir: AudioStreamPlayer = $seguir


func _ready() -> void:
	narracao.play()
	$Button.grab_focus()
	await get_tree().create_timer(9).timeout
	seguir.play()


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/lvl_medio/med1/med1_fase.tscn")

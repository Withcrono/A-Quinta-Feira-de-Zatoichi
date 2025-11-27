extends Control

@onready var narracao: AudioStreamPlayer = $narracao
@onready var seguir: AudioStreamPlayer = $Seguir


func _ready() -> void:
	narracao.play()
	$Button.grab_focus()
	await get_tree().create_timer(7).timeout
	seguir.play()

func _on_button_pressed() -> void:
	SaveData._load()
	
	var tmp = SaveData.contents.fase
	
	if tmp == "res://levels/transicao/2ter.tscn":
		get_tree().change_scene_to_file("res://levels/transicao/3qua.tscn")
	if tmp == "res://levels/transicao/5sex.tscn":
		get_tree().change_scene_to_file("res://levels/transicao/6sab.tscn")

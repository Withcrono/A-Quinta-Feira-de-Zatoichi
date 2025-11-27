extends Control

func _ready() -> void:
	$Button.grab_focus()

func _on_button_pressed() -> void:
	SaveData._load()
	
	var tmp = SaveData.contents.fase
	
	if tmp == "res://levels/transicao/3qua.tscn":
		get_tree().change_scene_to_file("res://levels/transicao/4qui.tscn")
	if tmp == "res://levels/transicao/4qui.tscn":
		get_tree().change_scene_to_file("res://levels/transicao/5sex.tscn")

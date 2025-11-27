extends Control
@onready var narracao_1: AudioStreamPlayer = $narracao1
@onready var narracao_2: AudioStreamPlayer = $narracao2
@onready var continuar: AudioStreamPlayer = $continuar

var tmp=0

func _ready() -> void:
	narracao_1.play()
	$Button.grab_focus()
	await get_tree().create_timer(18).timeout
	trocar()
	await get_tree().create_timer(19).timeout
	continuar.play()

func _on_button_pressed() -> void:
	trocar()

func trocar():
	if tmp==0:
		tmp+=1
		$RichTextLabel.hide()
		narracao_1.stop()
		$RichTextLabel2.show()
		narracao_2.play()
	else:
		get_tree().change_scene_to_file("res://levels/tutorial/tutorial.tscn")

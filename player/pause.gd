extends Control
@onready var audio_continuar: AudioStreamPlayer = $continuar_audio
@onready var audio_sair: AudioStreamPlayer = $sair_audio


func _ready():
	$Panel/VBoxContainer/Sair.grab_focus()
	$Panel.hide()
	$ColorRect.hide()

func _input(event: InputEvent) -> void:
	
	if Input.is_action_just_pressed("ui_up") and get_tree().paused:
		#audio_continuar.play()
		audio_sair.play()
	if Input.is_action_just_pressed("ui_down") and get_tree().paused:
		audio_sair.play()
	if Input.is_action_just_pressed("ui_left") and get_tree().paused:
		#audio_continuar.play()
		audio_sair.play()
	if Input.is_action_just_pressed("ui_right") and get_tree().paused:
		audio_sair.play()
	
	if event.is_action_pressed("ataque") and get_tree().paused:
		resume()
		get_tree().change_scene_to_file("res://menu.tscn")
	if event.is_action_pressed("defesa") and get_tree().paused:
		resume()
		get_tree().change_scene_to_file("res://menu.tscn")
	
	
	if event.is_action_pressed("pausa") and !get_tree().paused:
		pause()
	elif event.is_action_pressed("pausa") and get_tree().paused:
		resume()

func resume():
	get_tree().paused = false
	$AnimationPlayer.play_backwards("blur")
	$Panel.hide()
	$ColorRect.hide()
	
func pause():
	get_tree().paused = true
	$AnimationPlayer.play("blur")
	$Panel.show()
	$ColorRect.show()

#func _on_continuar_pressed() -> void:
#	resume()

func _on_sair_pressed() -> void:
	resume()
	get_tree().change_scene_to_file("res://menu.tscn")
#	get_tree().quit()

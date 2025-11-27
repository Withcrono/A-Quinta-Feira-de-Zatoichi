extends Control

@onready var audio_iniciar = $iniciar_audio
@onready var audio_sair = $sair_audio
@onready var audio_treinar = $treinamento_audio
@onready var audio_continuar = $continuar_audio
@onready var trilha: AudioStreamPlayer = $trilha

func _ready() -> void:
	$GridContainer/iniciar.grab_focus()
	
func _process(delta):
	if Input.is_action_just_pressed("ui_up"):
		audio_iniciar.play()
	if Input.is_action_just_pressed("ui_down"):
		audio_sair.play()
	if Input.is_action_just_pressed("ui_left"):
		audio_treinar.play()
	if Input.is_action_just_pressed("ui_right"):
		audio_continuar.play()


func _on_treinar_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/tutorial/Narração.tscn")

func _on_iniciar_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/transicao/1seg.tscn")

func _on_continuar_pressed() -> void:
	SaveData._load()
	var tmp = SaveData.contents.fase
	if tmp == "placeholder":
		get_tree().change_scene_to_file("res://levels/tutorial/testlevel/mundo.tscn")
	else:
		get_tree().change_scene_to_file(tmp)


func _on_sair_pressed() -> void:
	get_tree().quit()

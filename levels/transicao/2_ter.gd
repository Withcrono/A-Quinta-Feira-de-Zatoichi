extends Control

@onready var ter: AudioStreamPlayer = $AudioStreamPlayer
var teste=true
var acao=1

func _ready() -> void:
	ter.play()
	
	await get_tree().create_timer(1.5).timeout
	
	mudar_mapa()

func mudar_mapa():
	SaveData._load()
	var tmp=SaveData.contents.tmp
	
	if tmp!=0:
		acao=tmp
	#else:
		#acao=randi()%4
	
	if acao==1:
		SaveData.contents.tmp=1
		SaveData.contents.fase="res://levels/transicao/2ter.tscn"
		SaveData._save()
		get_tree().change_scene_to_file("res://levels/lvl_descanso/desc1/desc1_title.tscn")
	elif acao==2:
		pass
	else:
		pass

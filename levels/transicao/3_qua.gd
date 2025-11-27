extends Control

@onready var qua: AudioStreamPlayer = $AudioStreamPlayer
var teste=true
var acao=1

func _ready() -> void:
	qua.play()
	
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
		SaveData.contents.fase="res://levels/transicao/3qua.tscn"
		SaveData._save()
		get_tree().change_scene_to_file("res://levels/lvl_medio/med1/med1_title.tscn")
	elif acao==2:
		pass
	else:
		pass

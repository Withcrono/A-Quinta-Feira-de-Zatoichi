extends Node

const save_file_path = "user://zatosave.json"

var contents : Dictionary = { "vida": 3, "fase": "placeholder", "tmp" : 0 }

func _ready():
	_load()

func _save():
	var arq = FileAccess.open(save_file_path, FileAccess.WRITE)
	#if arq == null:
	#	return
	var string_data=JSON.stringify(contents.duplicate())
	arq.store_line(string_data)
	#arq.store_var(contents.duplicate())
	arq.close()

func _load():
	if FileAccess.file_exists(save_file_path):
		var arq = FileAccess.open(save_file_path, FileAccess.READ)
		
		var json = JSON.new()
		
		var string_data = arq.get_line()
		
		if json.parse(string_data) == OK:
			var data = json.get_data()
			arq.close()
			contents.vida = data.vida
			contents.fase = data.fase
			contents.tmp = data.tmp
		
		#var data = arq.get_var()
		#arq.close()
		
		#var save = data.duplicate()
		#contents.vida = save.vida
		#contents.fase = save.fase
		#contents.tmp = save.tmp

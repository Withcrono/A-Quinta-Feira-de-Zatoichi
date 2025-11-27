extends Node3D

@onready var enemy = get_tree().get_nodes_in_group("enemy")


func _process(delta: float) -> void:
	
	print(enemy)

	if $Enemies.get_child_count()==0:
		get_tree().change_scene_to_file("res://levels/lvl_medio/med1/med1_end.tscn")

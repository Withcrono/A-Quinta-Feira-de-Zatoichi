extends Control

var tmp=0

func _ready() -> void:
	while tmp < 21:
		await get_tree().create_timer(2.5).timeout
		trocar()

func trocar():
	if tmp==0:
		$"Panel/leg 1".hide()
		$"Panel/leg 2".show()
		tmp=tmp+1
	elif tmp==1:
		$"Panel/leg 2".hide()
		$"Panel/leg 3".show()
		tmp=tmp+1
	elif tmp==2:
		$"Panel/leg 3".hide()
		$"Panel/leg 4".show()
		tmp=tmp+1
	elif tmp==3:
		$"Panel/leg 4".hide()
		$"Panel/leg 5".show()
		tmp=tmp+1
	elif tmp==4:
		$"Panel/leg 5".hide()
		$"Panel/leg 6".show()
		tmp=tmp+1
	elif tmp==5:
		$"Panel/leg 6".hide()
		$"Panel/leg 7".show()
		tmp=tmp+1
	elif tmp==6:
		$"Panel/leg 7".hide()
		$"Panel/leg 8".show()
		tmp=tmp+1
	elif tmp==7:
		$"Panel/leg 8".hide()
		$"Panel/leg 9".show()
		tmp=tmp+1
	elif tmp==8:
		$"Panel/leg 9".hide()
		$"Panel/leg 10".show()
		tmp=tmp+1
	elif tmp==9:
		$"Panel/leg 10".hide()
		$"Panel/leg 11".show()
		tmp=tmp+1
	elif tmp==10:
		$"Panel/leg 11".hide()
		$"Panel/leg 12".show()
		tmp=tmp+1
	elif tmp==11:
		$"Panel/leg 12".hide()
		$"Panel/leg 13".show()
		tmp=tmp+1
	elif tmp==12:
		$"Panel/leg 13".hide()
		$"Panel/leg 14".show()
		tmp=tmp+1
	elif tmp==13:
		$"Panel/leg 14".hide()
		$"Panel/leg 15".show()
		tmp=tmp+1
	elif tmp==14:
		$"Panel/leg 15".hide()
		$"Panel/leg 16".show()
		tmp=tmp+1
	elif tmp==15:
		$"Panel/leg 16".hide()
		$"Panel/leg 17".show()
		tmp=tmp+1
	elif tmp==16:
		$"Panel/leg 17".hide()
		$"Panel/leg 18".show()
		tmp=tmp+1
	elif tmp==17:
		$"Panel/leg 18".hide()
		$"Panel/leg 19".show()
		tmp=tmp+1
	elif tmp==18:
		$"Panel/leg 19".hide()
		$"Panel/leg 20".show()
		tmp=tmp+1
	elif tmp==19:
		$"Panel/leg 20".hide()
		tmp=tmp+1
	else:
		get_tree().change_scene_to_file("res://menu.gd")

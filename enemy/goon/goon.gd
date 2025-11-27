extends CharacterBody3D

##===================================##
##============ Entidades ============##
##===================================##
@onready var player : CharacterBody3D = get_tree().get_first_node_in_group("ichi")

##===================================##
##============ Animações ============##
##===================================##
@onready var animated_sprite_3d: AnimatedSprite3D = $AnimatedSprite3D

##==============================##
##============ Sons ============##
##==============================##
@onready var sommorto1: AudioStreamPlayer3D = $morto1
@onready var sommorto2: AudioStreamPlayer3D = $morto2
@onready var sommorto3: AudioStreamPlayer3D = $morto3
@onready var somcair: AudioStreamPlayer3D = $cair

@onready var passo_gbaixa: AudioStreamPlayer3D = $"passo gbaixa"
@onready var passo_galta: AudioStreamPlayer3D = $"passo galta"
@onready var somdefesa: AudioStreamPlayer3D = $defesa
@onready var somdano: AudioStreamPlayer3D = $dano
@onready var somataque_alta: AudioStreamPlayer3D = $"ataque alta"
@onready var somataque_baixa: AudioStreamPlayer3D = $"ataque baixa"
@onready var somataque: AudioStreamPlayer3D = $ataque

##===================================##
##============ Variáveis ============##
##===================================##
var can_move = true

var morto = false

var galta=true

var acao
var variacao

var move_speed = 145.0
var posicao = Vector3(3, 1, 1)

var gridpos = 0
var aproxteste = 0

##=================================##
##============ Raycast ============##
##=================================##
var olho=Vector3.UP*1.5

##================================##
##============ Código ============##
##================================##
func _ready() -> void:
	add_to_group("enemy")
	can_move = true
	gridpos = 0
	variacao = randf()
	acao = randi()%3
	if acao == 1:
		galta = true
	else:
		galta = false

func _physics_process(delta):
	if morto:
		return
	
	if can_move:
		can_move=false
		acao = randi()%11
		
		if acao == 1:
			if gridpos == 0:
				aprox()
			else:
				print("esq V")
				print(gridpos)
				print (global_position)
				mover_esquerda()
				print (global_position)
		elif acao == 2:
			if gridpos == 0:
				aprox()
			else:
				print("dir V")
				print(gridpos)
				print (global_position)
				mover_direita()
				print (global_position)
		elif acao == 3:
			if gridpos == 0:
				aprox()
			else:
				print("esq V")
				print(gridpos)
				print (global_position)
				mover_esquerda()
				print (global_position)
		elif acao == 4:
			if gridpos == 0:
				aprox()
			else:
				print("dir V")
				print(gridpos)
				print (global_position)
				mover_direita()
				print (global_position)
		elif acao == 5:
			guarda()
		elif acao == 6:
			pass
		elif acao == 7:
			pass
		elif acao == 8:
			pass
		elif acao == 9:
			ataque()
			#pass
		elif acao == 10: # se estiver longe, se aproxima para lugar aleatório
			print("prox v")
			if gridpos == 0:
				aprox()
			else:
				afastar()
		
		await get_tree().create_timer(1.5+variacao).timeout
		can_move=true

func aprox():
	acao = randi()%5
	move_speed = 450.0
	if acao==1: # ta no 1
		var query = PhysicsRayQueryParameters3D.create(global_position+olho,Vector3(1, 1, -1),1)
		var result = get_world_3d().direct_space_state.intersect_ray(query)
		if result.is_empty():
			mover (Vector3(1, 1, -1)) # pos 1
			await get_tree().create_timer(0.5).timeout
			mover (Vector3(1, 1, -1)) # pos 1
			gridpos=1
		else:
			aprox()
	elif acao==2:
		var query = PhysicsRayQueryParameters3D.create(global_position+olho,Vector3(3, 1, 1),1)
		var result = get_world_3d().direct_space_state.intersect_ray(query)
		if result.is_empty():
			mover (Vector3(3, 1, 1)) # pos 2
			await get_tree().create_timer(0.5).timeout
			mover (Vector3(3, 1, 1)) # pos 2
			gridpos=2
		else:
			aprox()
	elif acao==3:
		var query = PhysicsRayQueryParameters3D.create(global_position+olho,Vector3(1, 1, 3),1)
		var result = get_world_3d().direct_space_state.intersect_ray(query)
		if result.is_empty():
			mover (Vector3(1, 1, 3)) # pos 3
			await get_tree().create_timer(0.5).timeout
			mover (Vector3(1, 1, 3))
			gridpos=3
		else:
			aprox()
	elif acao==4:
		var query = PhysicsRayQueryParameters3D.create(global_position+olho,Vector3(-1, 1, 1),1)
		var result = get_world_3d().direct_space_state.intersect_ray(query)
		if result.is_empty():
			mover (Vector3(-1, 1, 1)) # pos 4
			await get_tree().create_timer(0.5).timeout
			mover (Vector3(-1, 1, 1))
			gridpos=4
		else:
			aprox()
	move_speed = 145.0

func afastar():
	acao = randi()%4
	var afastarpos
	
	if gridpos==1: # ta no 1
		if acao == 1:
			afastarpos = Vector3(-1, 1, -5)
		elif acao == 2:
			afastarpos = Vector3(1, 1, -5)
		else:
			afastarpos = Vector3(3, 1, -5)
	elif gridpos==2:
		if acao == 1:
			afastarpos = Vector3(7, 1, 1)
		elif acao == 2:
			afastarpos = Vector3(7, 1, -1)
		else:
			afastarpos = Vector3(7, 1, 3)
	elif gridpos==3:
		if acao == 1:
			afastarpos = Vector3(3, 1, 7)
		elif acao == 2:
			afastarpos = Vector3(1, 1, 7)
		else:
			afastarpos = Vector3(-1, 1, 7)
	elif gridpos==4:
		if acao == 1:
			afastarpos = Vector3(-5, 1, 3)
		elif acao == 2:
			afastarpos = Vector3(-5, 1, 1)
		else:
			afastarpos = Vector3(-5, 1, -1)
	
	
	var query = PhysicsRayQueryParameters3D.create(global_position+olho,afastarpos,1)
	var result = get_world_3d().direct_space_state.intersect_ray(query)
	if result.is_empty():
		mover(afastarpos)
		await get_tree().create_timer(0.5).timeout
		mover(afastarpos)
		gridpos=0
		aproxteste=0
	elif aproxteste == 3:
		return
	else:
		aproxteste+=1
		afastar()

func mover_esquerda():
	if gridpos==1: # ta no 1
		mover (Vector3(3, 1, -1))
		await get_tree().create_timer(0.3).timeout
		mover (Vector3(3, 1, 1)) # pos 2
		gridpos=2
	elif gridpos==2:
		mover (Vector3(3, 1, 3))
		await get_tree().create_timer(0.3).timeout
		mover (Vector3(1, 1, 3)) # pos 3
		gridpos=3
	elif gridpos==3:
		mover (Vector3(-1, 1, 3))
		await get_tree().create_timer(0.3).timeout
		mover (Vector3(-1, 1, 1)) # pos 4
		gridpos=4
	elif gridpos==4:
		mover (Vector3(-1, 1, -1))
		await get_tree().create_timer(0.3).timeout
		mover (Vector3(1, 1, -1)) # pos 1
		gridpos=1
	
func mover_direita():
	if gridpos==1: # ta no 1
		mover (Vector3(-1, 1, -1))
		await get_tree().create_timer(0.3).timeout
		mover (Vector3(-1, 1, 1)) # pos 4
		gridpos=4
	elif gridpos==2:
		mover (Vector3(3, 1, -1))
		await get_tree().create_timer(0.3).timeout
		mover (Vector3(1, 1, -1)) # pos 1
		gridpos=1
	elif gridpos==3:
		mover (Vector3(3, 1, 3))
		await get_tree().create_timer(0.3).timeout
		mover (Vector3(3, 1, 1)) # pos 2
		gridpos=2
	elif gridpos==4:
		mover (Vector3(-1, 1, 3))
		await get_tree().create_timer(0.3).timeout
		mover (Vector3(1, 1, 3)) # pos 3
		gridpos=3

func mover(pos):
	var query = PhysicsRayQueryParameters3D.create(global_position+olho,pos,1)
	var result = get_world_3d().direct_space_state.intersect_ray(query)
	if result.is_empty():
		var dir = global_position.direction_to(pos)
		velocity = dir * move_speed
		move_and_slide()
		
		if galta:
			passo_galta.play()
		else:
			passo_gbaixa.play()
		
		#if gridpos > 0:
		#	await get_tree().create_timer(2).timeout
		#	velocity = Vector3.ZERO
		#	move_and_slide()
		#else:
		#	await get_tree().create_timer(3).timeout
		#	velocity = Vector3.ZERO
		#	move_and_slide()

func guarda():
	galta=!galta
	if galta:
		animated_sprite_3d.play("alta")
	else:
		animated_sprite_3d.play("baixa")

func ataque():
	var distancia : float = global_position.distance_to(Vector3(1, 1, 1))
	if distancia > 3:
		return
	
	var query = PhysicsRayQueryParameters3D.create(global_position+olho,Vector3(1, 1, 1)+olho,1)
	var result = get_world_3d().direct_space_state.intersect_ray(query)
	if result.is_empty():
		if galta:
			animated_sprite_3d.play("alta_ataque")
			somataque_alta.play()
		else:
			animated_sprite_3d.play("baixa_ataque")
			somataque_baixa.play()
		
		await get_tree().create_timer(0.4).timeout
		somataque.play()
		await get_tree().create_timer(0.4).timeout
		player.morteichi(galta)
	
	

func morrer(guardaichi):
	if morto:
		return
	
	if guardaichi==galta:
		animated_sprite_3d.play("defesa")
		somdefesa.play()
		await get_tree().create_timer(0.3).timeout
		if galta:
			animated_sprite_3d.play("alta")
		else:
			animated_sprite_3d.play("baixa")
	else:
		morto=true
		somdano.play()
		
		acao=randi()%4
		if acao==1:
			sommorto1.play()
		elif acao==2:
			sommorto2.play()
		else:
			sommorto3.play()
		animated_sprite_3d.play("morte")
		somcair.play()
		await get_tree().create_timer(.9).timeout
		queue_free()

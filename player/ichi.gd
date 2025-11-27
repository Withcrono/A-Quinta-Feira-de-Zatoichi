extends CharacterBody3D
class_name ichi

##===================================##
##============ Entidades ============##
##===================================##
@onready var raycast=$RayCast3D
@onready var ray_cast_3d=$RayCast3D
@onready var timer: Timer = $Timer


##===================================##
##============ Animações ============##
##===================================##
@onready var guarda=$CanvasLayer/Espada/AnimatedSprite2D
@onready var vida=$CanvasLayer/Vida/AnimatedSprite2D

##==============================##
##============ Sons ============##
##==============================##
@onready var somguarda = $Guarda
@onready var somataque = $Atacar
@onready var somdefende = $Defender
@onready var somimpacto = $Impacto
@onready var somcansado: AudioStreamPlayer = $Cansado
@onready var somdescansou: AudioStreamPlayer = $Descansou
@onready var som2_de_vida: AudioStreamPlayer = $"2 de vida"
@onready var som1_de_vida: AudioStreamPlayer = $"1 de vida"
@onready var somdano: AudioStreamPlayer = $dano

##===================================##
##============ Variáveis ============##
##===================================##
const SPEED = 5.0

@export var pontosvida=3

var pode_atacar = true ## se pode atacar
var pode_defender = true ## se pode defender
var pode_mexer = true ## se pode trocar de guarda

var galta = false ## se a guarda está alta ou baixa
var defendendo = false ## se está defendendo
var virando=false

var morto = false ## se ta morto

var teste1 = false ## para arrumar a animação da guarda alta
var teste2 = false ## para arrumar a animação da guarda baixa

##================================##
##============ Código ============##
##================================##

func _ready():
	add_to_group("ichi")
	setVida()

##============ Controles ============##
func _process(delta):
	if morto: ## só deixa agir se tiver vivo
		return
	
	if Input.is_action_pressed("ataque"): ## vai direto
		ataque()
		
	if Input.is_action_just_pressed("defesa"): ## segura pra defender
		defesa()
	if Input.is_action_just_released("defesa"): ## solta
		defesa()
		
	if Input.is_action_just_pressed("cima"):
		galta=true
		mudarGuarda() ## enquanto tiver segurando, a guarda é alta
	if Input.is_action_just_released("cima"):
		galta=false
		mudarGuarda() ## quando soltar, chama a func dnv e troca para baixa
	
##============ Controle de camera ============##
func _unhandled_input(event: InputEvent): ## só funciona fora de menu
	if morto: ## só deixa agir se tiver vivo
		return
	
	if event.is_action_pressed("direita"):
		rotation_degrees.y -= 90
		virando=true
	elif event.is_action_pressed("esquerda"):
		rotation_degrees.y -= -90
		virando=true
	elif event.is_action_pressed("baixo"):
		rotation_degrees.y -= 180
		virando=true
	
	await get_tree().create_timer(1)
	virando=false

##============ Código de troca de guarda ============##
func mudarGuarda():
	if pode_mexer and !morto:
		
		if galta and !defendendo: ## Sobe a defesa
			guarda.play("alta")
			somguarda.play()
		
		await get_tree().create_timer(0.1).timeout ## espera para abaixar
		
		if !galta and !defendendo: ## Se soltar, baixa a defesa
			guarda.play("trans_idle")
			somguarda.play()

##============ Código do ataque ============##
func ataque():
	if pode_atacar and !morto:
		if galta:
			guarda.play("ataque_alta")
			somataque.play()
			pode_atacar=false
			if raycast.is_colliding() and raycast.get_collider().has_method("morrer"):
				raycast.get_collider().morrer(galta)
		elif !galta:
			guarda.play("ataque_idle")
			somataque.play()
			pode_atacar=false
			if raycast.is_colliding() and raycast.get_collider().has_method("morrer"):
				raycast.get_collider().morrer(galta)
		
		await get_tree().create_timer(1).timeout ## espera para atacar dnv
		pode_atacar=true

##============ Código da defesa ============##
func defesa():
	if pode_defender and !morto:
		defendendo = !defendendo
		
		if !defendendo:
			if galta and !teste2:
				guarda.play_backwards("defesa_trans_alta")
			elif teste1: ## se começar alta e terminar baixa
				guarda.play("defesa_trans_alta_idle")
				teste1=false
			elif !galta or teste2:
				guarda.play_backwards("defesa_trans_idle")
				await get_tree().create_timer(0.5).timeout
				if galta:
					guarda.play("alta")
				teste2=false
			await get_tree().create_timer(0.5).timeout
			pode_mexer=true
			pode_atacar=true
		
		if defendendo:
			if galta: ## alta
				teste1=true
				guarda.play("defesa_trans_alta")
			elif !galta: ## baixa
				teste2=true
				guarda.play("defesa_trans_idle")
			
			pode_atacar=false
			pode_mexer=false
			
			somdefende.play()
			timer.start(3)

##============ Timer de cansaço ============##
func _on_timer_timeout() -> void:
	if Input.is_action_pressed("defesa"): ## se cansa se segurar por mais de 3 segundos
		guarda.play_backwards("cansado")
		somcansado.play()
		pode_defender=false
		defendendo=false
		await get_tree().create_timer(3).timeout
		guarda.play_backwards("idle") ## descansou
		somdescansou.play()
		galta=false
		pode_mexer=true
		pode_atacar=true
		pode_defender=true

##============ Morte ============##
func setVida():
	if pontosvida==3:
		vida.play("3")
	elif pontosvida==2:
		vida.play("2")
	else:
		vida.play("1")

func curar():
	pontosvida=3

func morteichi(guardainimigo):
	if virando or guardainimigo == galta and defendendo:
		somimpacto.play()
	else:
		somdano.play()
		pontosvida -= 1
	
	if pontosvida == 2:
		som2_de_vida.play()
	elif pontosvida == 1:
		som2_de_vida.stop()
		som1_de_vida.play()
	
	setVida()
	
	if pontosvida <= 0:
		get_tree().change_scene_to_file("res://player/morte.tscn")

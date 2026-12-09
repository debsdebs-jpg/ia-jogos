# Pronto: ações do guarda. A decisão fica em aluno/.
class_name Guarda
extends CharacterBody2D

var velocidade := 900.0
var indice_rota := 0
var recarga := 0.0
var tempo_procura := 0.0
var destino_procura := Vector2.ZERO
@export var duracao_procura := 10.0
@export var raio_chegada: float = 800.0
@export var raio_parada: float = 50.0
var forca := Vector2.ZERO
var forca_max := 900

@onready var sensor = $Sensor
@onready var controle = $Controle
@onready var jogador = get_parent().get_node("Jogador")
@onready var pontos = get_parent().get_node("Rota").get_children()

func _ready() -> void:
	sensor.jogador = jogador
	controle.iniciar(self)

func _physics_process(delta: float) -> void:
	if forca != Vector2.ZERO:
		var aceleracao = forca.limit_length(forca_max)
		velocity = (velocity + aceleracao * delta).limit_length(velocidade)
	sensor.atualizar(delta)
	controle.atualizar(delta)
	move_and_slide()
	

func viu_jogador() -> bool:
	return sensor.visivel

func sem_visao() -> bool:
	return sensor.tempo_sem_ver > 3.0

func perto_do_jogador() -> bool:
	return global_position.distance_to(jogador.global_position) <= 56.0

func patrulhar(delta: float) -> void:
	var destino: Vector2 = pontos[indice_rota].global_position
	if global_position.distance_to(destino) < 12.0:
		indice_rota = (indice_rota + 1) % pontos.size()
		destino = pontos[indice_rota].global_position
	forca = mover_para(destino, delta)

func perseguir(delta: float) -> void:
	forca = mover_para(jogador.global_position, delta) 

func preparar_ataque() -> void:
	recarga = 0.0

func atacar(delta: float) -> void:
	velocity = Vector2.ZERO
	recarga -= delta
	if recarga <= 0.0:
		recarga = 0.8
		if viu_jogador() and perto_do_jogador():
			jogador.receber_cura(8)

func iniciar_procura() -> void:
	destino_procura = sensor.ultima_posicao
	tempo_procura = 0.0

func procura_terminou() -> bool:
	return tempo_procura >= duracao_procura 

func procurar(delta: float) -> void:
	tempo_procura += delta
	forca = mover_para(destino_procura, delta)

func mover_para(destino: Vector2, delta: float) -> Vector2:
	var direcao = destino - self.global_position
	var rapidez = self.velocidade
	var distancia = direcao.length()
	rapidez *= minf(distancia / self.raio_chegada, 1)
	var desejada = direcao.normalized() * rapidez
	return desejada - self.velocity

	
	#var direcao = destino - global_position
	#if direcao.length() < 12.0:
	#	velocity = Vector2.ZERO
	#	return
	#var desejada = direcao.normalized() * velocidade
	#velocity = velocity.move_toward(desejada, 6000.0 * delta)
	

# Pronto: ações do guarda. A decisão fica em aluno/.
class_name Guarda
extends CharacterBody2D

var velocidade := 115.0
var indice_rota := 0
var recarga := 0.0
var tempo_procura := 0.0
var destino_procura := Vector2.ZERO

@onready var sensor = $Sensor
@onready var controle = $Controle
@onready var jogador = get_parent().get_node("Jogador")
@onready var pontos = get_parent().get_node("Rota").get_children()

func _ready() -> void:
	sensor.jogador = jogador
	controle.iniciar(self)

func _physics_process(delta: float) -> void:
	sensor.atualizar(delta)
	velocity = Vector2.ZERO
	controle.atualizar(delta)
	move_and_slide()

func viu_jogador() -> bool:
	return sensor.visivel

func sem_visao() -> bool:
	return sensor.tempo_sem_ver > 3.0

func perto_do_jogador() -> bool:
	return global_position.distance_to(jogador.global_position) <= 56.0

func patrulhar() -> void:
	var destino: Vector2 = pontos[indice_rota].global_position
	if global_position.distance_to(destino) < 12.0:
		indice_rota = (indice_rota + 1) % pontos.size()
		destino = pontos[indice_rota].global_position
	mover_para(destino)

func perseguir() -> void:
	mover_para(jogador.global_position)

func preparar_ataque() -> void:
	recarga = 0.0

func atacar(delta: float) -> void:
	velocity = Vector2.ZERO
	recarga -= delta
	if recarga <= 0.0:
		recarga = 0.8
		if viu_jogador() and perto_do_jogador():
			jogador.receber_dano(8)

func iniciar_procura() -> void:
	destino_procura = sensor.ultima_posicao
	tempo_procura = 0.0

func procura_terminou() -> bool:
	return tempo_procura >= 4.0 or global_position.distance_to(destino_procura) < 14.0

func procurar(delta: float) -> void:
	tempo_procura += delta
	mover_para(destino_procura)

func mover_para(destino: Vector2) -> void:
	velocity = global_position.direction_to(destino) * velocidade

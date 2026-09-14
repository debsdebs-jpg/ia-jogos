# Pronto: alcance, parede e memória da visão.
extends Node2D

var jogador: Node2D
var alcance := 240.0
var visivel := false
var tempo_sem_ver := INF
var ultima_posicao := Vector2.ZERO

func atualizar(delta: float) -> void:
	visivel = false
	if global_position.distance_to(jogador.global_position) <= alcance:
		var raio := PhysicsRayQueryParameters2D.create(global_position, jogador.global_position, 1)
		visivel = get_world_2d().direct_space_state.intersect_ray(raio).is_empty()
	if visivel:
		tempo_sem_ver = 0.0
		ultima_posicao = jogador.global_position
	else:
		tempo_sem_ver += delta

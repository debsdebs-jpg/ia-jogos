class_name Maquina
extends Node

var atual: Estado

func iniciar(contexto: Guarda, primeiro: String = "Patrulhar") -> void:
	# Complete no slide indicado em docs/ROTEIRO.md.
	pass

func trocar(nome: String) -> void:
	# Complete no slide indicado em docs/ROTEIRO.md.
	pass

func atualizar(delta: float) -> void:
	# Complete no slide indicado em docs/ROTEIRO.md.
	pass

func parar() -> void:
	if atual != null:
		atual.sair()
	atual = null

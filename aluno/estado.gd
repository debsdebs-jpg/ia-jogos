## Contrato de um estado. Todo estado deste laboratório herda desta classe.
##
## A máquina preenche os dois campos antes de usar o estado:
##   guarda  — as ações e consultas prontas (lista em docs/ACOES_PRONTAS.md)
##   maquina — quem faz as trocas: chame maquina.trocar("NomeDoNó")
##
## Os três métodos são o ciclo de vida. Saber em qual deles escrever é
## metade do exercício:
##   entrar()    uma vez, ao assumir o estado    — prepare o que é de uso único
##   atualizar() a cada quadro, enquanto ativo   — decida e aja
##   sair()      uma vez, ao deixar o estado     — desfaça o que entrar() montou
##
## Você não edita este arquivo. Leia-o antes do passo 9.
class_name Estado
extends Node

var guarda: Guarda
var maquina: Node

func entrar() -> void:
	pass

func atualizar(_delta: float) -> void:
	pass

func sair() -> void:
	pass

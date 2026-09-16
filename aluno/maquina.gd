## O motor da máquina de estados — o mesmo código serve à máquina de cima
## (bloco B) e à submáquina dentro de Combate (bloco C).
##
## Os estados são os nós filhos deste nó, e o nome do nó é o nome do estado.
## É por isso que trocar() recebe uma String: ela é procurada com get_node().
##
## Três funções para completar: iniciar, trocar e atualizar.
class_name Maquina
extends Node

var atual: Estado

## PASSO 9. Chamada uma vez, quando o guarda nasce.
##
## Faça: dar a cada nó filho o contexto (`contexto`) e uma referência a esta
## máquina (`self`), e então entrar no estado chamado `primeiro`.
## Percorra os filhos com get_children().
func iniciar(contexto: Guarda, primeiro: String = "Patrulhar") -> void:
	pass

## PASSO 10. A única porta de troca de estado. Todo mundo passa por aqui.
##
## Faça: achar o filho chamado `nome`; se já for o estado atual, não faça nada;
## senão, sair() do atual antes de entrar() no novo.
## A ordem importa: sair primeiro, entrar depois.
func trocar(nome: String) -> void:
	pass

## PASSO 11. Chamada a cada quadro pelo guarda.
##
## Faça: atualizar somente o estado atual. Os outros não rodam — é essa a
## economia da máquina de estados.
func atualizar(delta: float) -> void:
	pass

## Pronto. Encerra o estado ativo sem entrar em outro.
## Combate usa isto no passo 25, ao sair.
func parar() -> void:
	if atual != null:
		atual.sair()
	atual = null

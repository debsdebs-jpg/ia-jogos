## Atacar: para de andar e golpeia enquanto o jogador está ao alcance.
extends Estado

## PASSO 15. Roda uma vez, ao assumir o estado.
##
## Faça: deixar a recarga pronta, para que o primeiro golpe não espere.
## Disponível: guarda.preparar_ataque()
func entrar() -> void:
	pass

## PASSO 16. Duas saídas e uma ação, nesta ordem:
##
##   perdeu a visão      -> Procurar
##   o jogador se afastou -> Perseguir
##   nenhum dos dois     -> golpeia
##
## Disponível: guarda.sem_visao(), guarda.perto_do_jogador(), guarda.atacar(delta)
##
## A primeira saída é a mesma de perseguir.gd. É a repetição que o bloco C
## vai eliminar.
func atualizar(delta: float) -> void:
	pass

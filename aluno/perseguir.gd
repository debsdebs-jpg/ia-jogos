## Perseguir: vai atrás do jogador enquanto o enxerga.
extends Estado

## PASSO 14. Duas saídas e uma ação, nesta ordem:
##
##   perdeu a visão      -> Procurar
##   chegou perto        -> Atacar
##   nenhum dos dois     -> continua perseguindo
##
## Disponível: guarda.sem_visao(), guarda.perto_do_jogador(), guarda.perseguir()
##
## A primeira saída é a que você vai apagar no passo 28: ela também existe,
## igualzinha, em atacar.gd. Repare nela agora para reconhecê-la depois.
func atualizar(_delta: float) -> void:
	pass

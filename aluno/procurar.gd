## Procurar: caminha até o último lugar onde o jogador foi visto.
extends Estado

## PASSO 17. Roda uma vez, ao assumir o estado.
##
## Faça: fixar o destino da procura e zerar o relógio dela.
## Disponível: guarda.iniciar_procura()
##
## Por que aqui e não em atualizar()? Porque o destino precisa ser o lugar
## onde o jogador sumiu — se recalculasse a cada quadro, nunca seria alcançado.
func entrar() -> void:
	pass

## PASSO 18. Duas saídas e uma ação, nesta ordem:
##
##   reavistou o jogador -> Perseguir
##   a procura acabou    -> Patrulhar
##   nenhum dos dois     -> caminha até o destino
##
## Disponível: guarda.viu_jogador(), guarda.procura_terminou(), guarda.procurar(delta)
##
## No bloco C (passo 27) a primeira troca passa a ter Combate como destino.
func atualizar(delta: float) -> void:
	pass

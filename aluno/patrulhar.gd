## Patrulhar: percorre a rota até avistar o jogador.
extends Estado

## PASSO 12. Decida antes de agir.
##
## Faça: se viu o jogador, troque de estado e saia da função; caso contrário,
## siga a rota.
## Disponível: guarda.viu_jogador(), guarda.patrulhar()
##
## No bloco C (passo 27) o destino desta troca muda de Perseguir para Combate.
func atualizar(delta: float) -> void:
	if guarda.viu_jogador():
		maquina.trocar("Perseguir")
		return
	guarda.patrulhar(delta)

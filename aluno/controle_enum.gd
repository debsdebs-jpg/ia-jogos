## BLOCO A — pronto, para ler. Você não altera nada aqui.
##
## Esta é a forma ingênua: um enum guarda o estado e um match decide tudo
## num único arquivo. Funciona, e é a referência contra a qual você vai
## comparar os blocos B e C.
##
## Duas coisas para reparar antes de seguir (passos 5 e 6):
##   1. cada ramo do match faz a ação do estado e decide a próxima transição;
##   2. a regra "perdi a visão de vista, vou procurar" aparece DUAS vezes,
##      em PERSEGUIR e em ATACAR. Guarde esse número: 2.
##      No bloco B ela continua em dois lugares. No bloco C vira um só.

extends Node

enum Estado { VASCULHAR, ACOMPANHANDO, PARADO, PROCURAR }
var estado := Estado.PARADO
var guarda: Guarda

func iniciar(contexto: Guarda) -> void:
	guarda = contexto

func atualizar(delta: float) -> void:
	match estado:
		Estado.PARADO:
			guarda.atacar(delta)
			if guarda.sem_visao():
				guarda.iniciar_procura()
				estado = Estado.PROCURAR
			elif not guarda.perto_do_jogador():
				estado = Estado.ACOMPANHANDO
		Estado.ACOMPANHANDO:
			guarda.perseguir(delta)
			if guarda.sem_visao():
				guarda.iniciar_procura()
				estado = Estado.PROCURAR
			elif guarda.perto_do_jogador():
				guarda.preparar_ataque()
				estado = Estado.PARADO
		Estado.PROCURAR:
			guarda.procurar(delta)
			if guarda.viu_jogador():
				estado = Estado.ACOMPANHANDO
			elif guarda.procura_terminou():
				estado = Estado.VASCULHAR
		Estado.VASCULHAR:
			guarda.patrulhar(delta)
			if guarda.viu_jogador():
				estado = Estado.ACOMPANHANDO

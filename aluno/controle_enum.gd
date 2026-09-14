extends Node

enum Estado { PATRULHAR, PERSEGUIR, ATACAR, PROCURAR }
var estado := Estado.PATRULHAR
var guarda: Guarda

func iniciar(contexto: Guarda) -> void:
	guarda = contexto

func atualizar(delta: float) -> void:
	match estado:
		Estado.PATRULHAR:
			guarda.patrulhar()
			if guarda.viu_jogador():
				estado = Estado.PERSEGUIR
		Estado.PERSEGUIR:
			guarda.perseguir()
			if guarda.sem_visao():
				guarda.iniciar_procura()
				estado = Estado.PROCURAR
			elif guarda.perto_do_jogador():
				guarda.preparar_ataque()
				estado = Estado.ATACAR
		Estado.ATACAR:
			guarda.atacar(delta)
			if guarda.sem_visao():
				guarda.iniciar_procura()
				estado = Estado.PROCURAR
			elif not guarda.perto_do_jogador():
				estado = Estado.PERSEGUIR
		Estado.PROCURAR:
			guarda.procurar(delta)
			if guarda.viu_jogador():
				estado = Estado.PERSEGUIR
			elif guarda.procura_terminou():
				estado = Estado.PATRULHAR

# Pronto: atalhos reposicionam os corpos. A FSM continua escolhendo o estado.
extends Node2D

@onready var guarda = $Guarda
@onready var jogador = $Jogador

func _unhandled_key_input(event: InputEvent) -> void:
	if not event.is_pressed() or event.is_echo():
		return
	if event.keycode == KEY_R:
		get_tree().reload_current_scene()
	elif event.keycode in [KEY_1, KEY_2, KEY_3, KEY_4]:
		preparar_caso(event.keycode - KEY_0)

func preparar_caso(numero: int) -> void:
	guarda.velocity = Vector2.ZERO
	jogador.velocity = Vector2.ZERO
	jogador.vida = 100
	jogador.position = guarda.position
	if numero == 1:
		jogador.position = Vector2(1000, 570)
	else:
		guarda.position = Vector2(545, 340)
		if numero == 2:
			jogador.position = Vector2(415, 340)
		elif numero == 3:
			jogador.position = Vector2(495, 340)
		elif numero == 4:
			if Aparencia.nome_do_estado(guarda.controle).ends_with("Atacar"):
				jogador.position = Vector2(600, 340)
			else:
				jogador.position = Vector2(800, 340)

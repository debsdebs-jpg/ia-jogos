# Pronto: controle pelas setas e vida do jogador.
extends CharacterBody2D

var vida := 10

func _physics_process(_delta: float) -> void:
	velocity = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down") * 190.0
	move_and_slide()

func receber_cura(valor: int) -> void:
	vida = maxi(0, vida + valor)
	if vida >= 101:
		vida = 100

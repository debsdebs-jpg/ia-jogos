# Pronto: desenhos e rótulos. Nenhum estado escolhe cores.
class_name Aparencia
extends Node2D

@export var e_jogador := false
@onready var corpo = get_parent()
@onready var rotulo: Label = $Rotulo

func _process(_delta: float) -> void:
	rotulo.text = "Vida: %d" % corpo.vida if e_jogador else nome_do_estado(corpo.controle)
	queue_redraw()

func _draw() -> void:
	if e_jogador:
		draw_circle(Vector2.ZERO, 12.0, Color("2878c7"))
		return
	var nome: String = nome_do_estado(corpo.controle)
	var cor := Color("64748b")
	if nome.ends_with("Vasculhar"):
		cor = Color("16a372")
	elif nome.ends_with("Acompanhar"):
		cor = Color("e3a000")
	elif nome.ends_with("Parado"):
		cor = Color("a36f67ff")
	elif nome.ends_with("Procurar"):
		cor = Color("8554c9")
	draw_circle(Vector2.ZERO, 15.0, cor)
	var visao := Color(0.7, 0.7, 0.7, 0.6)
	if corpo.sensor.visivel:
		visao = Color(0.85, 0.6, 0.1, 0.6)
	draw_arc(Vector2.ZERO, 240.0, 0.0, TAU, 64, visao, 1.0)
	draw_arc(Vector2.ZERO, 56.0, 0.0, TAU, 32, Color(0.8, 0.2, 0.2, 0.4), 1.0)

static func nome_do_estado(controle: Node) -> String:
	if not controle is Maquina:
		return ["Vasculhar", "Acompanhar", "Parado", "Procurar"][controle.estado]
	if controle.atual == null:
		return "Sem estado"
	if controle.atual.has_node("Submaquina"):
		return "Combate/" + nome_do_estado(controle.atual.get_node("Submaquina"))
	return controle.atual.name

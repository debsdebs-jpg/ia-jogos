# Pronto: paredes e desenho da rota.
extends Node2D

const PAREDES = [Rect2(32, 72, 1088, 16), Rect2(32, 616, 1088, 16),
	Rect2(32, 72, 16, 560), Rect2(1104, 72, 16, 560),
	Rect2(560, 260, 24, 180), Rect2(300, 420, 130, 24), Rect2(780, 240, 130, 24)]
const ROTA = [Vector2(160, 140), Vector2(980, 140), Vector2(980, 520), Vector2(160, 520)]

func _ready() -> void:
	for parede in PAREDES:
		var corpo := StaticBody2D.new()
		corpo.position = parede.get_center()
		corpo.collision_layer = 1
		corpo.collision_mask = 0
		var colisao := CollisionShape2D.new()
		var forma := RectangleShape2D.new()
		forma.size = parede.size
		colisao.shape = forma
		corpo.add_child(colisao)
		add_child(corpo)

func _draw() -> void:
	for parede in PAREDES:
		draw_rect(parede, Color("c9ced4"))
	for i in range(4):
		draw_line(ROTA[i], ROTA[(i + 1) % 4], Color("bcc6cf"), 1.0)
		draw_circle(ROTA[i], 3.0, Color("94a3b8"))

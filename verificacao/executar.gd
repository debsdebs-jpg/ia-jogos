extends SceneTree

func _initialize() -> void:
	root.add_child(load("res://verificacao/verificar.gd").new())

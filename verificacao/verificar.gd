# Pronto: este verificador usa o código do aluno e as cenas reais.
extends Node

var total := 0
var falhas := 0
var painel: Label

class EstadoTeste extends Estado:
	var eventos: Array[String] = []
	func entrar() -> void:
		eventos.append(name + ".entrar")
	func atualizar(_delta: float) -> void:
		eventos.append(name + ".atualizar")
	func sair() -> void:
		eventos.append(name + ".sair")

func _ready() -> void:
	painel = Label.new()
	painel.position = Vector2(48, 24)
	painel.add_theme_font_size_override("font_size", 22)
	painel.add_theme_color_override("font_color", Color("1f2937"))
	add_child(painel)
	painel.text = "Verificando o projeto..."
	call_deferred("_executar")

func conferir(nome: String, passou: bool) -> void:
	total += 1
	if not passou:
		falhas += 1
	print(("OK: " if passou else "FALHA: ") + nome)

func quadros(segundos: float) -> void:
	for i in range(int(ceil(segundos * 60.0))):
		await get_tree().physics_frame
		await get_tree().process_frame

func arena() -> Node2D:
	var cena = load("res://cenas/jogo.tscn").instantiate()
	add_child(cena)
	painel.visible = false
	cena.get_node("Ajuda").text = "Verificação em andamento. Aguarde..."
	cena.set_process_unhandled_key_input(false)
	cena.get_node("Jogador").set_physics_process(false)
	await quadros(0.05)
	return cena

func preparar(cena: Node, numero: int) -> void:
	var tecla := InputEventKey.new()
	tecla.keycode = KEY_0 + numero
	tecla.pressed = true
	cena._unhandled_key_input(tecla)

func motor() -> void:
	var contexto := Guarda.new()
	var maquina := Maquina.new()
	var a := EstadoTeste.new()
	var b := EstadoTeste.new()
	var eventos: Array[String] = []
	a.name = "A"
	b.name = "B"
	a.eventos = eventos
	b.eventos = eventos
	maquina.add_child(a)
	maquina.add_child(b)
	add_child(maquina)
	maquina.iniciar(contexto, "A")
	conferir("motor injeta guarda e máquina", a.guarda == contexto and b.maquina == maquina)
	conferir("motor entra no primeiro estado", maquina.atual == a and eventos == ["A.entrar"])
	eventos.clear()
	maquina.trocar("B")
	conferir("motor sai antes de entrar", eventos == ["A.sair", "B.entrar"])
	eventos.clear()
	maquina.trocar("B")
	conferir("motor ignora troca para o mesmo estado", eventos.is_empty())
	maquina.atualizar(0.1)
	conferir("motor atualiza o estado corrente", eventos == ["B.atualizar"])
	eventos.clear()
	maquina.parar()
	conferir("motor encerra o estado", eventos == ["B.sair"] and maquina.atual == null)
	eventos.clear()
	maquina.atualizar(0.1)
	conferir("motor parado não atualiza estado", eventos.is_empty())
	maquina.iniciar(contexto, "A")
	conferir("motor pode reiniciar", maquina.atual == a and eventos == ["A.entrar"])
	maquina.free()
	contexto.free()

func ciclo() -> void:
	var cena := await arena()
	var guarda = cena.get_node("Guarda")
	var jogador = cena.get_node("Jogador")
	jogador.position = Vector2(-4000, -4000)
	var distancia := 0.0
	for i in range(840):
		var antes: Vector2 = guarda.position
		await quadros(1.0 / 60.0)
		distancia += antes.distance_to(guarda.position)
	conferir("patrulha percorre a rota", distancia > 1400.0 and guarda.indice_rota >= 2)
	preparar(cena, 2)
	await quadros(0.15)
	conferir("alvo visível inicia perseguição", Aparencia.nome_do_estado(guarda.controle).ends_with("Perseguir"))
	preparar(cena, 3)
	await quadros(0.15)
	conferir("alvo próximo inicia ataque", Aparencia.nome_do_estado(guarda.controle).ends_with("Atacar"))
	await quadros(1.0)
	conferir("ataque aplica dano em cadência", jogador.vida == 84)
	preparar(cena, 4)
	await quadros(2.0)
	conferir("parede bloqueia o sensor", not guarda.viu_jogador())
	conferir("parede bloqueia o dano", jogador.vida == 100)
	conferir("ataque tolera dois segundos sem visão", Aparencia.nome_do_estado(guarda.controle).ends_with("Atacar"))
	await quadros(1.1)
	conferir("ataque perdido inicia procura", Aparencia.nome_do_estado(guarda.controle) == "Procurar")
	await quadros(4.0)
	conferir("procura termina em patrulha", Aparencia.nome_do_estado(guarda.controle) == "Patrulhar")
	cena.free()

func perda_em_perseguir() -> void:
	var cena := await arena()
	var guarda = cena.get_node("Guarda")
	preparar(cena, 2)
	await quadros(0.1)
	conferir("segundo caso começa em perseguição", Aparencia.nome_do_estado(guarda.controle).ends_with("Perseguir"))
	preparar(cena, 4)
	await quadros(2.0)
	conferir("perseguição tolera dois segundos sem visão", Aparencia.nome_do_estado(guarda.controle).ends_with("Perseguir"))
	await quadros(1.1)
	conferir("perseguição perdida inicia procura", Aparencia.nome_do_estado(guarda.controle) == "Procurar")
	cena.free()

func heranca() -> void:
	var cena := await arena()
	var guarda = cena.get_node("Guarda")
	preparar(cena, 2)
	await quadros(0.1)
	var combate = guarda.controle.get_node("Combate")
	var submaquina: Maquina = combate.get_node("Submaquina")
	var esperar := Estado.new()
	esperar.name = "Esperar"
	esperar.guarda = guarda
	esperar.maquina = submaquina
	submaquina.add_child(esperar)
	submaquina.trocar("Esperar")
	conferir("hierarquia ativa um filho novo", Aparencia.nome_do_estado(guarda.controle) == "Combate/Esperar")
	preparar(cena, 4)
	await quadros(3.1)
	conferir("filho novo recebe a regra comum", Aparencia.nome_do_estado(guarda.controle) == "Procurar")
	conferir("saída do combate encerra a submáquina", submaquina.atual == null)
	cena.free()

func _executar() -> void:
	var cena := await arena()
	var controle = cena.get_node("Guarda/Controle")
	var usa_maquina: bool = controle is Maquina
	var usa_hierarquia: bool = controle.has_node("Combate")
	var etapa := "C" if usa_hierarquia else ("B" if usa_maquina else "A")
	cena.free()
	if usa_maquina:
		motor()
	await ciclo()
	await perda_em_perseguir()
	if usa_hierarquia:
		await heranca()
	painel.visible = true
	painel.text = "Etapa %s: %d/%d verificações passaram." % [etapa, total - falhas, total]
	print("RESULTADO: " + painel.text)
	if etapa == "A":
		painel.text += "\nB e C ainda não estão em uso nesta cena."
	if falhas > 0:
		painel.text += "\nVeja as linhas FALHA no painel Saída da Godot."
	if DisplayServer.get_name() == "headless":
		get_tree().quit(0 if falhas == 0 else 1)

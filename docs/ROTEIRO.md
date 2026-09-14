# Roteiro da aula

Uma cena principal: `cenas/jogo.tscn`. Use F5 durante a implementação.

## 01. Sua cópia de trabalho

**Local:** Terminal, dentro da pasta modulo2-fsm-godot

1. Crie a branch da sua atividade.

```
git switch starter
git switch -c minha-aula
```

**Confira:** minha-aula parte da starter, com a etapa A pronta.

## 02. Importação do projeto

**Local:** Godot, gerenciador de projetos

1. Clique em Import e selecione project.godot.
2. Abra o projeto e aguarde a importação.

**Confira:** A pasta aluno/ aparece no painel FileSystem.

## 03. Cena em execução

**Local:** Editor da Godot

1. Pressione F5.
2. No jogo, experimente as teclas 2, 3 e 4.

**Confira:** 2 aproxima o alvo. 3 permite o ataque. 4 coloca uma parede.

## 04. Arquivos do aluno

**Local:** Painel FileSystem

1. Abra a pasta aluno/.
2. Localize as pastas apoio/ e verificacao/.

**Confira:** Você editará decisões em aluno/. O restante está pronto.

## 05. Enum e match

**Local:** aluno/controle_enum.gd

1. Leia atualizar(delta).
2. Localize os quatro ramos do match.

```gdscript
enum Estado { PATRULHAR, PERSEGUIR, ATACAR, PROCURAR }
var estado := Estado.PATRULHAR

func atualizar(delta: float) -> void:
    match estado:
        Estado.PATRULHAR:
            guarda.patrulhar()
            if guarda.viu_jogador():
                estado = Estado.PERSEGUIR
```

**Confira:** Cada ramo decide o que fazer no estado atual.

## 06. A decisão repetida

**Local:** aluno/controle_enum.gd, ramos PERSEGUIR e ATACAR

1. Localize guarda.sem_visao() nos dois ramos.

```gdscript
if guarda.sem_visao():
    guarda.iniciar_procura()
    estado = Estado.PROCURAR
```

**Confira:** Os dois estados decidem quando começar a procura.

## 07. Controle por estados

**Local:** cenas/jogo.tscn, nó Guarda/Controle

1. No Inspector, troque Script por aluno/maquina.gd.
2. Salve a cena.

**Confira:** O mesmo nó passará a usar os estados filhos.

## 08. O contrato Estado

**Local:** aluno/estado.gd

1. Leia os dois campos e os três métodos.

```gdscript
var guarda: Guarda
var maquina: Node

func entrar() -> void:
    pass
func atualizar(_delta: float) -> void:
    pass
func sair() -> void:
    pass
```

**Confira:** guarda oferece ações. maquina realiza as trocas.

## 09. Registro dos estados

**Local:** aluno/maquina.gd, função iniciar

1. Substitua a função iniciar pelo trecho abaixo.

```gdscript
func iniciar(contexto: Guarda, primeiro: String = "Patrulhar") -> void:
    for estado in get_children():
        estado.guarda = contexto
        estado.maquina = self
    trocar(primeiro)
```

**Confira:** Cada filho recebe o guarda e a máquina.

## 10. Troca de estado

**Local:** aluno/maquina.gd, função trocar

1. Substitua a função trocar pelo trecho abaixo.

```gdscript
func trocar(nome: String) -> void:
    var proximo: Estado = get_node(nome)
    if proximo == atual:
        return
    if atual != null:
        atual.sair()
    atual = proximo
    atual.entrar()
```

**Confira:** A saída acontece antes da entrada no próximo estado.

## 11. Atualização por quadro

**Local:** aluno/maquina.gd, função atualizar

1. Substitua a função atualizar pelo trecho abaixo.

```gdscript
func atualizar(delta: float) -> void:
    if atual != null:
        atual.atualizar(delta)
```

**Confira:** O motor chama apenas o estado atual.

## 12. Estado Patrulhar

**Local:** aluno/patrulhar.gd, função atualizar

1. Substitua a função atualizar pelo trecho abaixo.

```gdscript
func atualizar(_delta: float) -> void:
    if guarda.viu_jogador():
        maquina.trocar("Perseguir")
        return
    guarda.patrulhar()
```

**Confira:** O guarda segue a rota até ver o jogador.

## 13. Patrulha em execução

**Local:** Editor da Godot e janela do jogo

1. Execute com F5. No jogo, pressione 1.

**Confira:** O guarda percorre a rota e mostra Patrulhar.

## 14. Estado Perseguir

**Local:** aluno/perseguir.gd, função atualizar

1. Substitua a função atualizar pelo trecho abaixo.

```gdscript
func atualizar(_delta: float) -> void:
    if guarda.sem_visao():
        maquina.trocar("Procurar")
        return
    if guarda.perto_do_jogador():
        maquina.trocar("Atacar")
        return
    guarda.perseguir()
```

**Confira:** Sem visão ele procura. Perto do jogador ele ataca.

## 15. Entrada no ataque

**Local:** aluno/atacar.gd, função entrar

1. Substitua a função entrar pelo trecho abaixo.

```gdscript
func entrar() -> void:
    guarda.preparar_ataque()
```

**Confira:** A recarga começa pronta quando o ataque começa.

## 16. Ataque por quadro

**Local:** aluno/atacar.gd, função atualizar

1. Substitua a função atualizar pelo trecho abaixo.

```gdscript
func atualizar(delta: float) -> void:
    if guarda.sem_visao():
        maquina.trocar("Procurar")
        return
    if not guarda.perto_do_jogador():
        maquina.trocar("Perseguir")
        return
    guarda.atacar(delta)
```

**Confira:** O guarda para e golpeia enquanto o jogador está perto.

## 17. Entrada na procura

**Local:** aluno/procurar.gd, função entrar

1. Substitua a função entrar pelo trecho abaixo.

```gdscript
func entrar() -> void:
    guarda.iniciar_procura()
```

**Confira:** A procura guarda o último local onde o jogador foi visto.

## 18. Procura por quadro

**Local:** aluno/procurar.gd, função atualizar

1. Substitua a função atualizar pelo trecho abaixo.

```gdscript
func atualizar(delta: float) -> void:
    if guarda.viu_jogador():
        maquina.trocar("Perseguir")
        return
    if guarda.procura_terminou():
        maquina.trocar("Patrulhar")
        return
    guarda.procurar(delta)
```

**Confira:** Reavistar leva a Perseguir. Terminar leva a Patrulhar.

## 19. Etapa B em execução

**Local:** Editor da Godot e janela do jogo

1. Execute com F5. No jogo, pressione 2.
2. Pressione 3 quando aparecer Perseguir.

**Confira:** O rótulo muda para Atacar e a vida começa a cair.

## 20. Ataque bloqueado pela parede

**Local:** Jogo, durante Atacar

1. Pressione 4 e aguarde três segundos.

**Confira:** A vida fica em 100. O estado muda para Procurar.

## 21. Salvar a etapa B

**Local:** Terminal, dentro da pasta do projeto

1. Registre sua implementação.

```
git add -A
git commit -m "Etapa B: estados"
```

**Confira:** Seu histórico contém um ponto de retorno para B.

## 22. O nó Combate

**Local:** cenas/jogo.tscn, dentro de Guarda/Controle

1. Crie um Node chamado Combate.
2. Anexe aluno/combate.gd.

**Confira:** Combate será um estado da máquina principal.

## 23. A máquina dentro de Combate

**Local:** cenas/jogo.tscn, dentro de Guarda/Controle/Combate

1. Crie um Node chamado Submaquina.
2. Anexe aluno/maquina.gd.

**Confira:** A hierarquia reutiliza o mesmo motor.

## 24. Os filhos de Submaquina

**Local:** Árvore da cena cenas/jogo.tscn

1. Mova Perseguir e Atacar para dentro de Submaquina.
2. Salve a cena.

```
Controle
    Patrulhar
    Procurar
    Combate
        Submaquina
            Perseguir
            Atacar
```

**Confira:** A árvore deve ficar como esta.

## 25. Entrada e saída de Combate

**Local:** aluno/combate.gd, funções entrar e sair

1. Substitua as duas funções pelos trechos abaixo.

```gdscript
func entrar() -> void:
    submaquina.iniciar(guarda, "Perseguir")

func sair() -> void:
    submaquina.parar()
```

**Confira:** Entrar inicia Perseguir. Sair encerra o filho atual.

## 26. A regra comum de combate

**Local:** aluno/combate.gd, função atualizar

1. Substitua a função atualizar pelo trecho abaixo.

```gdscript
func atualizar(delta: float) -> void:
    if guarda.sem_visao():
        maquina.trocar("Procurar")
        return
    submaquina.atualizar(delta)
```

**Confira:** Combate verifica a perda de visão antes de atualizar o filho.

## 27. O destino passa a ser Combate

**Local:** aluno/patrulhar.gd e aluno/procurar.gd

1. Nos dois arquivos, troque o destino Perseguir por Combate.

```gdscript
maquina.trocar("Combate")
```

**Confira:** O combate começa por Perseguir dentro da submáquina.

## 28. A repetição sai dos filhos

**Local:** aluno/perseguir.gd e aluno/atacar.gd

1. Apague o bloco abaixo dos dois arquivos.

```gdscript
if guarda.sem_visao():
    maquina.trocar("Procurar")
    return
```

**Confira:** A decisão de sair por perda de visão existe só em Combate.

## 29. Hierarquia em execução

**Local:** Editor da Godot e janela do jogo

1. Execute com F5. Aperte 2; ao ver Perseguir, aperte 4.
2. Repita com 3, Atacar e 4. Aguarde 3 s em cada teste.

**Confira:** Perseguir e Atacar recebem a mesma saída para Procurar.

## 30. Verificação pronta

**Local:** cenas/verificar.tscn

1. Abra a cena e pressione F6.

**Confira:** Etapa C deve terminar com 23/23 verificações.

## 31. Comparação da decisão

**Local:** Crie docs/RESPOSTA.md

1. Explique onde a decisão de sair por perda de visão aparece em B e em C.

**Confira:** B tem dois locais. C tem um, no estado Combate.

## 32. Entrega da atividade

**Local:** Terminal, dentro da pasta do projeto

1. Registre a etapa C e sua resposta.

```
git add -A
git commit -m "Etapa C: hierarquia"
```

**Confira:** Entregue a pasta do repositório ou a URL indicada pelo docente.

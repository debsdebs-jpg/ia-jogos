# Roteiro da aula

Trinta e dois passos, na ordem dos slides. Cada passo diz **onde** mexer,
**o que** fazer e **como confirmar** que deu certo.

A cena principal é sempre `cenas/jogo.tscn`. Use F5 para rodar.
Você só edita arquivos de `aluno/`. Tudo em `apoio/` e `verificacao/` está pronto.

| Bloco | Passos | O que acontece |
|---|---|---|
| Preparação | 01–04 | Sua branch, o projeto aberto, o jogo rodando |
| A · A FSM que já funciona | 05–06 | Ler o `enum` + `match` e contar as repetições |
| B · Um objeto por estado | 07–21 | Motor de três funções e quatro estados |
| C · Hierarquia | 22–29 | Super-estado Combate e a transição herdada |
| Entrega | 30–32 | Verificador, comparação escrita e commits |

---

# Preparação · passos 01 a 04

## 01 · Sua cópia de trabalho
**Onde:** Terminal, dentro da pasta `modulo2-fsm-godot`

A branch `starter` é o ponto de partida de todo mundo. Trabalhe numa branch
sua para poder errar sem medo e voltar quando quiser.

**Faça:**

```
git switch starter
git switch -c minha-aula
```

**Confira:** `git status` responde "On branch minha-aula".

## 02 · Importação do projeto
**Onde:** Godot, gerenciador de projetos

**Faça:** clique em *Import*, selecione `project.godot`, abra e aguarde a
importação terminar.

**Confira:** a pasta `aluno/` aparece no painel *FileSystem*.
Se aparecerem erros do tipo "Could not find type", a importação ainda não
acabou — feche e abra o projeto.

## 03 · Cena em execução
**Onde:** Editor da Godot

O bloco A já está implementado: o jogo funciona antes de você escrever
qualquer linha. É esse comportamento que os blocos B e C vão reproduzir.

**Faça:** pressione F5. Na janela do jogo, experimente as teclas 2, 3 e 4.

**Confira:** o círculo sobre o guarda muda de cor e o rótulo muda de nome.
Verde patrulha, âmbar persegue, vermelho ataca, roxo procura.

## 04 · Arquivos do aluno
**Onde:** Painel *FileSystem*

**Faça:** abra `aluno/` e olhe também `apoio/` e `verificacao/`.

**Confira:** `aluno/` tem oito arquivos e é a única pasta que você edita.
`apoio/` tem o movimento, o sensor, o dano e a aparência — nada ali escolhe
estado. `verificacao/` corrige o seu trabalho.

---

# Bloco A · A FSM que já funciona · passos 05 a 06

Ler antes de escrever. O bloco A resolve o problema inteiro num arquivo só,
e faz isso bem — enquanto forem quatro estados.

**Ao fim do bloco:** você sabe dizer em quantos lugares a regra "perdi a
visão, vou procurar" está escrita.

## 05 · Enum e match
**Onde:** `aluno/controle_enum.gd`

Um `enum` guarda qual é o estado atual e um `match` escolhe o ramo a executar.
Cada ramo faz duas coisas: a ação do estado e a decisão da próxima transição.

**Faça:** leia `atualizar(delta)` inteira e identifique os quatro ramos.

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

**Confira:** você consegue apontar, em cada ramo, qual linha é ação e qual
linha é transição.

## 06 · A decisão repetida
**Onde:** `aluno/controle_enum.gd`, ramos `PERSEGUIR` e `ATACAR`

Este é o número que a aula inteira persegue. Anote-o.

**Faça:** localize `guarda.sem_visao()` e conte em quantos ramos ele aparece.

```gdscript
if guarda.sem_visao():
    guarda.iniciar_procura()
    estado = Estado.PROCURAR
```

**Confira:** dois ramos. Acrescentar um quinto estado de combate somaria um
terceiro lugar para manter em sincronia. É o custo que o bloco C elimina.

---

# Bloco B · Um objeto por estado · passos 07 a 21

Cada estado vira um arquivo e um nó filho; a máquina vira um motor de três
funções. O jogo deve terminar o bloco fazendo exatamente o mesmo que fazia
no bloco A.

**Ao fim do bloco:** ciclo completo funcionando com quatro nós filhos — e a
regra de perda de visão ainda escrita em dois lugares.

## 07 · Controle por estados
**Onde:** `cenas/jogo.tscn`, nó `Guarda/Controle`

O nó é o mesmo; troca-se o script que ele executa. Os quatro estados filhos
já estão na cena, esperando.

**Faça:** no Inspector, troque *Script* por `aluno/maquina.gd` e salve a cena.

**Confira:** os filhos `Patrulhar`, `Perseguir`, `Atacar` e `Procurar`
aparecem sob `Controle`.

> A partir daqui e até o passo 11, o guarda fica parado e o rótulo mostra
> "Sem estado". É esperado: o motor ainda está vazio.

## 08 · O contrato Estado
**Onde:** `aluno/estado.gd`

Todo estado herda estes dois campos e estes três métodos. Saber em qual dos
três escrever é metade do exercício: `entrar` roda uma vez, `atualizar` roda
a cada quadro, `sair` roda uma vez.

**Faça:** leia o arquivo inteiro. Não há nada a escrever nele.

`guarda` são as ações prontas; `maquina` é quem faz as trocas.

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

**Confira:** você sabe dizer por que `guarda.preparar_ataque()` vai em
`entrar()` e não em `atualizar()`.

## 09 · Registro dos estados
**Onde:** `aluno/maquina.gd`, função `iniciar`

Cada estado precisa saber quem é o guarda e a quem pedir a troca. Quem
entrega isso é a máquina, uma vez só, no começo.

**Faça:** percorra os nós filhos, atribua `guarda` e `maquina` em cada um e
entre no estado `primeiro`.

```gdscript
func iniciar(contexto: Guarda, primeiro: String = "Patrulhar") -> void:
    for estado in get_children():
        estado.guarda = contexto
        estado.maquina = self
    trocar(primeiro)
```

**Confira:** `self` é a própria máquina — é assim que o filho consegue pedir
`maquina.trocar(...)` de volta.

## 10 · Troca de estado
**Onde:** `aluno/maquina.gd`, função `trocar`

Toda troca do laboratório passa por esta função. Se `sair()` viesse depois de
`entrar()`, o estado novo seria desmontado pelo antigo.

**Faça:** ache o filho pelo nome; se já for o atual, não faça nada; senão,
`sair()` do atual antes de `entrar()` no novo.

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

**Confira:** `nome` é o nome do nó na cena. Errar a grafia dá erro de nó não
encontrado, não comportamento estranho.

## 11 · Atualização por quadro
**Onde:** `aluno/maquina.gd`, função `atualizar`

**Faça:** atualize somente o estado atual.

```gdscript
func atualizar(delta: float) -> void:
    if atual != null:
        atual.atualizar(delta)
```

**Confira:** os outros três estados não rodam. É essa a economia da máquina
de estados — e a razão de um estado não precisar checar se está ativo.

## 12 · Estado Patrulhar
**Onde:** `aluno/patrulhar.gd`, função `atualizar`

Primeiro decidir, depois agir. Com `return` após a troca, o estado antigo não
executa mais nada no quadro em que já trocou.

**Faça:** se viu o jogador, troque para `Perseguir` e saia; senão, patrulhe.

```gdscript
func atualizar(_delta: float) -> void:
    if guarda.viu_jogador():
        maquina.trocar("Perseguir")
        return
    guarda.patrulhar()
```

**Confira:** o arquivo tem cinco linhas. Todo estado deste laboratório tem
esse tamanho — a lógica de mundo está em `apoio/`.

## 13 · Patrulha em execução
**Onde:** Editor da Godot e janela do jogo

**Faça:** rode com F5 e pressione 1 para afastar o jogador.

**Confira:** o guarda dá a volta completa na rota e o rótulo mostra
"Patrulhar". Se ficar parado, revise os passos 09 a 11.

## 14 · Estado Perseguir
**Onde:** `aluno/perseguir.gd`, função `atualizar`

Três resultados possíveis, testados em ordem. A primeira saída é a que o
bloco C vai eliminar — repare nela.

**Faça:** sem visão vai para `Procurar`; perto do jogador vai para `Atacar`;
nenhum dos dois, persegue.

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

**Confira:** a ordem importa. Se a checagem de proximidade viesse primeiro, o
guarda atacaria um jogador que já sumiu atrás da parede.

## 15 · Entrada no ataque
**Onde:** `aluno/atacar.gd`, função `entrar`

**Faça:** deixe a recarga pronta.

```gdscript
func entrar() -> void:
    guarda.preparar_ataque()
```

**Confira:** em `entrar()`, porque é uma vez só. Em `atualizar()` a recarga
zeraria a cada quadro e o guarda nunca golpearia.

## 16 · Ataque por quadro
**Onde:** `aluno/atacar.gd`, função `atualizar`

Mesma forma do passo 14, e a mesma primeira saída — escrita de novo.

**Faça:** sem visão vai para `Procurar`; jogador longe volta para `Perseguir`;
nenhum dos dois, golpeia.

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

**Confira:** compare as três primeiras linhas com as de `perseguir.gd`. São
idênticas. Esta é a duplicação do passo 06, agora em objetos.

## 17 · Entrada na procura
**Onde:** `aluno/procurar.gd`, função `entrar`

**Faça:** fixe o destino da procura.

```gdscript
func entrar() -> void:
    guarda.iniciar_procura()
```

**Confira:** o destino é o último ponto onde o jogador foi visto. Se fosse
recalculado a cada quadro, o guarda perseguiria alguém que não enxerga.

## 18 · Procura por quadro
**Onde:** `aluno/procurar.gd`, função `atualizar`

**Faça:** reavistou vai para `Perseguir`; procura esgotada volta a
`Patrulhar`; nenhum dos dois, caminha.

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

**Confira:** o ciclo fecha. Todo estado tem pelo menos um caminho de volta a
`Patrulhar`.

## 19 · Etapa B em execução
**Onde:** Editor da Godot e janela do jogo

**Faça:** rode com F5, pressione 2 e, quando aparecer "Perseguir",
pressione 3.

**Confira:** o rótulo passa a "Atacar", o círculo fica vermelho e a vida do
jogador começa a cair de 8 em 8.

## 20 · Ataque bloqueado pela parede
**Onde:** Jogo, durante "Atacar"

**Faça:** pressione 4 e conte três segundos.

**Confira:** a vida para de cair e o estado muda para "Procurar". Três
segundos é `sem_visao()`; o guarda vai até onde viu o jogador pela última vez.

## 21 · Salvar a etapa B
**Onde:** Terminal, dentro da pasta do projeto

Um ponto de retorno antes de reorganizar a cena. Se o bloco C der errado,
é para aqui que você volta.

**Faça:**

```
git add -A
git commit -m "Etapa B: estados"
```

**Confira:** `git log --oneline` mostra o seu commit no topo.

---

# Bloco C · Hierarquia · passos 22 a 29

Perseguir e Atacar compartilham uma regra. Em vez de repeti-la, os dois
passam a viver dentro de um estado maior que a executa por eles.

**Ao fim do bloco:** a regra de perda de visão escrita uma única vez, e o
mesmo comportamento de antes na tela.

## 22 · O nó Combate
**Onde:** `cenas/jogo.tscn`, dentro de `Guarda/Controle`

**Faça:** crie um `Node` chamado `Combate` e anexe `aluno/combate.gd`.

**Confira:** `Combate` é irmão de `Patrulhar` e `Procurar` — para a máquina
de cima ele é um estado como qualquer outro.

## 23 · A máquina dentro de Combate
**Onde:** `cenas/jogo.tscn`, dentro de `Guarda/Controle/Combate`

O mesmo `maquina.gd` do bloco B, hospedado por outro nó. Não há código novo.

**Faça:** crie um `Node` chamado `Submaquina` e anexe `aluno/maquina.gd`.

**Confira:** o nome precisa ser exatamente `Submaquina` — `combate.gd` o
procura com `$Submaquina`.

## 24 · Os filhos de Submaquina
**Onde:** Árvore da cena `cenas/jogo.tscn`

**Faça:** arraste `Perseguir` e `Atacar` para dentro de `Submaquina` e salve.

```
Controle
    Patrulhar
    Procurar
    Combate
        Submaquina
            Perseguir
            Atacar
```

**Confira:** a árvore está como acima.

> Não rode o jogo agora. `Patrulhar` ainda pede `trocar("Perseguir")`, e
> `Perseguir` já não é filho de `Controle`. O passo 27 conserta isso.

## 25 · Entrada e saída de Combate
**Onde:** `aluno/combate.gd`, funções `entrar` e `sair`

Combate delega: ele não persegue nem ataca, ele liga e desliga quem faz isso.

**Faça:** ao entrar, inicie a submáquina em `"Perseguir"`; ao sair, pare-a.

```gdscript
func entrar() -> void:
    submaquina.iniciar(guarda, "Perseguir")

func sair() -> void:
    submaquina.parar()
```

**Confira:** sem o `parar()`, `Perseguir` ou `Atacar` continuariam "ativos"
depois de o guarda já ter voltado à rota.

## 26 · A regra comum de combate
**Onde:** `aluno/combate.gd`, função `atualizar`

O passo decisivo da aula. A verificação vem **antes** de delegar — por isso o
super-estado pode interromper o filho, seja ele qual for.

**Faça:** sem visão, troque para `Procurar` e saia; senão, atualize a
submáquina.

```gdscript
func atualizar(delta: float) -> void:
    if guarda.sem_visao():
        maquina.trocar("Procurar")
        return
    submaquina.atualizar(delta)
```

**Confira:** `maquina` aqui é a máquina de **cima**, a de `Controle`. Dentro
de `Perseguir` e `Atacar`, `maquina` passou a ser a `Submaquina`. Cada estado
fala com a máquina que o hospeda — é isso que faz a hierarquia funcionar.

## 27 · O destino passa a ser Combate
**Onde:** `aluno/patrulhar.gd` e `aluno/procurar.gd`

Quem vê o jogador não decide mais se persegue ou ataca; entrega a decisão ao
super-estado.

**Faça:** nos dois arquivos, troque o destino `"Perseguir"` por `"Combate"`.

```gdscript
maquina.trocar("Combate")
```

**Confira:** rode com F5 e pressione 2. O rótulo mostra "Combate/Perseguir".

## 28 · A repetição sai dos filhos
**Onde:** `aluno/perseguir.gd` e `aluno/atacar.gd`

**Faça:** apague este bloco dos dois arquivos.

```gdscript
if guarda.sem_visao():
    maquina.trocar("Procurar")
    return
```

**Confira:** `perseguir.gd` e `atacar.gd` encolhem. Procure `sem_visao` em
`aluno/` — deve restar uma ocorrência, em `combate.gd`. Era duas no passo 06.

## 29 · Hierarquia em execução
**Onde:** Editor da Godot e janela do jogo

**Faça:** rode com F5. Pressione 2 e, ao ver "Combate/Perseguir", pressione 4
e aguarde três segundos. Repita com 3, "Combate/Atacar" e 4.

**Confira:** os dois sub-estados saem para "Procurar" — e nenhum dos dois tem
uma linha sequer sobre perda de visão. A saída foi herdada de `Combate`.

---

# Entrega · passos 30 a 32

## 30 · Verificação pronta
**Onde:** `cenas/verificar.tscn`

**Faça:** abra a cena e pressione **F6** (F6 roda a cena aberta; F5 rodaria
`jogo.tscn`). Aguarde cerca de trinta segundos.

**Confira:** o resultado é "Etapa C — 23/23". Se disser "Etapa A", o nó
`Controle` ainda está com `controle_enum.gd`; se disser "Etapa B", falta
algum passo entre 22 e 28.

## 31 · Comparação da decisão
**Onde:** crie `docs/RESPOSTA.md`

**Faça:** em um parágrafo, diga em quantos lugares a decisão "perdi a visão,
vou procurar" aparece na sua etapa B e na sua etapa C, e o que aconteceria
com cada uma delas ao acrescentar um quinto estado de combate.

**Confira:** os números são dois e um. O argumento é o custo de manter os
dois em sincronia.

## 32 · Entrega da atividade
**Onde:** Terminal, dentro da pasta do projeto

**Faça:**

```
git add -A
git commit -m "Etapa C: hierarquia"
```

**Confira:** `git log --oneline` mostra os dois commits, B e C. Entregue a
pasta do repositório ou a URL indicada pelo docente.

---

## Se algo der errado

| Sintoma | Causa provável | O que fazer |
|---|---|---|
| "Could not find type Guarda / Maquina" | importação não terminou | feche e reabra o projeto |
| Guarda parado, rótulo "Sem estado" | passos 09–11 incompletos | reveja `iniciar` e `atualizar` |
| "Node not found: Perseguir" | passo 24 feito, 27 ainda não | troque o destino para `"Combate"` |
| Rótulo mostra "Combate" e nada mais | `entrar()` de `combate.gd` vazio | passo 25 |
| Guarda ataca alguém que sumiu | ordem das checagens invertida | teste `sem_visao()` primeiro |
| Verificador diz "Etapa A" | nó `Controle` ainda com o script enum | passo 07 |

Para voltar a um ponto de referência sem perder o que você fez:

```
git stash push -u
git switch -c retomada-b etapa-b-padrao-state
```

Pare o jogo antes de trocar de branch. Use outro nome se `retomada-b` já existir.

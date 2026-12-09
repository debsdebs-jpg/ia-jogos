# Laboratório de FSM

Um guarda, quatro comportamentos e três formas de organizar a mesma decisão.
Verificado na Godot 4.7.2.

## O que você vai fazer

O jogo já funciona quando você o abre: o bloco A resolve tudo com um `enum` e
um `match`, num arquivo só. A aula reescreve esse mesmo comportamento duas
vezes — e a pergunta é sempre a mesma: **em quantos lugares está escrita a
regra "perdi a visão, vou procurar"?**

| Bloco | O que muda | Onde a regra fica |
|---|---|---|
| A · pronto | um `enum`, um `match` | dois ramos |
| B · você escreve | um objeto por estado | dois arquivos |
| C · você escreve | Perseguir e Atacar dentro de Combate | um arquivo |

O comportamento na tela é idêntico nos três. O que muda é o custo de
acrescentar o quinto estado.

Passo a passo em **[docs/ROTEIRO.md](docs/ROTEIRO.md)** — trinta e dois passos,
na ordem dos slides.

## Começar

Na pasta completa do projeto, incluindo `.git`:

```bash
git switch starter
git switch -c minha-aula
```

Importe `project.godot` na Godot e pressione F5. A cena principal é sempre
`cenas/jogo.tscn`. A `starter` já roda a versão com `enum`/`match`.

## Onde trabalhar

| Pasta | Uso |
|---|---|
| `aluno/` | **Só aqui você edita.** Decisões e motor da FSM. |
| `apoio/` | Pronto: movimento, sensor, dano, cenário, aparência e teclado. |
| `cenas/` | A árvore de nós do laboratório e a cena de verificação. |
| `verificacao/` | Testes prontos. Não fazem parte da sua implementação. |

Os quatro nós de estado já estão na cena. No bloco B você troca o script de
`Guarda/Controle` por `aluno/maquina.gd`; no bloco C agrupa `Perseguir` e
`Atacar` sob `Combate/Submaquina`. Não é preciso configurar outra cena
principal em momento nenhum.

## Controles

Setas movem o jogador. **R** reinicia. As teclas montam situações de teste:

| Tecla | Situação |
|---|---|
| 1 | afasta o alvo — força a patrulha |
| 2 | aproxima o alvo — força a perseguição |
| 3 | coloca o alvo em alcance de ataque |
| 4 | esconde o alvo atrás da parede — força a procura |

Os atalhos só reposicionam os corpos e repõem a vida. Quem escolhe o estado
continua sendo a sua máquina.

## Verificação

Abra `cenas/verificar.tscn` e pressione **F6** (F6 roda a cena aberta; F5
rodaria o jogo). Aguarde cerca de trinta segundos. O verificador executa
`cenas/jogo.tscn` com física e raycast reais.

| Resultado | Significa |
|---|---|
| Etapa A — 12/12 | o nó `Controle` ainda usa `controle_enum.gd` |
| Etapa B — 20/20 | quatro estados funcionando, sem hierarquia |
| Etapa C — 23/23 | meta da atividade |

Para o docente, sem janela:

```bash
godot --headless --path . --import
godot --headless --fixed-fps 60 --path . --script res://verificacao/executar.gd
```

No macOS desta revisão o executável é
`/Applications/Godot.app/Contents/MacOS/Godot`; use esse caminho se `godot`
não estiver no PATH. O passo fixo ajuda a repetir estes casos, mas não
garante determinismo em qualquer projeto ou plataforma.

## Referências do repositório

| Referência | Conteúdo |
|---|---|
| `starter` | ponto de partida: A pronta, nós de B na cena, funções a completar |
| `etapa-a-fsm-ingenua` | só o bloco A |
| `etapa-b-padrao-state` | quatro estados, com a desistência repetida |
| `etapa-c-hfsm` | Combate reúne a desistência e reutiliza `Maquina` |
| `main` | solução C e material de apoio |

As referências `etapa-*` são tags. Para voltar a uma delas sem perder o que
você fez:

```bash
git stash push -u
git switch -c retomada-b etapa-b-padrao-state
```

Pare o jogo antes da troca. Use outro nome se `retomada-b` já existir.

## Material

- [Roteiro por slide](docs/ROTEIRO.md) — os trinta e dois passos
- [O que o guarda já sabe fazer](docs/ACOES_PRONTAS.md) — as chamadas prontas
- [Entrega](docs/AVALIACAO.md) — o que é avaliado

## Escopo desta versão

A hierarquia é deliberadamente mínima: uma referência direta à máquina, sem
dicionário de registro, sinais de transição, pilha de estados, estado global
nem estado de fuga. O que se observa é só o deslocamento da decisão de perda
de visão, que sai dos filhos e passa para `Combate`.

O limiar dos três segundos fica em `apoio/guarda.gd` do começo ao fim, também
em A e em B. A contagem que interessa é a dos **lugares que decidem**, não a
do lugar que declara o número.

Não versione `.godot/`. Mantenha os arquivos `.gd.uid`. Licença MIT, conforme
`LICENSE`.

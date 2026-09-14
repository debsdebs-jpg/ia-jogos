# Laboratório de FSM

Uma cena, quatro comportamentos e três formas de organizar a decisão.
Versão verificada: Godot 4.7.2.

## Começar

Na pasta completa do projeto, incluindo `.git`:

```bash
git switch starter
git switch -c minha-aula
```

Importe `project.godot` na Godot e pressione F5. A cena principal é sempre
`cenas/jogo.tscn`. A starter já executa a versão enum/match.

## Onde trabalhar

| Pasta | Uso |
|---|---|
| `aluno/` | Decisões e motor da FSM. Siga os passos de ROTEIRO.md. |
| `apoio/` | Pronto: movimento, sensor, dano, cenário, aparência e teclado. |
| `cenas/` | A árvore de nós do laboratório e a cena de verificação. |
| `verificacao/` | Testes prontos. Não fazem parte da implementação do aluno. |

Em B, troque o script de `Guarda/Controle` por `aluno/maquina.gd`.
Os quatro estados filhos já estão na starter. Em C, agrupe Perseguir e Atacar sob
`Combate/Submaquina`. Não é necessário configurar outra cena principal.

## Controles

Setas movem o jogador. 1 afasta o alvo, 2 o aproxima, 3 o coloca em alcance de ataque,
4 o esconde atrás da parede. R reinicia. Os atalhos reposicionam os corpos e repõem a
vida do jogador. A máquina continua escolhendo o estado.

## Etapas

| Referência | Conteúdo |
|---|---|
| `starter` | A pronta, nós de B preparados e funções para completar. |
| `etapa-a-fsm-ingenua` | Etapa A completa, com os mesmos exercícios de B/C à frente. |
| `etapa-b-padrao-state` | Quatro estados, com a desistência repetida em Perseguir/Atacar. |
| `etapa-c-hfsm` | Combate reúne a desistência e reutiliza Maquina como submáquina. |
| `main` | Solução C e material de apoio. |

As referências etapa-* são tags. Para retomar B sem perder uma tentativa:

```bash
git stash push -u
git switch -c retomada-b etapa-b-padrao-state
```

Use outro nome se retomada-b já existir. Pare o jogo antes da troca.

## Verificação pronta

Abra `cenas/verificar.tscn` e pressione **F6**. Aguarde cerca de trinta segundos.
O verificador examina `cenas/jogo.tscn`: A aprova 12/12, B 20/20 e C 23/23.
Se o resultado for A, o nó Controle ainda está usando o script enum.
O jogo pode ser reiniciado com F5, sem mudar sua cena principal.

Para o docente executar sem janela:

```bash
godot --headless --path . --import
godot --headless --fixed-fps 60 --path . --script res://verificacao/executar.gd
```

No macOS desta revisão, o executável é `/Applications/Godot.app/Contents/MacOS/Godot`.
Use esse caminho se godot não estiver no PATH. A física e o raycast são reais.
O teste do motor usa Maquina, com estados de teste. O passo fixo ajuda a repetir estes
casos, mas não garante determinismo de qualquer projeto ou plataforma.

## Material

- [Roteiro por slide](docs/ROTEIRO.md)
- [Ações prontas](docs/ACOES_PRONTAS.md)
- [Entrega](docs/AVALIACAO.md)

A hierarquia usa uma referência direta à máquina, sem dicionário de registro,
sinais de transição, pilha, estado global ou fuga. A decisão de perda de visão sai
dos filhos e passa para Combate. O serviço sem_visao continua em um único arquivo
pronto, inclusive em A/B: conte os locais da decisão, não a declaração do limiar.

Não versione `.godot/`. Mantenha os arquivos `.gd.uid`. Licença MIT, conforme LICENSE.

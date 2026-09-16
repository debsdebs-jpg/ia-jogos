# O que o guarda já sabe fazer

Tudo isto está implementado em `apoio/guarda.gd`. Seus estados não calculam
nada: eles **perguntam** e **mandam**. Se você estiver escrevendo distância,
temporizador ou raycast dentro de `aluno/`, parou no arquivo errado.

## Perguntas — devolvem verdadeiro ou falso

| Chamada | Verdadeiro quando | Usada em |
|---|---|---|
| `viu_jogador()` | jogador a até 240 px e sem parede no caminho | Patrulhar, Procurar |
| `sem_visao()` | passaram mais de 3 s desde o último avistamento | Perseguir, Atacar → depois só Combate |
| `perto_do_jogador()` | distância de até 56 px | Perseguir, Atacar |
| `procura_terminou()` | chegou a 14 px do destino, ou esperou 4 s | Procurar |

`viu_jogador()` é o agora; `sem_visao()` é a memória. Os dois não são opostos:
logo depois de perder o jogador de vista, os dois são falsos, e é nessa janela
de três segundos que o guarda continua indo atrás.

## Ações — mudam o mundo

| Chamada | Efeito | Usada em |
|---|---|---|
| `patrulhar()` | anda pelos quatro pontos da rota, em ciclo | Patrulhar |
| `perseguir()` | anda na direção do jogador | Perseguir |
| `preparar_ataque()` | zera a recarga | `entrar()` de Atacar |
| `atacar(delta)` | para e aplica 8 de dano a cada 0,8 s, com visão livre | Atacar |
| `iniciar_procura()` | fixa o último local visto como destino e zera o relógio | `entrar()` de Procurar |
| `procurar(delta)` | anda até esse destino e conta o tempo | Procurar |

As duas de `entrar()` — `preparar_ataque()` e `iniciar_procura()` — são as que
precisam rodar **uma vez**. Chamadas a cada quadro, elas se anulam: a recarga
nunca chega a zero e o destino da procura nunca é alcançado.

## O resto de `apoio/`

| Arquivo | Responsabilidade |
|---|---|
| `sensor.gd` | alcance, raycast contra parede e memória do último avistamento |
| `jogador.gd` | setas do teclado e vida |
| `laboratorio.gd` | teclas 1–4 e R, que reposicionam os corpos |
| `cenario.gd` | paredes e desenho da rota |
| `aparencia.gd` | cores, círculos e o rótulo de estado |

Nenhum deles escolhe estado. As teclas 1–4 só movem os corpos; quem decide o
que fazer com a nova situação continua sendo a sua máquina.

O movimento é direto, em linha reta. Este laboratório não implementa navegação
com desvio de obstáculos — o guarda pode encostar numa parede a caminho do
destino, e isso não é um defeito da sua FSM.

# Ações e consultas prontas do guarda

Tudo está implementado em `apoio/`. Os estados apenas chamam estes métodos.

| Chamada | Resultado |
|---|---|
| `viu_jogador()` | Jogador dentro de 240 px e sem parede no caminho. |
| `sem_visao()` | Mais de três segundos desde o último avistamento. |
| `perto_do_jogador()` | Distância de até 56 px. |
| `patrulhar()` | Anda pelos quatro pontos da rota. |
| `perseguir()` | Anda na direção do jogador. |
| `preparar_ataque()` | Zera a recarga ao entrar em Atacar. |
| `atacar(delta)` | Para e aplica 8 de dano a cada 0,8 s, com visão livre. |
| `iniciar_procura()` | Guarda o último local visto e zera o tempo de procura. |
| `procura_terminou()` | Chegou a 14 px do destino ou esperou quatro segundos. |
| `procurar(delta)` | Anda até o destino e conta o tempo de procura. |

As setas e os atalhos estão em laboratorio.gd e jogador.gd. A aparência e os rótulos
ficam em aparencia.gd. O sensor faz o raycast. Nenhum deles escolhe o próximo estado.
O movimento é direto. Este laboratório não implementa navegação geral por obstáculos.

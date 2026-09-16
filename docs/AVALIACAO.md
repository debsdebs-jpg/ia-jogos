# Entrega

Quatro itens. Os três primeiros são verificáveis por você antes de entregar.

| # | O que entregar | Como conferir |
|---|---|---|
| 1 | Etapa B: quatro estados, ciclo completo | commit "Etapa B: estados" no seu histórico |
| 2 | Etapa C: Combate com submáquina | `cenas/verificar.tscn` com F6 → **23/23** |
| 3 | `docs/RESPOSTA.md` | um parágrafo, com os números 2 e 1 |
| 4 | Dois commits, um por etapa | `git log --oneline` mostra os dois |

## O que o parágrafo precisa dizer

Em quantos lugares a decisão "perdi a visão, vou procurar" aparece na sua
etapa B e na sua etapa C, e o que aconteceria com cada uma ao acrescentar um
quinto estado de combate. Resposta curta: dois lugares contra um, e o custo é
manter os dois em sincronia.

## O que não é cobrado

Você não implementa testes, percepção, movimento, dano nem aparência — isso
tudo está pronto em `apoio/` e em `verificacao/`. O laboratório avalia onde a
decisão mora, não quanto código você escreveu.

## Sobre o verificador

23/23 diz que o comportamento está certo; não diz que o código está claro.
Um estado com dez linhas de conta dentro passa no verificador e perde nota no
item 3, porque a conta pertence a `apoio/`.

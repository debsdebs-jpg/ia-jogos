## Combate: o super-estado do bloco C.
##
## Para a máquina de cima, Combate é um estado comum como qualquer outro.
## Por dentro, ele roda uma segunda Maquina (o nó Submaquina) com Perseguir
## e Atacar como filhos. O motor é o mesmo arquivo — só muda quem o hospeda.
##
## ATENÇÃO ao que `maquina` significa depois do passo 24:
##   aqui, em Combate      -> `maquina` é a máquina de cima, a de Controle
##   em Perseguir e Atacar -> `maquina` é a Submaquina, o pai novo deles
## Por isso trocar("Procurar") daqui funciona, e o mesmo trocar("Perseguir")
## lá dentro continua funcionando: cada um fala com a sua própria máquina.
extends Estado

@onready var submaquina: Maquina = $Submaquina

## PASSO 25. Ao entrar em combate, a submáquina começa perseguindo.
##
## Faça: iniciar a submáquina com o mesmo guarda e "Perseguir" como primeiro
## estado.
## Disponível: submaquina.iniciar(contexto, primeiro)
func entrar() -> void:
	pass

## PASSO 26. Aqui mora a regra que estava repetida em Perseguir e em Atacar.
##
## Faça: se o guarda perdeu a visão, trocar para Procurar na máquina de cima
## e sair da função; caso contrário, atualizar a submáquina.
## Disponível: guarda.sem_visao(), maquina.trocar(nome), submaquina.atualizar(delta)
##
## É esta ordem — decidir antes de delegar — que dá ao super-estado o poder de
## interromper o filho. É a transição herdada da aula teórica.
func atualizar(delta: float) -> void:
	pass

## PASSO 25. Ao sair de combate, encerre o estado ativo da submáquina.
##
## Faça: parar a submáquina.
## Disponível: submaquina.parar()
##
## Sem isto, Perseguir ou Atacar ficariam "ativos" ao voltar a Patrulhar.
func sair() -> void:
	pass

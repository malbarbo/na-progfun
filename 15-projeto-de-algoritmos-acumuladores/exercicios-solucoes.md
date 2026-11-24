---
# vim: set spell spelllang=pt_br sw=4:
title: |
       | Programação Funcional
       | Projeto de algoritmos: acumuladores -- Soluções
urlcolor: Blue
license:
---

## Exercício 6

O invariante de um acumulador é uma afirmação sobre o acumulador que é verdadeira em todas as chamadas da função auxiliar.

Para encontrar o maior elemento de uma lista não vazia, o invariante é: `acc`{.gleam} é o maior dos elementos já processados. O acumulador começa com o primeiro elemento da lista e é atualizado com o maior entre `acc`{.gleam} e o primeiro do resto. Veja a implementação em `solucoes/maximo.gleam`.


## Exercício 7

Sem acumulador:

```gleam
tamanho([4, 1, 2])
1 + tamanho([1, 2])
1 + {1 + tamanho([2])}
1 + {1 + {1 + tamanho([])}}
1 + {1 + {1 + 0}}
1 + {1 + 1}
1 + 2
3
```

Com acumulador:

```gleam
tamanho([4, 1, 2])
tamanho_loop([4, 1, 2], 0)
tamanho_loop([1, 2], 1)
tamanho_loop([2], 2)
tamanho_loop([], 3)
3
```

O processo da versão com acumulador é iterativo: a expressão mantém o mesmo tamanho, pois não há operações adiadas. Na versão sem acumulador a soma com `1`{.gleam} fica adiada a cada chamada, e a expressão cresce e depois diminui, o que caracteriza um processo recursivo.


## Exercício 8

Veja exemplos em `solucoes/revisao.gleam`. Em `concatena` e `max_tam` o acumulador reduz o uso de memória, pois as funções passam a gerar processos iterativos. O tempo de execução continua $\Theta(n)$. As duas funções também podem ser escritas com `list.fold`{.gleam}.


## Exercício 9

Veja `soma_nat`, `fatorial` e `lista_num` em `solucoes/naturais.gleam`. As versões de `soma_nat` e `fatorial` com acumulador são recursivas em cauda e reduzem o uso de memória.

A versão de `lista_num` com acumulador também é recursiva em cauda e, além disso, reduz o tempo de execução de $\Theta(n^2)$ para $\Theta(n)$: em vez de adicionar cada número no final da lista com `adiciona_fim`, os números são processados de `n` para `1` e cada um é colocado no início do acumulador.


## Exercício 10

Veja `fold` e `fold_until` em `solucoes/fold.gleam`.

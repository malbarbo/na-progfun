---
# vim: set spell spelllang=pt_br sw=4:
# TODO: adicionar exemplos para a chamada da função com acumuladores?
# TODO: apresentar uma forma diferente de projeto (como em fundamentos de algoritmos)? Seria necessário deixar de lado a ideia de que acumulador é algo se faz depois?
# TODO: ao invés de apresentar foldl e foldr separados, unir os dois assuntos em "percurso de listas"?
# TODO: adicionar exemplo com mais de um acumulador
# TODO: adicionar um exemplo que a resposta não é o acumulador
# TODO: mudar o nome de reduz_acc pois já usamos o termo acc na função reduz...
# TODO: nomear explicitamente o propósito do acumulador como invariante (a atualização deve manter o propósito) e fazer a ponte com invariante de laço (projeto de algoritmos)
# TODO: separar em dois capítulos: acumuladores (contexto, propósito/invariante, exemplos não iterativos: relativa_absoluta, árvores, mais de um acumulador, resultado não é o acumulador) e iteração (processos iterativos, recursão em cauda, fold left, ponte com laços). Requer exemplos adequados/interessantes não iterativos
title: Projeto de algoritmos
subtitle: Acumuladores
---

Introdução
==========

## Falta de contexto na recursão

Até agora não nos preocupamos com o contexto do uso quando criamos funções recursivas: \pause não importa se é a primeira vez que a função está sendo chamada ou se é a 100ª. \pause

Este princípio de independência do contexto facilita a escrita de funções recursivas, mas pode gerar problemas em algumas situações. \pause

Vamos ver um exemplo.


## Exemplo

Dada uma lista de distâncias relativas entre pontos em uma linha, começando da origem, defina uma função que calcule a distância absoluta de cada ponto a partir da origem.


## Exemplo

<div class="columns">
<div class="column" width="52%">
\scriptsize

```gleam
/// Converte a lista *lst* de distâncias relativas
/// para uma lista de distâncias absolutas. O
/// primeiro item da lista representa a distância
/// da origem.
fn relativa_absoluta(
  lst: List(Int)
) -> List(Int) {
  todo
}

fn relativa_absoluta_examples() {
  check.eq(
    relativa_absoluta([50, 40, 70, 30, 30]),
    [50, 90, 160, 190, 220]
  )
}
```

\pause
</div>
<div class="column" width="44%">

Como resolvemos este problema? \pause

Começando com o modelo! \pause

\ \

\scriptsize

```gleam
fn relativa_absoluta(
  lst: List(Int)
) -> List(Int) {
  case lst {
    [] -> todo
    [primeiro, ..resto] -> {
      todo
      primeiro
      relativa_absoluta(resto)
    }
  }
}
```

</div>
</div>


## Exemplo

\small

```gleam
relativa_absoluta([50, 40, 70, 30, 30])        ->   [50, 90, 160, 190, 220]
```

\pause

```gleam
                  50  [40, 110, 140, 170]
                   |  |
            primeiro  relativa_absoluta(resto)
```

\pause

\normalsize

Como combinar o primeiro com a resposta da chamada recursiva para obter a resposta da função?


\pause

Juntando `50`{.gleam} com a soma de `50`{.gleam} a cada elemento de `[40, 110, 140, 170]`{.gleam}. \pause

\small

```gleam
[primeiro, ..list.map(relativa_absoluta(resto), int.add(_, primeiro))]
```


## Exemplo

<div class="columns">
<div class="column" width="54%">

\scriptsize

```gleam
fn relativa_absoluta(
  lst: List(Int)
) -> List(Int) {
  case lst {
    [] -> []
    [primeiro, ..resto] -> [
      primeiro,
      ..list.map(
          relativa_absoluta(resto),
          int.add(_, primeiro),
      )
    ]
  }
}
```

</div>
<div class="column" width="44%">

Qual é o problema dessa função? \pause

Ela realiza muito trabalho! O tempo de execução é $\Theta(n^2)$. \pause

Podemos melhorar? \pause Sim! \pause

Como resolveríamos o problema manualmente? \pause

Somando a distância relativa do ponto com a distância absoluta do ponto anterior. \pause

Vamos tentar definir uma função mais parecida com este método manual.

</div>
</div>


## Exemplo {.t}

<div class="columns">
<div class="column" width="48%">

Como queremos que a função funcione? \pause

\scriptsize

```gleam

relativa_absoluta([50, 40, 70, 30, 30])
   -> [50, 90, 160, 190, 220]
```

\pause

```gleam

[50,
 ..relativa_absoluta([40, 70, 30, 30])]
```

\pause

```gleam

[50, 90,
 ..relativa_absoluta([70, 30, 30])]
```

\pause

```gleam

[50, 90, 160,
 ..relativa_absoluta([30, 30])]
```

\pause

```gleam

...

[50, 90, 160, 190, 220,
 ..relativa_absoluta([])]
```

\pause

</div>
<div class="column" width="48%">

É possível implementar a função para que ela funcione _exatamente_ dessa forma? \pause Não! \pause Por que não? \pause Não sabemos qual é a distância que precisa ser somada ao primeiro elemento, ou seja, não temos um contexto da chamada da função. \pause

Como resolver esse problema, isto é, como acessar a distância absoluta anterior para calcular a distância atual? \pause Adicionando um novo parâmetro para a distância absoluta anterior, ou seja, um contexto para a chamada da função.
</div>
</div>


## Exemplo {.t}

<div class="columns">
<div class="column" width="48%">

Como queremos que a função funcione?

\scriptsize

```gleam

relativa_absoluta([50, 40, 70, 30, 30])
   -> [50, 90, 160, 190, 220]
```

```gleam

[50,
 ..relativa_absoluta([40, 70, 30, 30])]
```

```gleam

[50, 90,
 ..relativa_absoluta([70, 30, 30])]
```

```gleam

[50, 90, 160,
 ..relativa_absoluta([30, 30])]
```

```gleam

...

[50, 90, 160, 190, 220,
 ..relativa_absoluta([])]
```

</div>
<div class="column" width="48%">
\scriptsize

```gleam
relativa_absoluta([50, 40, 70, 30, 30], 0)
```

\pause

```gleam

[50,
 ..relativa_absoluta([40, 70, 30, 30], 50)]
```

\pause

```gleam

[50, 90,
 ..relativa_absoluta([70, 30, 30], 90)]
```

\pause

```gleam

[50, 90, 160,
 ..relativa_absoluta([30, 30], 160)]
```

\pause

```gleam

...

[50, 90, 160, 190, 220,
 ..relativa_absoluta([], 220)]
```

</div>
</div>


## Exemplo

<div class="columns">
<div class="column" width="48%">
\scriptsize

```gleam
fn relativa_absoluta(
  lst: List(Int),
  dist: Int,
) -> List(Int) {
  // dist é a distância absoluta até o ponto
  // anterior ao primeiro de lst.
  case lst {
    [] -> []
    [primeiro, ..resto] -> [
      primeiro + dist,
      ..relativa_absoluta(resto,
                          primeiro + dist)
    ]
  }
}
```

\pause

\small

Qual o problema com essa função? \pause

Ela precisa de um parâmetro extra, que não faz parte do problema. \pause

</div>
<div class="column" width="48%">

\small

Vamos separar em duas funções, uma para o usuário da função e outra com a implementação usando um acumulador. \pause

\vspace{-0.3cm}

\scriptsize

```gleam

fn relativa_absoluta(lst: List(Int)) -> List(Int) {
  relativa_absoluta_acc(lst, 0)
}
fn relativa_absoluta_acc(
  lst: List(Int),
  dist: Int,
) -> List(Int) {
  case lst {
    [] -> []
    [primeiro, ..resto] -> [
      primeiro + dist,
      ..relativa_absoluta_acc(resto,
                              primeiro + dist)
    ]
  }
}
```


</div>
</div>


## Falta de contexto na recursão

O parâmetro `dist`{.gleam} de `relativa_absoluta_acc`{.gleam} é um **acumulador**: um parâmetro extra que guarda informação sobre a parte da entrada já processada pelas chamadas anteriores. \pause

No exemplo `relativa_absoluta`{.gleam} vimos que a falta de contexto durante a recursão tornou a função mais complicada e mais lenta do que o necessário. \pause

Agora veremos um exemplo em que a falta de contexto faz uma função usar mais memória do que o necessário.


Processos iterativos e recursivos
=================================


## Processos iterativos e recursivos

Considere as seguintes implementações para a função que soma dois números naturais.

<div class="columns">
<div class="column" width="48%">
\small

```gleam
fn soma(a: Int, b: Int) -> Int {
  case b {
    0 -> a
    _ -> 1 + soma(a, b - 1)
  }
}
```

</div>
<div class="column" width="48%">

\small

```gleam
fn soma_alt(a: Int, b: Int) -> Int {
  case b {
    0 -> a
    _ -> soma_alt(a + 1, b - 1)
  }
}
```

</div>
</div>

\normalsize

\ \

Qual é o processo gerado quando cada função é chamada com os argumentos `4`{.gleam} e `3`{.gleam}?


## Processos iterativos e recursivos

<div class="columns">
<div class="column" width="40%">
\small

```gleam
fn soma(a: Int, b: Int) -> Int {
  case b {
    0 -> a
    _ -> 1 + soma(a, b - 1)
  }
}
```

\pause

</div>
<div class="column" width="10%">
</div>
<div class="column" width="50%">
\small

```
```

`soma(4, 3)`{.gleam} \pause \newline
`1 + soma(4, 2)`{.gleam} \pause \newline
`1 + {1 + soma(4, 1)}`{.gleam} \pause \newline
`1 + {1 + {1 + soma(4, 0)}}`{.gleam} \pause \newline
`1 + {1 + {1 + 4}}`{.gleam} \pause \newline
`1 + {1 + 5}`{.gleam} \pause \newline
`1 + 6`{.gleam} \pause \newline
`7`{.gleam} \pause
</div>
</div>

\ \

Este é um **processo recursivo**. Ele é caracterizado por uma sequência de operações adiadas e tem um padrão de "cresce e diminui". O "espaço" necessário para guardar as operações adiadas cresce com o valor de `b`{.gleam}.


## Processos iterativos e recursivos

<div class="columns">
<div class="column" width="48%">
\small

```gleam
fn soma_alt(a: Int, b: Int) -> Int {
  case b {
    0 -> a
    _ -> soma_alt(a + 1, b - 1)
  }
}
```

\pause

</div>
<div class="column" width="48%">
\small

```
```

`soma_alt(4, 3)`{.gleam} \pause \newline
`soma_alt(5, 2)`{.gleam} \pause \newline
`soma_alt(6, 1)`{.gleam} \pause \newline
`soma_alt(7, 0)`{.gleam} \pause \newline
`7`{.gleam} \pause

</div>
</div>

\ \

Este é um **processo iterativo**. Nele o "espaço" necessário para fazer a substituição não depende do valor de `b`{.gleam}.


## Processos iterativos e recursivos

Na avaliação da expressão `soma_alt(4, 3)`{.gleam} no exemplo anterior, o valor de `a`{.gleam} foi usado como um acumulador, armazenando a soma parcial. \pause

O uso de um acumulador neste problema reduziu o uso de memória.



Recursão em cauda
=================


## Recursão em cauda

Uma **chamada em cauda** é a chamada de uma função que acontece como última operação dentro de uma função. \pause

Uma **função recursiva em cauda** é aquela em que todas as chamadas recursivas são em cauda. \pause

Em `soma_alt`{.gleam} a chamada recursiva é em cauda: o resultado dela é o resultado da função. Em `soma`{.gleam} não é, pois depois da chamada recursiva ainda é preciso somar `1`{.gleam}. \pause

Usar um acumulador não torna a função recursiva em cauda: em `relativa_absoluta_acc`{.gleam} o resultado da chamada recursiva ainda é usado para construir a lista de resposta.


## Recursão em cauda

A forma de criar processos iterativos em linguagens funcionais é utilizando recursão em cauda. \pause

Os compiladores/interpretadores de linguagens funcionais otimizam as recursões em cauda de maneira que não é necessário manter a pilha das chamadas recursivas, o que torna a recursão tão eficiente quanto um laço em uma linguagem imperativa. Esta técnica é chamada de **eliminação da chamada em cauda**. \pause

\small

No sgleam a eliminação é feita apenas quando a função chama a si mesma em cauda.

Na prática, `soma(4, 1_000_000)`{.gleam} termina com um erro de estouro de pilha, e `soma_alt(4, 1_000_000)`{.gleam} devolve `1_000_004`{.gleam}.



Projetando funções com acumuladores
===================================

## Projetando funções com acumuladores

Usar acumuladores é algo que fazemos **depois** que definimos a função e não antes. \pause

As etapas para projetar funções com acumuladores são: \pause

- Identificar que a função se beneficia ou precisa de um acumulador \pause

    - Torna a função mais simples \pause
    - Diminui o tempo de execução \pause
    - Diminui o consumo de memória \pause

- Entender o que o acumulador significa, isto é, definir o **invariante** do acumulador, e a partir dele determinar \pause

    - A inicialização: um valor que satisfaz o invariante antes de processar qualquer elemento \pause
    - A atualização: um valor que continua satisfazendo o invariante na chamada recursiva \pause

- Determinar o resultado da função a partir do acumulador


## Projetando funções com acumuladores

Vamos reescrever diversas funções utilizando acumuladores.


## Exemplo - tamanho

<div class="columns">
<div class="column" width="48%">

\scriptsize

```gleam
/// Conta a quantidade de elementos de *lst*.
fn tamanho(lst: List(a)) -> Int {
  case lst {
    [] -> 0
    [_, ..r] -> 1 + tamanho(r)
  }
}

fn tamanho_examples() {
  check.eq(tamanho([]), 0)
  check.eq(tamanho([4]), 1)
  check.eq(tamanho([7, 1]), 2)
}
```

\pause

</div>
<div class="column" width="48%">

\small

Existe algum benefício em utilizar acumulador? \pause

A função gera um processo recursivo: a soma com `1`{.gleam} fica adiada, e a memória usada cresce com o tamanho da lista. Como a resposta é um único número, podemos usar um acumulador para gerar um processo iterativo. \pause

Qual é o significado do acumulador? \pause A quantidade de elementos já processados. \pause

Qual é o valor inicial do acumulador? \pause `0`{.gleam}. \pause

Como atualizar o acumulador? \pause Somando 1. \pause

Qual é a resposta da função? \pause O valor do acumulador.

</div>
</div>


## Exemplo - tamanho

\scriptsize

```gleam
/// Conta a quantidade de elementos de *lst*.
fn tamanho(lst: List(a)) -> Int {
  tamanho_loop(lst, 0)
}

fn tamanho_loop(lst: List(a), acc: Int) -> Int {
  // acc é a quantidade de elementos já processados
  case lst {
    [] -> acc
    [_, ..r] -> tamanho_loop(r, acc + 1)
  }
}
```


## Invariante do acumulador

O invariante do acumulador é uma afirmação sobre o acumulador que é verdadeira em todas as chamadas da função auxiliar. \pause

Em `tamanho_loop(lst, acc)`{.gleam} o invariante é: `acc`{.gleam} é a quantidade de elementos já processados. \pause

- Na primeira chamada nenhum elemento foi processado, por isso `acc`{.gleam} começa com `0`{.gleam}. \pause
- Ao processar o primeiro de `lst`{.gleam}, a quantidade de elementos processados aumenta em 1, por isso a chamada recursiva recebe `acc + 1`{.gleam}. \pause
- Quando `lst`{.gleam} é vazia, todos os elementos foram processados, por isso `acc`{.gleam} é a resposta.


## Exemplo - soma

<div class="columns">
<div class="column" width="48%">

\scriptsize

```gleam
/// Soma os elementos de *lst*.
fn soma(lst: List(Int)) -> Int {
  case lst {
    [] -> 0
    [p, ..r] -> p + soma(r)
  }
}

fn soma_examples() {
  check.eq(soma([]), 0)
  check.eq(soma([4]), 4)
  check.eq(soma([7, 1]), 8)
}
```

\pause

</div>
<div class="column" width="48%">

\small

Existe algum benefício em utilizar acumulador? \pause

A função gera um processo recursivo: a soma com o primeiro fica adiada, e a memória usada cresce com o tamanho da lista. Como a resposta é um único número, podemos usar um acumulador para gerar um processo iterativo. \pause

Qual é o invariante do acumulador? \pause A soma dos elementos já processados. \pause

Qual é o valor inicial do acumulador? \pause `0`{.gleam}. \pause

Como atualizar o acumulador? \pause Somando o primeiro da lista de entrada. \pause

Qual é a resposta da função? \pause O valor do acumulador.

</div>
</div>


## Exemplo - soma

\scriptsize

```gleam
/// Soma os elementos de *lst*.
fn soma(lst: List(Int)) -> Int {
  soma_loop(lst, 0)
}

fn soma_loop(lst: List(Int), acc: Int) -> Int {
  // acc é a soma dos elementos já processados
  case lst {
    [] -> acc
    [p, ..r] -> soma_loop(r, acc + p)
  }
}
```


## Exemplo - inverte

<div class="columns">
<div class="column" width="48%">

\scriptsize

```gleam
/// Inverte os elementos de *lst*.
fn inverte(lst: List(a)) -> List(a) {
  case lst {
    [] -> []
    [p, ..r] -> list.append(inverte(r), [p])
  }
}

fn inverte_examples() {
  check.eq(inverte([]), [])
  check.eq(inverte([7, 1]), [1, 7])
}
```

\pause

</div>
<div class="column" width="48%">

\small

Existe algum benefício em utilizar acumulador? \pause

Neste caso a função é mais complicada do que o necessário, porque o resultado da chamada recursiva é processado por outra função recursiva (`list.append`{.gleam}). \pause Além disso, o tempo de execução desta função é $\Theta(n^2)$, o que intuitivamente é muito para inverter uma lista. \pause

Qual é o invariante do acumulador? \pause Os elementos já processados, em ordem reversa. \pause

Qual é o valor inicial do acumulador? \pause `[]`{.gleam}. \pause

Como atualizar o acumulador? \pause Colocando o primeiro da entrada como primeiro do acumulador. \pause

Qual é a resposta da função? \pause O valor do acumulador.

</div>
</div>


## Exemplo - inverte

\scriptsize

```gleam
/// Inverte os elementos de *lst*.
fn inverte(lst: List(a)) -> List(a) {
  inverte_loop(lst, [])
}

fn inverte_loop(lst: List(a), acc: List(a)) -> List(a) {
  // acc é a lista dos elementos já processados, em ordem reversa
  case lst {
    [] -> acc
    [p, ..r] -> inverte_loop(r, [p, ..acc])
  }
}
```


Função `fold` (left)
============

## Função `fold` (left)

Vamos observar as semelhanças das funções `tamanho`{.gleam}, `soma`{.gleam} e `inverte`{.gleam}.


## Função `fold` (left)

\small

```gleam
fn tamanho(lst: List(a)) -> Int {
  tamanho_loop(lst, 0)
}

fn tamanho_loop(lst: List(a), acc: Int) -> Int {
  case lst {
    [] -> acc
    [_, ..r] -> tamanho_loop(r, acc + 1)
  }
}
```


## Função `fold` (left)

\small

```gleam
fn soma(lst: List(Int)) -> Int {
  soma_loop(lst, 0)
}

fn soma_loop(lst: List(Int), acc: Int) -> Int {
  case lst {
    [] -> acc
    [p, ..r] -> soma_loop(r, acc + p)
  }
}
```


## Função `fold` (left)

\small

```gleam
fn inverte(lst: List(a)) -> List(a) {
  inverte_loop(lst, [])
}

fn inverte_loop(lst: List(a), acc: List(a)) -> List(a) {
  case lst {
    [] -> acc
    [p, ..r] -> inverte_loop(r, [p, ..acc])
  }
}
```

## Função `fold` (left)

Vamos criar uma função chamada `reduz_acc`{.gleam} (pré-definida em Gleam com o nome `list.fold`{.gleam}, também conhecida como *fold left*, pois combina os elementos a partir da esquerda) que abstrai este comportamento.


## Função `reduz_acc` / `fold`

\scriptsize

```gleam
fn reduz_acc(lst: List(a), acc: b, f: fn(b, a) -> b) -> b {
  case lst {
    [] -> acc
    [p, ..r] -> reduz_acc(r, f(acc, p), f)
  }
}
```

\pause

```gleam
fn tamanho(lst: List(a)) -> Int {
  reduz_acc(lst, 0, fn(acc, _) { acc + 1 })
}
```

\pause

```gleam
fn soma(lst: List(Int)) -> Int {
  reduz_acc(lst, 0, fn(acc, e) { acc + e })
}
```

\pause

```gleam
fn inverte(lst: List(a)) -> List(a) {
  reduz_acc(lst, [], fn(acc, e) { [e, ..acc] })
}
```


`fold_right` vs `fold`
==============

## `reduz` e `reduz_acc`

`reduz`{.gleam} (`list.fold_right`{.gleam}) combina os elementos depois da chamada recursiva, do último para o primeiro, em um processo recursivo:

`reduz([4, 1, 2], 0, int.add)`{.gleam} calcula `{{0 + 2} + 1} + 4`{.gleam}

\pause

`reduz_acc`{.gleam} (`list.fold`{.gleam}) combina os elementos antes da chamada recursiva, do primeiro para o último, em um processo iterativo:

`reduz_acc([4, 1, 2], 0, int.add)`{.gleam} calcula `{{0 + 4} + 1} + 2`{.gleam}


## `fold_right` vs `fold`

`fold`{.gleam} combina os elementos com o acumulador do primeiro para o último e `fold_right`{.gleam} do último para o primeiro. As duas produzem o mesmo resultado quando essa ordem não altera o resultado, como na soma, no produto e no máximo. \pause

```gleam-repl
> list.fold(["a", "b", "c"], "", string.append)
"abc"
> list.fold_right(["a", "b", "c"], "", string.append)
"cba"
```

\pause

Quando possível, utilize a função `fold`{.gleam}, pois ela gera um processo iterativo e utiliza menos memória. \pause

Não tenha receio de utilizar a função `fold_right`{.gleam}. Muitas funções ficam mais complicadas, ou não podem ser escritas com uma única chamada a `fold`{.gleam}, como `map`{.gleam} e `filter`{.gleam}.


## `list.scan`

A função `list.scan`{.gleam} é semelhante a `list.fold`{.gleam}, mas devolve a lista com todos os valores intermediários do acumulador: `list.scan([50, 40, 70, 30, 30], 0, int.add)`{.gleam} produz `[50, 90, 160, 190, 220]`{.gleam}, o mesmo que `relativa_absoluta`{.gleam}.


Revisão
=======

## Revisão

Por que a primeira versão de `relativa_absoluta`{.gleam} é mais lenta que a segunda? \pause Porque, sem o contexto da distância absoluta do ponto anterior, cada chamada precisa percorrer com `list.map`{.gleam} toda a resposta da chamada recursiva. \pause

Como reconhecer um processo recursivo no passo a passo da avaliação? \pause A expressão cresce com operações adiadas e depois diminui; no processo iterativo ela mantém o mesmo tamanho. \pause

Por que a chamada recursiva em `1 + tamanho(r)`{.gleam} não é em cauda? \pause Porque, depois que `tamanho(r)`{.gleam} devolve o resultado, ainda é preciso somar `1`{.gleam}.


## Revisão

Como o invariante do acumulador ajuda a projetar a função? \pause A inicialização e a atualização são escolhidas para que o invariante continue verdadeiro, e a resposta é obtida a partir do acumulador quando a entrada acaba. \pause

Quando `fold`{.gleam} e `fold_right`{.gleam} produzem resultados diferentes? \pause Quando a ordem em que os elementos são combinados com o acumulador altera o resultado, como na concatenação de strings.


Referências
===========

## Referências

Básicas

- Capítulos [31](https://htdp.org/2022-8-7/Book/part_six.html#%28part._ch~3aaccumulator-samples%29) e [32](https://htdp.org/2022-8-7/Book/part_six.html#%28part._sec~3adesign-accu%29) do livro [HTDP](http://htdp.org).

- Seção [1.2](https://mitpress.mit.edu/sicp/full-text/book/book-Z-H-11.html#%_sec_1.2) do livro [SICP](https://mitpress.mit.edu/sicp/).

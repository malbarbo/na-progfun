---
# vim: set spell spelllang=pt_br sw=4:
title: Projeto de algoritmos
subtitle: Recursão generativa
# TODO: mais exemplos
---

Introdução
==========

## Introdução

Vimos anteriormente como explorar a forma como um dado com autorreferência é definido para implementar funções que processam esse tipo de dado: \pause

- Uma autorreferência na definição do tipo do dado sugere uma chamada recursiva na implementação da função \pause

Como nesses casos a chamada recursiva é feita em uma parte da estrutura do dado, a recursão é chamada de **recursão estrutural**.


## Introdução

Também vimos anteriormente que a recursão estrutural tem limitações e nem todos os problemas podem ser resolvidos com ela. \pause

Discutimos rapidamente que para esses problemas precisamos utilizar outra abordagem: \pause

- Decompor o problema inicial em subproblemas
- Resolver os subproblemas
- Combinar as soluções dos subproblemas em uma solução para o problema inicial \pause

Se alguns dos subproblemas gerados são do mesmo tipo do problema inicial, podemos usar chamadas recursivas para resolver esses subproblemas. Como esses subproblemas não são partes da estrutura da entrada, mas dados gerados a partir dela, a recursão é chamada de **recursão generativa**.


## Introdução

A recursão generativa é mais poderosa que a recursão estrutural, \pause porém, \pause projetar funções que usam recursão generativa não é um processo tão direto quanto projetar funções que usam recursão estrutural. \pause A etapa principal é "gerar" os subproblemas, e isto pode requerer um momento "eureka". \pause

De qualquer forma, o processo de projeto de funções, com alguns ajustes, também serve para projetar funções com recursão generativa. \pause

Vamos ver alguns exemplos.



Projeto de funções recursivas generativas
=========================================


## Exemplo: agrupamento

Dada uma lista e um número $m$, projete uma função que agrupe os elementos da lista em grupos (listas) de $m$ elementos. Se $m$ não for positivo, a função deve indicar um erro.


## Exemplo: agrupamento {.t}

<div class="columns">
<div class="column" width="56%">
\scriptsize

```gleam
/// Agrupa os elementos de *lst* em sublistas de *m*
/// elementos (a última pode ter menos). Devolve
/// Error(Nil) se *m* não é positivo.
fn agrupa(lst: List(a), m: Int)
  -> Result(List(List(a)), Nil) {
  todo
}
```

</div>
<div class="column" width="42%">
\scriptsize

```gleam
fn agrupa_examples() {
  check.eq(agrupa([4], 0), Error(Nil))
  check.eq(agrupa([], 2), Ok([]))
  check.eq(
    agrupa([4, 1, 5, 7, 8], 3),
    Ok([[4, 1, 5], [7, 8]]),
  )
}
```


</div>
</div>


## Exemplo: agrupamento {.t}

<div class="columns">
<div class="column" width="56%">
\scriptsize

```gleam
/// Agrupa os elementos de *lst* em sublistas de *m*
/// elementos (a última pode ter menos). Devolve
/// Error(Nil) se *m* não é positivo.
fn agrupa(lst: List(a), m: Int)
  -> Result(List(List(a)), Nil) {
  case lst {
    // Qual é a resposta se m não é positivo?
    _ if m <= 0 -> todo
    // Qual é o agrupamento da lista vazia?
    [] -> todo
    // Qual(is) subproblema(s) gerar a partir de lst?
    // Tendo a(s) solução(ões) do(s) subproblema(s),
    // como obter a solução de lst?
    _ -> todo
  }
}
```

</div>
<div class="column" width="42%">
\scriptsize

```gleam
fn agrupa_examples() {
  check.eq(agrupa([4], 0), Error(Nil))
  check.eq(agrupa([], 2), Ok([]))
  check.eq(
    agrupa([4, 1, 5, 7, 8], 3),
    Ok([[4, 1, 5], [7, 8]]),
  )
}
```

\ \

\footnotesize

Agora precisamos preencher as lacunas, respondendo à pergunta de cada caso.

</div>
</div>


## Exemplo: agrupamento {.t}

<div class="columns">
<div class="column" width="56%">
\scriptsize

```gleam
/// Agrupa os elementos de *lst* em sublistas de *m*
/// elementos (a última pode ter menos). Devolve
/// Error(Nil) se *m* não é positivo.
fn agrupa(lst: List(a), m: Int)
  -> Result(List(List(a)), Nil) {
  case lst {
    // Qual é a resposta se m não é positivo?
    _ if m <= 0 -> Error(Nil)
    // Qual é o agrupamento da lista vazia?
    [] -> todo
    // Qual(is) subproblema(s) gerar a partir de lst?
    // Tendo a(s) solução(ões) do(s) subproblema(s),
    // como obter a solução de lst?
    _ -> todo
  }
}
```

</div>
<div class="column" width="42%">
\scriptsize

```gleam
fn agrupa_examples() {
  check.eq(agrupa([4], 0), Error(Nil))
  check.eq(agrupa([], 2), Ok([]))
  check.eq(
    agrupa([4, 1, 5, 7, 8], 3),
    Ok([[4, 1, 5], [7, 8]]),
  )
}
```

\ \

\footnotesize

Se $m$ não é positivo, não é possível formar grupos, então a resposta é um erro.

</div>
</div>


## Exemplo: agrupamento {.t}

<div class="columns">
<div class="column" width="56%">
\scriptsize

```gleam
/// Agrupa os elementos de *lst* em sublistas de *m*
/// elementos (a última pode ter menos). Devolve
/// Error(Nil) se *m* não é positivo.
fn agrupa(lst: List(a), m: Int)
  -> Result(List(List(a)), Nil) {
  case lst {
    // Qual é a resposta se m não é positivo?
    _ if m <= 0 -> Error(Nil)
    // Qual é o agrupamento da lista vazia?
    [] -> Ok([])
    // Qual(is) subproblema(s) gerar a partir de lst?
    // Tendo a(s) solução(ões) do(s) subproblema(s),
    // como obter a solução de lst?
    _ -> todo
  }
}
```

</div>
<div class="column" width="42%">
\scriptsize

```gleam
fn agrupa_examples() {
  check.eq(agrupa([4], 0), Error(Nil))
  check.eq(agrupa([], 2), Ok([]))
  check.eq(
    agrupa([4, 1, 5, 7, 8], 3),
    Ok([[4, 1, 5], [7, 8]]),
  )
}
```

\ \

\footnotesize

A lista vazia não tem elementos, então não tem grupos.

</div>
</div>


## Exemplo: agrupamento {.t}

<div class="columns">
<div class="column" width="56%">
\scriptsize

```gleam
/// Agrupa os elementos de *lst* em sublistas de *m*
/// elementos (a última pode ter menos). Devolve
/// Error(Nil) se *m* não é positivo.
fn agrupa(lst: List(a), m: Int)
  -> Result(List(List(a)), Nil) {
  case lst {
    // Qual é a resposta se m não é positivo?
    _ if m <= 0 -> Error(Nil)
    // Qual é o agrupamento da lista vazia?
    [] -> Ok([])
    // Qual(is) subproblema(s) gerar a partir de lst?
    // Tendo a(s) solução(ões) do(s) subproblema(s),
    // como obter a solução de lst?
    _ -> {
      let #(prefixo, sufixo) = list.split(lst, m)
      todo
      agrupa(sufixo, m)
    }
  }
}
```

</div>
<div class="column" width="42%">
\scriptsize

```gleam
fn agrupa_examples() {
  check.eq(agrupa([4], 0), Error(Nil))
  check.eq(agrupa([], 2), Ok([]))
  check.eq(
    agrupa([4, 1, 5, 7, 8], 3),
    Ok([[4, 1, 5], [7, 8]]),
  )
}
```

\ \

\footnotesize

O subproblema é agrupar os elementos depois do primeiro grupo. `list.split(lst, m)`{.gleam} devolve os $m$ primeiros elementos de `lst` e os demais, em tempo proporcional a $m$. \pause No exemplo, `list.split([4, 1, 5, 7, 8], 3)`{.gleam} produz `#([4, 1, 5], [7, 8])`{.gleam}.

</div>
</div>


## Exemplo: agrupamento {.t}

<div class="columns">
<div class="column" width="56%">
\scriptsize

```gleam
/// Agrupa os elementos de *lst* em sublistas de *m*
/// elementos (a última pode ter menos). Devolve
/// Error(Nil) se *m* não é positivo.
fn agrupa(lst: List(a), m: Int)
  -> Result(List(List(a)), Nil) {
  case lst {
    // Qual é a resposta se m não é positivo?
    _ if m <= 0 -> Error(Nil)
    // Qual é o agrupamento da lista vazia?
    [] -> Ok([])
    // Qual(is) subproblema(s) gerar a partir de lst?
    // Tendo a(s) solução(ões) do(s) subproblema(s),
    // como obter a solução de lst?
    _ -> {
      let #(prefixo, sufixo) = list.split(lst, m)
      use grupos <- result.try(agrupa(sufixo, m))
      Ok([prefixo, ..grupos])
    }
  }
}
```

</div>
<div class="column" width="42%">
\scriptsize

```gleam
fn agrupa_examples() {
  check.eq(agrupa([4], 0), Error(Nil))
  check.eq(agrupa([], 2), Ok([]))
  check.eq(
    agrupa([4, 1, 5, 7, 8], 3),
    Ok([[4, 1, 5], [7, 8]]),
  )
}
```

\ \

\footnotesize

Assumindo que a chamada recursiva produz a resposta correta, no exemplo `Ok([[7, 8]])`{.gleam}, basta adicionar `prefixo` no início dos grupos. \pause Se a chamada recursiva produzir um erro, `result.try` devolve esse erro.

</div>
</div>


## Exemplo: agrupamento

Qual é a equação de recorrência que descreve o tempo de execução da função `agrupa`, sendo $n$ a quantidade de elementos de `lst`? \pause $T(n) = T(n - m) + m$ \pause

<div class="columns">
<div class="column" width="48%">
Se $m = 1$, então $T(n) = T(n - 1) + 1 \pause = O(n)$ \pause
</div>
<div class="column" width="48%">
Se $m \ge n$, então $T(n) = T(0) + O(n) \pause = O(n)$ \pause
</div>
</div>

Em geral, são feitas cerca de $n/m$ chamadas recursivas, cada uma com tempo proporcional a $m$, portanto $T(n) = O(n)$.


## Exemplo: agrupamento

A função `agrupa` termina para todas as entradas. \pause Se $m \le 0$, a resposta é imediata. \pause Senão, como `lst` não é vazia, `prefixo` tem pelo menos um elemento, então `sufixo` tem menos elementos do que `lst`. \pause A cada chamada recursiva a lista diminui, e em algum momento a lista vazia é alcançada. \pause

Sem o caso `_ if m <= 0`{.gleam}, para $m \le 0$, `list.split` devolveria `#([], lst)`{.gleam}, `sufixo` seria igual a `lst` e a função não terminaria.


## Exemplo: quicksort

Projete uma função que ordene uma lista de números usando o algoritmo de ordenação _quicksort_. \pause

Qual é a ideia do _quicksort_? \pause

- Separar os demais elementos da entrada, se ela não for trivial, em duas listas, usando o primeiro elemento como referência (o **pivô**): uma com os menores do que o pivô e outra com os maiores ou iguais ao pivô \pause

- Ordenar as duas listas recursivamente \pause

- Juntar a ordenação dos menores com o pivô e com a ordenação dos maiores ou iguais.


## Exemplo: quicksort {.t}

<div class="columns">
<div class="column" width="56%">
\scriptsize

```gleam
/// Ordena *lst* em ordem monotonicamente crescente.
fn quicksort(lst: List(Int)) -> List(Int) {
  todo
}
```

</div>
<div class="column" width="42%">
\scriptsize

```gleam
fn quicksort_examples() {
  check.eq(quicksort([]), [])
  check.eq(
    quicksort([3, 10, 0, 5, 9]),
    [0, 3, 5, 9, 10],
  )
}
```


</div>
</div>


## Exemplo: quicksort {.t}

<div class="columns">
<div class="column" width="56%">
\scriptsize

```gleam
/// Ordena *lst* em ordem monotonicamente crescente.
fn quicksort(lst: List(Int)) -> List(Int) {
  case lst {
    // Qual é a ordenação da lista vazia?
    [] -> todo
    // Qual(is) subproblema(s) gerar a partir de lst?
    // Tendo a(s) solução(ões) do(s) subproblema(s),
    // como obter a solução de lst?
    [pivo, ..resto] -> todo
  }
}
```

</div>
<div class="column" width="42%">
\scriptsize

```gleam
fn quicksort_examples() {
  check.eq(quicksort([]), [])
  check.eq(
    quicksort([3, 10, 0, 5, 9]),
    [0, 3, 5, 9, 10],
  )
}
```

\ \

\footnotesize

Agora precisamos preencher as lacunas, respondendo à pergunta de cada caso.

</div>
</div>


## Exemplo: quicksort {.t}

<div class="columns">
<div class="column" width="56%">
\scriptsize

```gleam
/// Ordena *lst* em ordem monotonicamente crescente.
fn quicksort(lst: List(Int)) -> List(Int) {
  case lst {
    // Qual é a ordenação da lista vazia?
    [] -> []
    // Qual(is) subproblema(s) gerar a partir de lst?
    // Tendo a(s) solução(ões) do(s) subproblema(s),
    // como obter a solução de lst?
    [pivo, ..resto] -> todo
  }
}
```

</div>
<div class="column" width="42%">
\scriptsize

```gleam
fn quicksort_examples() {
  check.eq(quicksort([]), [])
  check.eq(
    quicksort([3, 10, 0, 5, 9]),
    [0, 3, 5, 9, 10],
  )
}
```

\ \

\footnotesize

A lista vazia já está ordenada.

</div>
</div>


## Exemplo: quicksort {.t}

<div class="columns">
<div class="column" width="56%">
\scriptsize

```gleam
/// Ordena *lst* em ordem monotonicamente crescente.
fn quicksort(lst: List(Int)) -> List(Int) {
  case lst {
    // Qual é a ordenação da lista vazia?
    [] -> []
    // Qual(is) subproblema(s) gerar a partir de lst?
    // Tendo a(s) solução(ões) do(s) subproblema(s),
    // como obter a solução de lst?
    [pivo, ..resto] -> {
      let menores =
        list.filter(lst, fn(x) { x < pivo })
      let maiores =
        list.filter(lst, fn(x) { x >= pivo })
      todo
      quicksort(menores)
      quicksort(maiores)
    }
  }
}
```

</div>
<div class="column" width="42%">
\scriptsize

```gleam
fn quicksort_examples() {
  check.eq(quicksort([]), [])
  check.eq(
    quicksort([3, 10, 0, 5, 9]),
    [0, 3, 5, 9, 10],
  )
}
```

\ \

\footnotesize

Os subproblemas são ordenar os elementos menores do que o pivô e ordenar os maiores ou iguais ao pivô. \pause No exemplo, o pivô é 3, `menores` é `[0]`{.gleam} e `maiores` é `[3, 10, 5, 9]`{.gleam}.

</div>
</div>


## Exemplo: quicksort {.t}

<div class="columns">
<div class="column" width="56%">
\scriptsize

```gleam
/// Ordena *lst* em ordem monotonicamente crescente.
fn quicksort(lst: List(Int)) -> List(Int) {
  case lst {
    // Qual é a ordenação da lista vazia?
    [] -> []
    // Qual(is) subproblema(s) gerar a partir de lst?
    // Tendo a(s) solução(ões) do(s) subproblema(s),
    // como obter a solução de lst?
    [pivo, ..resto] -> {
      let menores =
        list.filter(lst, fn(x) { x < pivo })
      let maiores =
        list.filter(lst, fn(x) { x >= pivo })
      list.append(
        quicksort(menores),
        quicksort(maiores),
      )
    }
  }
}
```

</div>
<div class="column" width="42%">
\scriptsize

```gleam
fn quicksort_examples() {
  check.eq(quicksort([]), [])
  check.eq(
    quicksort([3, 10, 0, 5, 9]),
    [0, 3, 5, 9, 10],
  )
}
```

\ \

\footnotesize

Assumindo que as chamadas recursivas produzem as listas ordenadas, basta juntá-las. \pause

A função funciona para qualquer entrada? \pause Não. \pause O pivô sempre fica em `maiores`, porque os filtros são aplicados em `lst` e `pivo >= pivo`{.gleam}. \pause Para `quicksort([3])`{.gleam}, `maiores` é igual a `lst` e a função não termina.

</div>
</div>


## Exemplo: quicksort {.t}

<div class="columns">
<div class="column" width="56%">
\scriptsize

```gleam
/// Ordena *lst* em ordem monotonicamente crescente.
fn quicksort(lst: List(Int)) -> List(Int) {
  case lst {
    // Qual é a ordenação da lista vazia?
    [] -> []
    // Qual(is) subproblema(s) gerar a partir de lst?
    // Tendo a(s) solução(ões) do(s) subproblema(s),
    // como obter a solução de lst?
    [pivo, ..resto] -> {
      let menores =
        list.filter(resto, fn(x) { x < pivo })
      let maiores =
        list.filter(resto, fn(x) { x >= pivo })
      list.append(
        quicksort(menores),
        [pivo, ..quicksort(maiores)],
      )
    }
  }
}
```

</div>
<div class="column" width="42%">
\scriptsize

```gleam
fn quicksort_examples() {
  check.eq(quicksort([]), [])
  check.eq(
    quicksort([3, 10, 0, 5, 9]),
    [0, 3, 5, 9, 10],
  )
}
```

\ \

\footnotesize

Aplicando os filtros em `resto` e colocando o pivô entre as duas listas ordenadas, `menores` e `maiores` são menores que `lst` e a função termina.

</div>
</div>


## Exemplo: quicksort

Qual é a equação de recorrência que descreve o tempo de execução da função `quicksort`? \pause Depende de como a lista é particionada. \pause

<div class="columns">
<div class="column" width="48%">
No pior caso, $T(n) = T(n - 1) + T(0) + O(n) \pause = O(n^2)$ \pause
</div>
<div class="column" width="48%">
No melhor caso, $T(n) = 2T(n/2) + O(n) \pause = O(n\lg n)$
</div>
</div>


## Exemplo: quicksort

O pior caso ocorre quando uma das listas geradas fica sempre vazia, por exemplo, quando a entrada já está ordenada. \pause

O melhor caso ocorre quando as duas listas ficam sempre com cerca da metade dos elementos. A recorrência $T(n) = 2T(n/2) + O(n)$ é a mesma que resolvemos por expansão no capítulo de análise de algoritmos.


## Exemplo: máximo divisor comum

Dados dois números inteiros $a$ e $b$, projete uma função que calcule o máximo divisor comum de $a$ e $b$.


## Exemplo: máximo divisor comum {.t}

\scriptsize

```gleam
/// Calcula o máximo divisor comum de *a* e *b*, isto é, o maior inteiro
/// positivo que divide *a* e *b*, testando os candidatos a partir do maior
/// valor absoluto entre *a* e *b*. Se *a* e *b* são 0, devolve 0.
fn mdc_estrutural(a: Int, b: Int) -> Int {
  let maior = int.max(int.absolute_value(a), int.absolute_value(b))
  maior_divisor_comum(a, b, maior)
}

/// Encontra o maior inteiro positivo menor ou igual a *i* que divide *a* e
/// *b*. Devolve 0 se *i* não é positivo.
fn maior_divisor_comum(a: Int, b: Int, i: Int) -> Int {
  case i {
    _ if i <= 0 -> 0
    _ if a % i == 0 && b % i == 0 -> i
    _ -> maior_divisor_comum(a, b, i - 1)
  }
}
```

\small

A recursão em `maior_divisor_comum` é estrutural no natural `i`, que é decrementado até chegar a 0.


## Exemplo: máximo divisor comum

A versão estrutural é lenta: para calcular `mdc_estrutural(101_135_853, 45_014_640)`{.gleam}, que é 177, são testados cerca de 101 milhões de candidatos, o que leva cerca de 28 segundos. \pause

Vamos projetar uma versão mais eficiente usando recursão generativa.


## Exemplo: máximo divisor comum {.t}

<div class="columns">
<div class="column" width="56%">
\scriptsize

```gleam
/// Calcula o maior inteiro positivo que divide *a* e
/// *b* (máximo divisor comum). Devolve 0 se *a* e *b*
/// são 0.
fn mdc(a: Int, b: Int) -> Int {
  todo
}
```

</div>
<div class="column" width="42%">
\scriptsize

```gleam
fn mdc_examples() {
  check.eq(mdc(-6, 0), 6)
  check.eq(mdc(18, 12), 6)
}
```


</div>
</div>


## Exemplo: máximo divisor comum {.t}

<div class="columns">
<div class="column" width="56%">
\scriptsize

```gleam
/// Calcula o maior inteiro positivo que divide *a* e
/// *b* (máximo divisor comum). Devolve 0 se *a* e *b*
/// são 0.
fn mdc(a: Int, b: Int) -> Int {
  case b {
    // Qual é o mdc de a e 0?
    0 -> todo
    // Qual(is) subproblema(s) gerar a partir de a e b?
    // Tendo a(s) solução(ões) do(s) subproblema(s),
    // como obter a solução para a e b?
    _ -> todo
  }
}
```

</div>
<div class="column" width="42%">
\scriptsize

```gleam
fn mdc_examples() {
  check.eq(mdc(-6, 0), 6)
  check.eq(mdc(18, 12), 6)
}
```

\ \

\footnotesize

Agora precisamos preencher as lacunas, respondendo à pergunta de cada caso.

</div>
</div>


## Exemplo: máximo divisor comum {.t}

<div class="columns">
<div class="column" width="56%">
\scriptsize

```gleam
/// Calcula o maior inteiro positivo que divide *a* e
/// *b* (máximo divisor comum). Devolve 0 se *a* e *b*
/// são 0.
fn mdc(a: Int, b: Int) -> Int {
  case b {
    // Qual é o mdc de a e 0?
    0 -> int.absolute_value(a)
    // Qual(is) subproblema(s) gerar a partir de a e b?
    // Tendo a(s) solução(ões) do(s) subproblema(s),
    // como obter a solução para a e b?
    _ -> todo
  }
}
```

</div>
<div class="column" width="42%">
\scriptsize

```gleam
fn mdc_examples() {
  check.eq(mdc(-6, 0), 6)
  check.eq(mdc(18, 12), 6)
}
```

\ \

\footnotesize

Todo inteiro divide 0, então o mdc de $a$ e 0 é o maior inteiro positivo que divide $a$, isto é, $|a|$. Se $a$ também é 0, a resposta é 0.

</div>
</div>


## Exemplo: máximo divisor comum {.t}

<div class="columns">
<div class="column" width="56%">
\scriptsize

```gleam
/// Calcula o maior inteiro positivo que divide *a* e
/// *b* (máximo divisor comum). Devolve 0 se *a* e *b*
/// são 0.
fn mdc(a: Int, b: Int) -> Int {
  case b {
    // Qual é o mdc de a e 0?
    0 -> int.absolute_value(a)
    // Qual(is) subproblema(s) gerar a partir de a e b?
    // Tendo a(s) solução(ões) do(s) subproblema(s),
    // como obter a solução para a e b?
    _ -> mdc(b, a % b)
  }
}
```

</div>
<div class="column" width="42%">
\scriptsize

```gleam
fn mdc_examples() {
  check.eq(mdc(-6, 0), 6)
  check.eq(mdc(18, 12), 6)
}
```

\ \

\footnotesize

Sendo $q$ o quociente da divisão inteira de $a$ por $b$, todo divisor comum de $a$ e $b$ também divide $a \bmod b = a - qb$, e todo divisor comum de $b$ e $a \bmod b$ também divide $a = qb + a \bmod b$. \pause Então $mdc(a, b) = mdc(b, a \bmod b)$, e a solução do subproblema já é a solução. \pause

No exemplo, $mdc(18, 12) = mdc(12, 6) = mdc(6, 0) = 6$. \pause

Essa é a ideia do algoritmo de Euclides.

</div>
</div>


## Exemplo: máximo divisor comum

O subproblema $mdc(b, a \bmod b)$ não é uma parte da estrutura de $a$ ou de $b$, mas é gerado a partir deles. \pause

A função termina porque o valor absoluto do segundo argumento da chamada recursiva, `a % b`{.gleam}, é menor do que o de `b`, então em algum momento ele chega a 0. \pause

Para calcular `mdc(101_135_853, 45_014_640)`{.gleam} são feitas apenas 8 chamadas recursivas.


## Processo de projeto para funções recursivas generativas

O que precisamos ajustar no processo de projeto de funções? \pause

Na etapa de implementação temos que: \pause

- Definir quais são os casos triviais e como resolvê-los diretamente \pause

- Definir como gerar os subproblemas a partir da entrada \pause

- Definir como combinar as soluções dos subproblemas para resolver o problema inicial \pause

- Argumentar que a função termina para todas as entradas, mostrando que cada subproblema gerado é menor do que o problema original


Revisão
=======

## Revisão

O que distingue a recursão generativa da recursão estrutural? \pause Na estrutural, a chamada recursiva é feita em uma parte da estrutura da entrada; na generativa, o subproblema é um dado gerado a partir da entrada, que não precisa ser uma parte da sua estrutura. \pause

Na função `agrupa`, qual é o subproblema gerado e como a sua solução é usada? \pause O subproblema é a lista sem os `m` primeiros elementos; o grupo com os `m` primeiros elementos é colocado no início da solução do subproblema.


## Revisão

Por que é preciso argumentar que uma função recursiva generativa termina? \pause Porque nada garante que o subproblema gerado seja menor do que o problema original. Na primeira versão do `quicksort`, filtrar `lst` em vez de `resto` pode gerar um subproblema igual à entrada, e a função não termina. \pause

Por que o tempo de execução do `quicksort` depende da entrada? \pause Porque o tamanho das listas geradas depende do pivô. Se uma delas fica sempre vazia, como quando a entrada já está ordenada, o tempo é $O(n^2)$; se as duas ficam com cerca da metade dos elementos, o tempo é $O(n \lg n)$.


Referências
===========

## Referências

Básicas

- [Parte 5](https://htdp.org/2023-8-14/Book/part_five.html) do livro [HTDP](https://htdp.org/).

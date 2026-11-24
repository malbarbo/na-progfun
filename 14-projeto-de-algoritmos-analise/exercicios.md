---
# vim: set spell spelllang=pt_br sw=4:
title: |
       | Programação Funcional
       | Projeto de algoritmos: análise
urlcolor: Blue
license:
# TODO: adicionar mais exercícios
---

## Começando

@) O que significa analisar um algoritmo?

@) Por que a análise de algoritmos é importante?

@) O que significa dizer que a complexidade de tempo de um algoritmo é $T(n) = 3n + 7$?

@) O que significa dizer que uma função $f(n)$ é $O(g(n))$?

@) Em que situações utilizamos a notação $\Omega$?

@) Um algoritmo com complexidade de tempo $O(n)$ é melhor que um algoritmo com complexidade de tempo $O(n^2)$, verdadeiro ou falso?

@) Dê um exemplo de função cujo tempo de execução depende dos valores da entrada, e não apenas do tamanho. Para essa função, descreva uma entrada de melhor caso e uma de pior caso.

@) O que é uma equação de recorrência?

@) O que significa resolver uma equação de recorrência?


## Praticando

@) Indique se cada afirmação é verdadeira ou falsa e justifique:

    a) $5n^2 + 3n = O(n^2)$
    a) $n \lg n = O(n)$
    a) $2^{n+1} = \Theta(2^n)$
    a) $n^2 = \Omega(n^3)$

@) Escreva a equação de recorrência que descreve o tempo de execução no pior caso de cada função a seguir e resolva-a por expansão:

    a) `adiciona_fim`
    a) `contem`
    a) Uma função que verifica se uma lista não tem elementos repetidos, chamando `contem` para o resto em cada passo

@) Considere a função a seguir, que devolve o maior elemento de uma lista, ou `Error(Nil)`{.gleam} se a lista é vazia:

    ```gleam
    fn maximo(lst: List(Int)) -> Result(Int, Nil) {
      case lst {
        [] -> Error(Nil)
        [primeiro, ..resto] ->
          case maximo(resto) {
            Error(Nil) -> Ok(primeiro)
            Ok(m) if primeiro > m -> Ok(primeiro)
            Ok(_) -> maximo(resto)
          }
      }
    }
    ```

    a) Qual é o pior caso para essa função?
    a) Escreva e resolva a equação de recorrência para o pior caso.
    a) Reescreva a função para que o tempo de execução seja $O(n)$.

@) Resolva as seguintes equações de recorrência (utilize as fórmulas de somatórios se necessário). Nos itens c e d, considere que $n$ é uma potência de 2 e $T(1) = 1$ (dica: $3^{\lg n} = n^{\lg 3}$).

    a) $T(n) = T(n - 2) + n^2$
    a) $T(n) = 3T(n - 1) + 1$
    a) $T(n) = 2T(n/2) + 1$
    a) $T(n) = 3T(n/2) + n$

## Somatórios

$$\sum_{k=1}^n k = \frac{n(n+1)}{2}$$

$$\sum_{k=1}^n k^2 = \frac{n(n+1)(2n+1)}{6}$$

$$\sum_{k=1}^n k^3 = \frac{n^2 (n+1)^2}{4}$$

$$\sum_{k=0}^n 2^k = 2^{n+1} - 1$$

$$\sum_{k=0}^n 3^k = \frac{3^{n+1} - 1}{3 - 1} = \frac{3^{n+1} - 1}{2}$$

$$\sum_{k=0}^n x^k = \frac{x^{n+1} - 1}{x - 1}, \quad x \ne 1$$

$$\sum_{k=1}^n \lg k = \lg(n!) = \Theta(n \lg n)$$

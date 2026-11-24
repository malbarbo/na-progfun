---
# vim: set spell spelllang=pt_br sw=4:
title: |
       | Programação Funcional
       | Projeto de algoritmos: análise -- Soluções do Praticando
urlcolor: Blue
license:
---

Nas recorrências sem caso base explícito, consideramos $T(0) = 1$.

## Exercício 10

a) Verdadeira. $\displaystyle \lim_{n \to \infty} \frac{5n^2 + 3n}{n^2} = 5$, e $0 \le 5 < \infty$.

b) Falsa. $\displaystyle \lim_{n \to \infty} \frac{n \lg n}{n} = \lim_{n \to \infty} \lg n = \infty$, isto é, $n \lg n$ cresce mais rápido que $n$.

c) Verdadeira. $\displaystyle \frac{2^{n+1}}{2^n} = 2$, e $0 < 2 < \infty$.

d) Falsa. $\displaystyle \lim_{n \to \infty} \frac{n^2}{n^3} = \lim_{n \to \infty} \frac{1}{n} = 0$. Pela definição, precisaríamos de $c > 0$ tal que $n^2 \ge c n^3$, isto é, $c \le 1/n$, para todo $n \ge n_0$, o que é impossível.


## Exercício 11

a) `adiciona_fim` sempre percorre toda a lista, então o pior caso é qualquer entrada. O custo do caso base é 1 e o custo da combinação (`[primeiro, ..]`) é 1:

    $T(n) = T(n - 1) + 1 = T(n - 2) + 2 = \dots = T(0) + n = n + 1 = O(n)$

b) O pior caso de `contem` acontece quando `v` não está em `lst`, pois a lista é percorrida até o fim. O custo do caso base e o da comparação são 1:

    $T(n) = T(n - 1) + 1 = n + 1 = O(n)$

c) Uma possível função:

    ```gleam
    fn sem_repetidos(lst: List(Int)) -> Bool {
      case lst {
        [] -> True
        [primeiro, ..resto] ->
          !contem(resto, primeiro) && sem_repetidos(resto)
      }
    }
    ```

    O pior caso acontece quando a lista não tem elementos repetidos: cada chamada de `contem` percorre o resto inteiro, e `sem_repetidos` vai até a lista vazia. Como `resto` tem $n - 1$ elementos, o custo da combinação é $n$ (pior caso de `contem`):

    $T(n) = T(n - 1) + n$

    $T(n) = T(n - 2) + (n - 1) + n$

    $\dots$

    $\displaystyle T(n) = T(0) + \sum_{i = 1}^{n} i = 1 + \frac{n(n + 1)}{2} = O(n^2)$


## Exercício 12

a) O pior caso acontece quando `primeiro > m` resulta em `False` em todos os níveis em que o resto não é vazio, isto é, quando a lista está em ordem não decrescente (por exemplo, `[1, 2, 3, 4]`). Nesse caso, `maximo(resto)` é calculada duas vezes em cada chamada com pelo menos dois elementos.

b) O custo do caso base é $T(0) = 1$. Para a lista com um elemento, `maximo(resto)` resulta em `Error(Nil)` e é chamada uma única vez, então $T(1) = T(0) + 1 = 2$. Para $n \ge 2$, o custo da combinação é 1 e há duas chamadas recursivas para o resto:

    $T(n) = 2T(n - 1) + 1$

    $T(n) = 2(2T(n - 2) + 1) + 1 = 4T(n - 2) + 2 + 1$

    $T(n) = 4(2T(n - 3) + 1) + 2 + 1 = 8T(n - 3) + 4 + 2 + 1$

    $\dots$

    $\displaystyle T(n) = 2^kT(n - k) + \sum_{i = 0}^{k - 1} 2^i = 2^kT(n - k) + 2^k - 1$

    A expansão termina quando $n - k = 1$, isto é, $k = n - 1$:

    $T(n) = 2^{n - 1} \cdot 2 + 2^{n - 1} - 1 = 3 \cdot 2^{n - 1} - 1 = O(2^n)$

c) Veja o arquivo `solucoes/maximo.gleam`. A chamada recursiva é feita uma única vez, então $T(n) = T(n - 1) + 1 = O(n)$.


## Exercício 13

a) Expandindo:

    $T(n) = T(n - 2) + n^2$

    $T(n) = T(n - 4) + (n - 2)^2 + n^2$

    $\dots$

    $\displaystyle T(n) = T(n - 2k) + \sum_{i = 0}^{k - 1} (n - 2i)^2$

    Considerando $n$ par, a expansão termina quando $n - 2k = 0$, isto é, $k = n/2$. Os termos do somatório são $n^2, (n - 2)^2, \dots, 2^2$, ou seja, $(2j)^2$ para $j$ de 1 até $n/2$:

    $\displaystyle T(n) = T(0) + \sum_{j = 1}^{n/2} 4j^2 = 1 + 4 \cdot \frac{\frac{n}{2}(\frac{n}{2} + 1)(n + 1)}{6} = 1 + \frac{n(n + 1)(n + 2)}{6} = O(n^3)$

    Para $n$ ímpar a análise é análoga e o resultado também é $O(n^3)$.

b) Expandindo:

    $T(n) = 3T(n - 1) + 1$

    $T(n) = 3(3T(n - 2) + 1) + 1 = 9T(n - 2) + 3 + 1$

    $T(n) = 9(3T(n - 3) + 1) + 3 + 1 = 27T(n - 3) + 9 + 3 + 1$

    $\dots$

    $\displaystyle T(n) = 3^kT(n - k) + \sum_{i = 0}^{k - 1} 3^i$

    A expansão termina quando $k = n$:

    $\displaystyle T(n) = 3^n T(0) + \frac{3^n - 1}{2} = \frac{3^{n + 1} - 1}{2} = O(3^n)$

c) Expandindo:

    $T(n) = 2T(n/2) + 1$

    $T(n) = 2(2T(n/4) + 1) + 1 = 4T(n/4) + 2 + 1$

    $T(n) = 4(2T(n/8) + 1) + 2 + 1 = 8T(n/8) + 4 + 2 + 1$

    $\dots$

    $\displaystyle T(n) = 2^kT(n/2^k) + \sum_{i = 0}^{k - 1} 2^i = 2^kT(n/2^k) + 2^k - 1$

    A expansão termina quando $n/2^k = 1$, isto é, $k = \lg n$ e $2^k = n$:

    $T(n) = n T(1) + n - 1 = 2n - 1 = O(n)$

d) Expandindo:

    $T(n) = 3T(n/2) + n$

    $T(n) = 3(3T(n/4) + n/2) + n = 9T(n/4) + \frac{3}{2}n + n$

    $T(n) = 9(3T(n/8) + n/4) + \frac{3}{2}n + n = 27T(n/8) + \frac{9}{4}n + \frac{3}{2}n + n$

    $\dots$

    $\displaystyle T(n) = 3^kT(n/2^k) + n\sum_{i = 0}^{k - 1} \left(\frac{3}{2}\right)^i = 3^kT(n/2^k) + 2n\left(\left(\frac{3}{2}\right)^k - 1\right)$

    A expansão termina quando $k = \lg n$. Usando $3^{\lg n} = n^{\lg 3}$ e $\left(\frac{3}{2}\right)^{\lg n} = \frac{3^{\lg n}}{2^{\lg n}} = \frac{n^{\lg 3}}{n}$:

    $\displaystyle T(n) = n^{\lg 3} T(1) + 2n\left(\frac{n^{\lg 3}}{n} - 1\right) = 3n^{\lg 3} - 2n = O(n^{\lg 3}) \approx O(n^{1.58})$

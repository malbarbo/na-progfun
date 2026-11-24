import sgleam/check

/// Devolve a soma 1 + 2 + ... + n.
pub fn soma_nat(n: Int) -> Int {
  soma_nat_loop(n, 0)
}

fn soma_nat_loop(n: Int, acc: Int) -> Int {
  // acc é a soma dos números de n + 1 até o n original.
  case n {
    _ if n <= 0 -> acc
    _ -> soma_nat_loop(n - 1, acc + n)
  }
}

pub fn soma_nat_examples() {
  check.eq(soma_nat(-1), 0)
  check.eq(soma_nat(0), 0)
  check.eq(soma_nat(1), 1)
  check.eq(soma_nat(3), 6)
  check.eq(soma_nat(4), 10)
}

/// Devolve o produto 1 * 2 * ... * *n*.
pub fn fatorial(n: Int) -> Int {
  fatorial_loop(n, 1)
}

fn fatorial_loop(n: Int, acc: Int) -> Int {
  // acc é o produto dos números de n + 1 até o n original.
  case n {
    _ if n <= 0 -> acc
    _ -> fatorial_loop(n - 1, acc * n)
  }
}

pub fn fatorial_examples() {
  check.eq(fatorial(-1), 1)
  check.eq(fatorial(0), 1)
  check.eq(fatorial(1), 1)
  check.eq(fatorial(4), 24)
}

/// Cria uma lista com os valores 1, 2, ..., n-1, n.
///
/// A versão sem acumulador usa adiciona_fim e tem tempo de execução Θ(n²).
/// Com o acumulador, cada número é colocado no início da lista e o tempo de
/// execução é Θ(n).
pub fn lista_num(n: Int) -> List(Int) {
  lista_num_loop(n, [])
}

fn lista_num_loop(n: Int, acc: List(Int)) -> List(Int) {
  // acc é a lista com os números de n + 1 até o n original.
  case n {
    _ if n <= 0 -> acc
    _ -> lista_num_loop(n - 1, [n, ..acc])
  }
}

pub fn lista_num_examples() {
  check.eq(lista_num(-1), [])
  check.eq(lista_num(0), [])
  check.eq(lista_num(1), [1])
  check.eq(lista_num(2), [1, 2])
  check.eq(lista_num(3), [1, 2, 3])
}

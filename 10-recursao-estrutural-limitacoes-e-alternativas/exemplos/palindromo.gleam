import gleam/list
import sgleam/check

/// Produz True se *lst* é palíndromo, isto é, tem os mesmos elementos quando
/// lida da direita para a esquerda e da esquerda para a direita. Produz False
/// caso contrário.
pub fn palindromo(lst: List(Int)) -> Bool {
  // lst com os elementos em ordem inversa
  let rev = list.reverse(lst)
  // lst é palíndromo se lst e rev são iguais
  lst == rev
}

pub fn palindromo_examples() {
  check.eq(palindromo([]), True)
  check.eq(palindromo([7]), True)
  check.eq(palindromo([7, 3]), False)
  check.eq(palindromo([3, 3]), True)
  check.eq(palindromo([3, 7, 3]), True)
  check.eq(palindromo([3, 7, 3, 3]), False)
}

/// Produz True se *lst* é palíndromo, isto é, tem os mesmos elementos quando
/// lida da direita para a esquerda e da esquerda para a direita. Produz False
/// caso contrário.
pub fn palindromo2(lst: List(Int)) -> Bool {
  case lst {
    [] | [_] -> True
    [primeiro, ..] ->
      Ok(primeiro) == list.last(lst) && palindromo2(sem_extremos(lst))
  }
}

pub fn palindromo2_examples() {
  check.eq(palindromo2([]), True)
  check.eq(palindromo2([7]), True)
  check.eq(palindromo2([7, 3]), False)
  check.eq(palindromo2([3, 3]), True)
  check.eq(palindromo2([3, 7, 3]), True)
  check.eq(palindromo2([3, 7, 3, 3]), False)
}

/// Remove o primeiro e o último elemento de *lst*. Se *lst* é vazia ou só tem
/// um elemento, devolve vazia.
fn sem_extremos(lst: List(Int)) -> List(Int) {
  case lst {
    [] -> []
    [_, ..resto] -> sem_ultimo(resto)
  }
}

pub fn sem_extremos_examples() {
  check.eq(sem_extremos([]), [])
  check.eq(sem_extremos([7]), [])
  check.eq(sem_extremos([7, 3]), [])
  check.eq(sem_extremos([3, 7, 3]), [7])
}

/// Remove o último elemento de *lst*. Se *lst* é vazia, devolve vazia.
fn sem_ultimo(lst: List(Int)) -> List(Int) {
  case lst {
    [] | [_] -> []
    [primeiro, ..resto] -> [primeiro, ..sem_ultimo(resto)]
  }
}

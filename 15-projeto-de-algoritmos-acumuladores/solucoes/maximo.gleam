import sgleam/check

/// Devolve o maior elemento de *lst*, ou Error(Nil) se *lst* é vazia.
pub fn maximo(lst: List(Int)) -> Result(Int, Nil) {
  case lst {
    [] -> Error(Nil)
    [primeiro, ..resto] -> Ok(maximo_loop(resto, primeiro))
  }
}

fn maximo_loop(lst: List(Int), acc: Int) -> Int {
  // acc é o maior dos elementos já processados.
  case lst {
    [] -> acc
    [primeiro, ..resto] if primeiro > acc -> maximo_loop(resto, primeiro)
    [_, ..resto] -> maximo_loop(resto, acc)
  }
}

pub fn maximo_examples() {
  check.eq(maximo([]), Error(Nil))
  check.eq(maximo([3]), Ok(3))
  check.eq(maximo([4, 2, 1]), Ok(4))
  check.eq(maximo([1, 5, 2]), Ok(5))
  check.eq(maximo([1, 2, 3, 4]), Ok(4))
}

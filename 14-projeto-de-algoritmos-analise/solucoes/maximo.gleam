import sgleam/check

/// Devolve o maior elemento de *lst*, ou Error(Nil) se *lst* é vazia.
///
/// A chamada recursiva é feita uma única vez,
/// por isso T(n) = T(n - 1) + 1 = O(n).
pub fn maximo(lst: List(Int)) -> Result(Int, Nil) {
  case lst {
    [] -> Error(Nil)
    [primeiro, ..resto] ->
      case maximo(resto) {
        Error(Nil) -> Ok(primeiro)
        Ok(m) if primeiro > m -> Ok(primeiro)
        Ok(m) -> Ok(m)
      }
  }
}

pub fn maximo_examples() {
  check.eq(maximo([]), Error(Nil))
  check.eq(maximo([3]), Ok(3))
  check.eq(maximo([4, 2, 1]), Ok(4))
  check.eq(maximo([1, 5, 2]), Ok(5))
  check.eq(maximo([1, 2, 3, 4]), Ok(4))
}

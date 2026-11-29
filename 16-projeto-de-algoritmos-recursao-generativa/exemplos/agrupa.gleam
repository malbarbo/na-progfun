import gleam/list
import gleam/result
import sgleam/check

/// Agrupa os elementos de *lst* em sublistas de *m* elementos (a última pode
/// ter menos). Devolve Error(Nil) se *m* não é positivo.
pub fn agrupa(lst: List(a), m: Int) -> Result(List(List(a)), Nil) {
  case lst {
    _ if m <= 0 -> Error(Nil)
    [] -> Ok([])
    _ -> {
      let #(prefixo, sufixo) = list.split(lst, m)
      use grupos <- result.try(agrupa(sufixo, m))
      Ok([prefixo, ..grupos])
    }
  }
}

pub fn agrupa_examples() {
  check.eq(agrupa([4], 0), Error(Nil))
  check.eq(agrupa([4, 1], -1), Error(Nil))
  check.eq(agrupa([], 2), Ok([]))
  check.eq(agrupa([4, 1, 5], 1), Ok([[4], [1], [5]]))
  check.eq(agrupa([4, 1, 5, 7, 8], 2), Ok([[4, 1], [5, 7], [8]]))
  check.eq(agrupa([4, 1, 5, 7, 8], 3), Ok([[4, 1, 5], [7, 8]]))
}

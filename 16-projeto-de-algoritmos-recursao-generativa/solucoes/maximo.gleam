import gleam/int
import gleam/list
import gleam/result
import sgleam/check

/// Encontra o máximo de *lst* dividindo a lista na metade. Devolve Error(Nil)
/// se *lst* é vazia.
///
/// Obter o tamanho e dividir a lista tem tempo proporcional a n, e são feitas
/// duas chamadas recursivas, cada uma com metade dos elementos, por isso
/// T(n) = 2T(n/2) + n = O(n lg n).
pub fn maximo(lst: List(Int)) -> Result(Int, Nil) {
  case lst {
    [] -> Error(Nil)
    [x] -> Ok(x)
    _ -> {
      let #(inicio, fim) = list.split(lst, list.length(lst) / 2)
      use max_inicio <- result.try(maximo(inicio))
      use max_fim <- result.try(maximo(fim))
      Ok(int.max(max_inicio, max_fim))
    }
  }
}

pub fn maximo_examples() {
  check.eq(maximo([]), Error(Nil))
  check.eq(maximo([5]), Ok(5))
  check.eq(maximo([5, 8]), Ok(8))
  check.eq(maximo([8, 5]), Ok(8))
  check.eq(maximo([4, 1, 3, 2, 7, 3]), Ok(7))
  check.eq(maximo([9, 1, 3, 2, 7]), Ok(9))
}

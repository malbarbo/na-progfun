import gleam/result
import sgleam/check

/// Calcula a quantidade de formas diferentes de obter *valor* somando valores
/// em *moedas*. Devolve Error(Nil) se *valor* não é 0 e algum valor em
/// *moedas* não é positivo.
pub fn conta_troco(valor: Int, moedas: List(Int)) -> Result(Int, Nil) {
  case valor, moedas {
    0, _ -> Ok(1)
    _, [] -> Ok(0)
    _, [primeira, ..] if primeira <= 0 -> Error(Nil)
    _, [primeira, ..resto] if valor < primeira -> conta_troco(valor, resto)
    _, [primeira, ..resto] -> {
      use com <- result.try(conta_troco(valor - primeira, moedas))
      use sem <- result.try(conta_troco(valor, resto))
      Ok(com + sem)
    }
  }
}

pub fn conta_troco_examples() {
  check.eq(conta_troco(0, []), Ok(1))
  check.eq(conta_troco(1, []), Ok(0))
  check.eq(conta_troco(0, [1, 2]), Ok(1))
  check.eq(conta_troco(0, [0]), Ok(1))
  check.eq(conta_troco(3, [4]), Ok(0))
  check.eq(conta_troco(4, [1, 2]), Ok(3))
  check.eq(conta_troco(6, [2, 3]), Ok(2))
  check.eq(conta_troco(10, [2, 3, 4]), Ok(5))
  check.eq(conta_troco(1, [2, 0]), Error(Nil))
  check.eq(conta_troco(5, [1, -1]), Error(Nil))
  check.eq(conta_troco(-3, [2, -5]), Error(Nil))
}

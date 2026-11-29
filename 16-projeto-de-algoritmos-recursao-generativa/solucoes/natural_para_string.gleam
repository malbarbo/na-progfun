import gleam/result
import sgleam/check

/// Converte o número natural *n* para string. Devolve Error(Nil) se *n* é
/// negativo.
///
/// Sendo d a quantidade de dígitos de *n* e considerando que o tempo para
/// juntar duas strings é proporcional à soma dos seus tamanhos, temos que
/// T(d) = T(d - 1) + T(1) + d = O(d²).
pub fn natural_para_string(n: Int) -> Result(String, Nil) {
  case n {
    _ if n < 0 -> Error(Nil)
    0 -> Ok("0")
    1 -> Ok("1")
    2 -> Ok("2")
    3 -> Ok("3")
    4 -> Ok("4")
    5 -> Ok("5")
    6 -> Ok("6")
    7 -> Ok("7")
    8 -> Ok("8")
    9 -> Ok("9")
    _ -> {
      use demais <- result.try(natural_para_string(n / 10))
      use ultimo <- result.try(natural_para_string(n % 10))
      Ok(demais <> ultimo)
    }
  }
}

pub fn natural_para_string_examples() {
  check.eq(natural_para_string(-1), Error(Nil))
  check.eq(natural_para_string(0), Ok("0"))
  check.eq(natural_para_string(1), Ok("1"))
  check.eq(natural_para_string(2), Ok("2"))
  check.eq(natural_para_string(3), Ok("3"))
  check.eq(natural_para_string(4), Ok("4"))
  check.eq(natural_para_string(5), Ok("5"))
  check.eq(natural_para_string(6), Ok("6"))
  check.eq(natural_para_string(7), Ok("7"))
  check.eq(natural_para_string(8), Ok("8"))
  check.eq(natural_para_string(9), Ok("9"))
  check.eq(natural_para_string(10), Ok("10"))
  check.eq(natural_para_string(451), Ok("451"))
}

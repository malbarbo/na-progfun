import gleam/int
import sgleam/check

/// Calcula o máximo divisor comum de *a* e *b*, isto é, o maior inteiro
/// positivo que divide *a* e *b*, testando os candidatos a partir do maior
/// valor absoluto entre *a* e *b*. Se *a* e *b* são 0, devolve 0.
pub fn mdc_estrutural(a: Int, b: Int) -> Int {
  let maior = int.max(int.absolute_value(a), int.absolute_value(b))
  maior_divisor_comum(a, b, maior)
}

pub fn mdc_estrutural_examples() {
  check.eq(mdc_estrutural(0, 0), 0)
  check.eq(mdc_estrutural(0, 6), 6)
  check.eq(mdc_estrutural(-4, 0), 4)
  check.eq(mdc_estrutural(7, 5), 1)
  check.eq(mdc_estrutural(12, 18), 6)
  check.eq(mdc_estrutural(18, 12), 6)
  check.eq(mdc_estrutural(-12, 18), 6)
  check.eq(mdc_estrutural(-12, -18), 6)
}

/// Encontra o maior inteiro positivo menor ou igual a *i* que divide *a* e
/// *b*. Devolve 0 se *i* não é positivo.
pub fn maior_divisor_comum(a: Int, b: Int, i: Int) -> Int {
  case i {
    _ if i <= 0 -> 0
    _ if a % i == 0 && b % i == 0 -> i
    _ -> maior_divisor_comum(a, b, i - 1)
  }
}

pub fn maior_divisor_comum_examples() {
  check.eq(maior_divisor_comum(12, 18, 0), 0)
  check.eq(maior_divisor_comum(12, 18, 1), 1)
  check.eq(maior_divisor_comum(12, 18, 6), 6)
  check.eq(maior_divisor_comum(12, 18, 5), 3)
}

/// Calcula o maior inteiro positivo que divide *a* e *b* (máximo divisor
/// comum). Devolve 0 se *a* e *b* são 0.
pub fn mdc(a: Int, b: Int) -> Int {
  case b {
    0 -> int.absolute_value(a)
    _ -> mdc(b, a % b)
  }
}

pub fn mdc_examples() {
  check.eq(mdc(0, 0), 0)
  check.eq(mdc(0, 6), 6)
  check.eq(mdc(-6, 0), 6)
  check.eq(mdc(7, 5), 1)
  check.eq(mdc(12, 18), 6)
  check.eq(mdc(18, 12), 6)
  check.eq(mdc(-12, 18), 6)
  check.eq(mdc(-12, -18), 6)
  check.eq(mdc(101_135_853, 45_014_640), 177)
}

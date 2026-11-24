import gleam/list
import sgleam/check

/// Reduz os elementos de *lst* em um acumulador usando a função *f*. O
/// acumulador começa com *acc* e é atualizado chamando *f(acc, e)* para cada
/// elemento *e* de *lst* da esquerda para a direita.
pub fn fold(lst: List(a), acc: b, f: fn(b, a) -> b) -> b {
  // acc é o resultado de combinar os elementos já processados.
  case lst {
    [] -> acc
    [primeiro, ..resto] -> fold(resto, f(acc, primeiro), f)
  }
}

pub fn fold_examples() {
  check.eq(fold([], 0, fn(acc, e) { acc + e }), 0)
  check.eq(fold([4, 1, 2], 0, fn(acc, e) { acc + e }), 7)
  check.eq(fold([4, 1, 2], [], fn(acc, e) { [e, ..acc] }), [2, 1, 4])
}

/// Semelhante a *fold*, mas *f* devolve *list.Continue(acc)* para continuar
/// com o novo acumulador ou *list.Stop(acc)* para parar e devolver *acc*.
pub fn fold_until(
  lst: List(a),
  acc: b,
  f: fn(b, a) -> list.ContinueOrStop(b),
) -> b {
  // acc é o resultado de combinar os elementos já processados.
  case lst {
    [] -> acc
    [primeiro, ..resto] ->
      case f(acc, primeiro) {
        list.Continue(novo) -> fold_until(resto, novo, f)
        list.Stop(novo) -> novo
      }
  }
}

pub fn fold_until_examples() {
  // Soma os elementos até encontrar um negativo.
  let soma_ate_negativo = fn(acc, e) {
    case e < 0 {
      True -> list.Stop(acc)
      False -> list.Continue(acc + e)
    }
  }
  check.eq(fold_until([], 0, soma_ate_negativo), 0)
  check.eq(fold_until([4, 1, 2], 0, soma_ate_negativo), 7)
  check.eq(fold_until([4, 1, -3, 2], 0, soma_ate_negativo), 5)
}

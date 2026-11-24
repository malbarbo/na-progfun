import gleam/int
import gleam/list
import sgleam/check

/// Converte a lista *lst* de distâncias relativas para uma lista de distâncias
/// absolutas. O primeiro item da lista representa a distância da origem.
pub fn relativa_absoluta(lst: List(Int)) -> List(Int) {
  case lst {
    [] -> []
    [primeiro, ..resto] -> [
      primeiro,
      ..list.map(relativa_absoluta(resto), int.add(_, primeiro))
    ]
  }
}

pub fn relativa_absoluta_examples() {
  check.eq(relativa_absoluta([50, 40, 70, 30, 30]), [50, 90, 160, 190, 220])
}

/// Converte a lista *lst* de distâncias relativas para uma lista de distâncias
/// absolutas. O primeiro item da lista representa a distância da origem.
pub fn relativa_absoluta2(lst: List(Int)) -> List(Int) {
  relativa_absoluta_acc(lst, 0)
}

fn relativa_absoluta_acc(lst: List(Int), dist: Int) -> List(Int) {
  // dist é a distância absoluta até o ponto anterior ao primeiro de lst.
  case lst {
    [] -> []
    [primeiro, ..resto] -> [
      primeiro + dist,
      ..relativa_absoluta_acc(resto, primeiro + dist)
    ]
  }
}

pub fn relativa_absoluta2_examples() {
  check.eq(relativa_absoluta2([50, 40, 70, 30, 30]), [50, 90, 160, 190, 220])
}

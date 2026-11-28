import sgleam/check
import sgleam/fill
import sgleam/image
import sgleam/key
import sgleam/world

// Posição x do centro do quadrado.
pub type Bola {
  Bola(y: Int, velocidade: Int)
}

const largura = 200

const altura = 200

const b_raio = 10

const b_x = 100

const b_y_inicial = 10

// 2 pixels por tique
const aceleracao = 2

pub fn smain() {
  world.create(Bola(b_y_inicial, 0), desenha)
  |> world.on_tick(avanca)
  |> world.on_key_down(reseta)
}

fn desenha(bola: Bola) -> image.Image {
  image.empty_scene(largura, altura)
  |> image.place_image(b_x, bola.y, image.circle(b_raio, fill.blue))
}

pub fn desenha_examples() {
  check.same(
    desenha(Bola(10, 0)),
    image.empty_scene(200, 200)
      |> image.place_image(100, 10, image.circle(10, fill.blue)),
  )
}

fn avanca(bola: Bola) -> Bola {
  // s = s0 + vt + at^2/2, onde t = 1
  let y = bola.y + bola.velocidade + aceleracao / 2
  // v = v0 + at, onde t = 1
  let velocidade = bola.velocidade + aceleracao
  // passou do limite, a velocidade muda de direção e o módulo diminui devido ao impacto
  let velocidade = case y > altura - b_raio {
    True -> velocidade * -7 / 10
    False -> velocidade
  }
  // passou do limite, a bola volta
  let y = case y > altura - b_raio {
    True -> 2 * { altura - b_raio } - y
    False -> y
  }
  Bola(y, velocidade)
}

pub fn avanca_examples() {
  // cai e ganha velocidade
  check.eq(avanca(Bola(10, 0)), Bola(11, 2))
  check.eq(avanca(Bola(11, 2)), Bola(14, 4))
  // passa do chão: volta e a velocidade muda de direção e diminui
  check.eq(avanca(Bola(185, 10)), Bola(184, -8))
}

fn reseta(bola: Bola, tecla: key.Event) -> Bola {
  case tecla {
    key.Char("r") -> Bola(b_y_inicial, 0)
    _ -> bola
  }
}

pub fn reseta_examples() {
  check.eq(reseta(Bola(150, 8), key.Char("r")), Bola(10, 0))
  check.eq(reseta(Bola(150, 8), key.Enter), Bola(150, 8))
}

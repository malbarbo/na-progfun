import sgleam/check
import sgleam/fill
import sgleam/image
import sgleam/world

pub fn smain() {
  world.animation(cena_ovni)
}

fn cena_ovni(tick: Int) -> image.Image {
  let ovni =
    image.circle(10, fill.green)
    |> image.overlay(image.rectangle(40, 4, fill.green))
  image.empty_scene(100, 80) |> image.place_image(50, tick, ovni)
}

pub fn cena_ovni_examples() {
  let ovni =
    image.circle(10, fill.green)
    |> image.overlay(image.rectangle(40, 4, fill.green))
  check.same(
    cena_ovni(0),
    image.empty_scene(100, 80) |> image.place_image(50, 0, ovni),
  )
  check.same(
    cena_ovni(30),
    image.empty_scene(100, 80) |> image.place_image(50, 30, ovni),
  )
}

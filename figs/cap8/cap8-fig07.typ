// Figura estratta da capitoli/cap8.typ (riga 742) con LocalTypst
#import "../../template.typ": *
#import "@preview/cetz:0.3.4"

#let col-vel = rgb("#991b1b")
#let col-forza = rgb("#1d4ed8")
#let freccia-cap8(p1, p2, col: black, spessore: 1.05pt) = {
  draw.line(
    p1,
    p2,
    stroke: (paint: col, thickness: spessore),
    mark: (end: ">", fill: col, stroke: col),
  )
}
#let corpo-circolare(centro, raggio: 0.9) = {
  draw.circle(centro, radius: raggio, fill: luma(238), stroke: 1pt + black)
}

#canvas(length: 1cm, {
  import draw: *
  for x in (-1.85, -1.45) {
    freccia-cap8((x, -0.85), (x, 0.55), col: col-vel, spessore: 0.85pt)
  }
  content((-1.65, -1.02), text(size: 9.5pt)[$U_infinity = U_t$], anchor: "north")

  corpo-circolare((0.0, 0.0), raggio: 0.9)
  content((0.0, 0.15), text(size: 9.5pt)[$rho_s, thin a$], anchor: "south")

  freccia-cap8((0.0, -0.15), (0.0, -2.25), col: black, spessore: 1.1pt)
  content((0.18, -2.15), text(size: 9.5pt)[$P$], anchor: "west")

  freccia-cap8((-0.32, 0.70), (-0.32, 1.55), col: col-forza, spessore: 1.1pt)
  content((-0.48, 1.48), text(size: 9.5pt)[$F_A$], anchor: "east")

  freccia-cap8((0.32, 0.70), (0.32, 1.95), col: col-forza, spessore: 1.1pt)
  content((0.48, 1.88), text(size: 9.5pt)[$F_D$], anchor: "west")

  content((2.0, 0.65), text(size: 9.5pt)[$F_D + F_A = P$], anchor: "west")
  content((2.0, 0.0), text(size: 9.5pt)[$F_D = 6 pi mu a U_t$], anchor: "west")
  content((2.0, -0.65), text(size: 9.5pt)[$"Re"_D lt.eq 0.1$], anchor: "west")
})

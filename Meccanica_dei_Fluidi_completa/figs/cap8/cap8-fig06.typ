// Figura estratta da capitoli/cap8.typ (riga 489) con LocalTypst
#import "../../template.typ": *
#import "@preview/cetz:0.3.4"

#let col-vel = rgb("#991b1b")
#let col-forza = rgb("#1d4ed8")
#let col-quota = luma(85)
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
  for y in (0.75, 0.0, -0.75) {
    freccia-cap8((0.0, y), (1.85, y), col: col-vel, spessore: 0.9pt)
  }
  content((0.92, 0.95), text(size: 9.5pt)[$U_infinity hat(i), thin p_infinity$], anchor: "south")

  corpo-circolare((3.6, 0.0), raggio: 0.9)
  freccia-cap8((3.6, 0.0), (4.18, 0.0), col: col-quota, spessore: 0.65pt)
  freccia-cap8((3.6, 0.0), (3.6, 0.58), col: col-quota, spessore: 0.65pt)
  content((4.2, -0.06), text(size: 9pt)[$x$], anchor: "north")
  content((3.52, 0.56), text(size: 9pt)[$y$], anchor: "east")

  line((3.6, 0.0), (4.24, -0.64), stroke: (paint: col-quota, thickness: 0.7pt, dash: "dashed"))
  content((3.86, -0.38), text(size: 9.5pt)[$a$], anchor: "north-east")

  freccia-cap8((4.24, 0.64), (4.82, 1.22), col: col-quota, spessore: 0.85pt)
  content((4.88, 1.25), text(size: 9.5pt)[$hat(n)$], anchor: "south-west")
  content((2.82, 0.72), text(size: 9.5pt)[$arrow(u) = arrow(0)$], anchor: "south-east")

  line((2.7, -1.3), (4.5, -1.3), stroke: (paint: col-quota, thickness: 0.7pt))
  line((2.7, -1.42), (2.7, -1.18), stroke: (paint: col-quota, thickness: 0.7pt))
  line((4.5, -1.42), (4.5, -1.18), stroke: (paint: col-quota, thickness: 0.7pt))
  content((3.6, -1.47), text(size: 9.5pt)[$D = 2 a$], anchor: "north")

  freccia-cap8((4.5, 0.0), (6.35, 0.0), col: col-forza, spessore: 1.15pt)
  content((5.45, -0.18), text(size: 9.5pt)[$F_D = arrow(F) dot hat(i)$], anchor: "north")
})

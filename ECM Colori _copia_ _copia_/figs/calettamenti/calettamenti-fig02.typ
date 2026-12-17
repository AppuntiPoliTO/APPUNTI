// Disegno creato con Studio di LocalTypst
#import "@preview/cetz:0.3.4": canvas, draw
#canvas(length: 1cm, {
  import draw: *
  line((-3.2, 0), (6.7, 0), mark: (end: ">", fill: black, scale: 0.55), stroke: 0.85pt)
  line((0, -2.0), (0, 4.3), mark: (end: ">", fill: black, scale: 0.55), stroke: 0.85pt)
  line((6.0, -2.0), (6.0, 4.3), stroke: (dash: "dashed", thickness: 0.7pt))

  line((0, 0), (-3.3, 3.046), stroke: (dash: "dashed", thickness: 0.75pt))
  line((0, 0), (3.3, 3.6), stroke: 1pt)
  line((6.0, 0), (1.883, 3.8), stroke: 1pt)

  line((0, 3.0), (2.75, 3.0), stroke: (dash: "dashed", thickness: 0.65pt))
  line((2.75, 3.0), (2.75, 0.05), mark: (end: ">", fill: black, scale: 0.55), stroke: (dash: "dashed", thickness: 0.7pt))
  line((-1.4, 1.4), (4.38, 1.4), mark: (end: ">", fill: rgb("#CC0000"), scale: 0.6), stroke: (paint: rgb("#CC0000"), dash: "dashed", thickness: 0.7pt))

  line((0.05, -1.4), (5.95, -1.4), mark: (start: ">", end: ">", fill: rgb("#CC0000"), scale: 0.55), stroke: (paint: rgb("#CC0000"), thickness: 0.75pt))

  line((-2.2, 3.15), (-2.65, 2.52), mark: (end: ">", fill: rgb("#0044CC"), scale: 0.55), stroke: (paint: rgb("#0044CC"), thickness: 0.65pt))
  line((3.65, 3.65), (3.22, 3.48), mark: (end: ">", fill: rgb("#0044CC"), scale: 0.55), stroke: (paint: rgb("#0044CC"), thickness: 0.65pt))

  circle((0, 0), radius: 0.06, fill: rgb("#CC0000"), stroke: none)
  circle((6.0, 0), radius: 0.06, fill: rgb("#CC0000"), stroke: none)
  circle((2.75, 3.0), radius: 0.06, fill: rgb("#009900"), stroke: none)
  
  content((6.8, 0), text(size: 9pt)[$u$], anchor: "west")
  content((-0.15, 3.0), text(size: 9pt)[$|p|$], anchor: "east")
  content((-0.15, -0.2), text(size: 8.5pt)[$D_("mi") / 2$], anchor: "north-east")
  content((2.75, -0.2), text(size: 8.5pt)[$D_c / 2$], anchor: "north")
  content((6.1, -0.2), text(size: 8.5pt)[$D_("ae") / 2$], anchor: "north-west")

  content((-2.35, 1.3), text(size: 8.5pt)[$D_("ae") / 2 delta_a$], anchor: "east")
  content((0.95, 2.15), text(size: 8.5pt)[$D_("mi") / 2 delta_m$], anchor: "center")
  content((4.95, 2.25), text(size: 8.5pt)[$D_("ae") / 2 delta_a$], anchor: "center")

  content((-2.2, 3.2), text(size: 7pt)[Caratteristica di\ deformabilità a\ compressione\ dell'albero], anchor: "south")
  content((3.7, 3.65), text(size: 7pt)[Caratteristica di\ deformabilità a\ trazione del mozzo], anchor: "west")

  content((3.0, -1.15), text(size: 8.5pt)[$i \/ 2$], anchor: "center")
  content((3.0, -2.05), text(size: 9pt)[$D_c = (D_("ae") dot D_("mi") dot (delta_a + delta_m)) / (delta_a dot D_("ae") + delta_m dot D_("mi"))$], anchor: "center")
})

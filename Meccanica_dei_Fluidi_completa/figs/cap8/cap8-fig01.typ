// Figura estratta da capitoli/cap8.typ (riga 219) con LocalTypst
#import "../../template.typ": *
#import "@preview/cetz:0.3.4"

#canvas(length: 1cm, {
  import draw: *
  circle((3.8, 0.0), radius: 0.9, fill: luma(235), stroke: none)
  circle((3.8, 0.0), radius: 0.9, stroke: 1pt)
  line((0.0, 0.8), (2.0, 0.8), mark: (end: ">"), stroke: (paint: rgb("#991b1b"), thickness: 0.85pt))
  line((0.0, 0.0), (2.0, 0.0), mark: (end: ">"), stroke: (paint: rgb("#991b1b"), thickness: 0.85pt))
  line((0.0, -0.8), (2.0, -0.8), mark: (end: ">"), stroke: (paint: rgb("#991b1b"), thickness: 0.85pt))
  line((2.9, -1.35), (4.7, -1.35), stroke: (paint: luma(80), thickness: 0.65pt))
  line((2.9, -1.48), (2.9, -1.22), stroke: (paint: luma(80), thickness: 0.65pt))
  line((4.7, -1.48), (4.7, -1.22), stroke: (paint: luma(80), thickness: 0.65pt))
  line((7.0, 1.45), (7.0, 0.0), stroke: (paint: luma(120), thickness: 0.7pt, dash: "dashed"))
  line((3.8, 0.0), (7.0, 1.45), mark: (end: ">"), stroke: (paint: black, thickness: 1.1pt))
  line((3.8, 0.0), (7.0, 0.0), mark: (end: ">"), stroke: (paint: rgb("#1d4ed8"), thickness: 1.2pt))
  line((5.9, -1.35), (7.0, -1.35), mark: (end: ">"), stroke: (paint: luma(50), thickness: 0.85pt))
  content((0.0, 1.05), text(size: 10pt)[$U_infinity$], anchor: "south-west")
  content((0.0, -1.05), text(size: 10pt)[$rho, mu$], anchor: "north-west")
  content((3.8, -1.5), text(size: 10pt)[$D$], anchor: "north")
  content((6.85, 1.55), text(size: 10pt)[$arrow(F)$], anchor: "south")
  content((5.4, -0.15), text(size: 10pt)[$F_D$], anchor: "north")
  content((6.45, -1.5), text(size: 10pt)[$hat(i)$], anchor: "north")
})

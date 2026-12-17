// Disegno creato con Studio di LocalTypst
#import "@preview/cetz:0.3.4": canvas, draw
// Figura estratta da capitoli/04-dinamica-dei-fluidi-ideali-eulero-e-bernoulli.typ
#import "../../template.typ": *

#canvas(length: 1.6cm, {
  import draw: *

  // Serbatoio a base rettangolare (riempimenti)
  line((0.4, 2.60), (2.7, 2.60), (3.45, 3.08), (1.15, 3.08), close: true, fill: c-aux.transparentize(92%), stroke: none)
  line((0.4, 0.85), (2.7, 0.85), (3.45, 1.33), (1.15, 1.33), close: true, fill: c-aux.transparentize(96%), stroke: none)
  circle((1.925, 1.09), radius: (0.19, 0.06), fill: c-aux.transparentize(84%), stroke: none)

  // Spigoli nascosti del serbatoio
  line((1.15, 1.33), (1.15, 3.10), stroke: (dash: "dashed", thickness: 0.65pt))
  line((1.15, 1.33), (3.45, 1.33), stroke: (dash: "dashed", thickness: 0.65pt))
  line((0.4, 0.85), (1.15, 1.33), stroke: (dash: "dashed", thickness: 0.65pt))

  // Spigolo interno visibile attraverso l'apertura superiore
  line((1.15, 3.10), (1.15, 3.58), stroke: 0.8pt)

  // Superficie libera del liquido
  line((0.4, 2.60), (2.7, 2.60), (3.45, 3.08), (1.15, 3.08), close: true, stroke: 0.85pt)

  // Spigoli visibili del serbatoio
  line((0.4, 0.85), (2.7, 0.85), (2.7, 3.10), (0.4, 3.10), close: true, stroke: 1pt)
  line((2.7, 0.85), (3.45, 1.33), (3.45, 3.58), (2.7, 3.10), stroke: 1pt)
  line((3.45, 3.58), (1.15, 3.58), (0.4, 3.10), stroke: 1pt)

  // Foro sul fondo
  circle((1.925, 1.09), radius: (0.19, 0.06), stroke: 0.75pt)

  // Quota Delta
  line((0.75, 1.92), (0.75, 2.60), mark: (end: ">"), stroke: 0.7pt)
  line((0.75, 1.53), (0.75, 0.85), mark: (end: ">"), stroke: 0.7pt)
  content((0.75, 1.725), text(size: 8.5pt)[$Delta$], anchor: "center")

  // Punto A e linea di corrente
  circle((1.925, 2.84), radius: 0.045, fill: black, stroke: none)
  content((2.05, 2.84), text(size: 8.5pt)[$A$], anchor: "west")

  bezier((1.925, 2.84), (1.925, 0.52), (1.91, 2.0), (1.925, 1.35), stroke: (dash: "dashed", thickness: 0.7pt))

  // Getto uscente
  bezier((1.735, 1.09), (1.80, 0.52), (1.78, 0.88), (1.80, 0.70), stroke: 0.8pt)
  line((1.80, 0.52), (1.80, 0.22), stroke: 0.8pt)
  bezier((2.115, 1.09), (2.05, 0.52), (2.07, 0.88), (2.05, 0.70), stroke: 0.8pt)
  line((2.05, 0.52), (2.05, 0.22), stroke: 0.8pt)

  arc((1.925, 0.52), start: 0deg, stop: 180deg, radius: (0.125, 0.04), anchor: "origin", stroke: (dash: "dashed", thickness: 0.5pt))
  arc((1.925, 0.52), start: 180deg, stop: 360deg, radius: (0.125, 0.04), anchor: "origin", stroke: 0.65pt)
  arc((1.925, 0.22), start: 0deg, stop: 180deg, radius: (0.125, 0.04), anchor: "origin", stroke: (dash: "dashed", thickness: 0.5pt))
  arc((1.925, 0.22), start: 180deg, stop: 360deg, radius: (0.125, 0.04), anchor: "origin", stroke: 0.65pt)
  line((1.925, 0.52), (1.925, 0.14), mark: (end: ">"), stroke: 0.7pt)

  // Punto B (ben staccato dallo spigolo inferiore del serbatoio)
  circle((1.925, 0.52), radius: 0.04, fill: black, stroke: none)
  content((2.12, 0.52), text(size: 8.5pt)[$B$], anchor: "west")

  // Lente di ingrandimento e freccia verso il dettaglio
  circle((1.925, 0.68), radius: 0.62, stroke: 0.75pt)
  bezier((2.545, 0.68), (4.45, 2.55), (3.85, 0.68), (3.65, 2.55), mark: (end: ">"), stroke: 0.75pt)

  // Dettaglio ingrandito a destra
  line((5.0, 2.27), (8.7, 2.27), (9.6, 2.83), (5.9, 2.83), close: true, fill: c-aux.transparentize(91%), stroke: none)
  line((5.0, 2.27), (8.7, 2.27), (8.7, 2.13), (5.0, 2.13), close: true, fill: c-aux.transparentize(84%), stroke: none)
  line((8.7, 2.27), (9.6, 2.83), (9.6, 2.69), (8.7, 2.13), close: true, fill: c-aux.transparentize(87%), stroke: none)
  circle((7.3, 2.55), radius: (0.7, 0.2), fill: white, stroke: none)
  circle((7.3, 1.15), radius: (0.45, 0.13), fill: c-aux.transparentize(93%), stroke: none)

  bezier((6.83, 2.41), (6.9, 2.13), (6.855, 2.316), (6.878, 2.222), stroke: (dash: "dashed", thickness: 0.55pt))
  bezier((6.9, 2.13), (7.0, 1.15), (6.965, 1.813), (7.0, 1.497), stroke: 0.6pt)
  line((7.0, 1.15), (7.0, 0.55), stroke: 0.6pt)

  bezier((7.07, 2.41), (7.1, 2.13), (7.082, 2.316), (7.092, 2.222), stroke: (dash: "dashed", thickness: 0.55pt))
  bezier((7.1, 2.13), (7.15, 1.15), (7.132, 1.813), (7.15, 1.497), stroke: 0.6pt)
  line((7.15, 1.15), (7.15, 0.55), stroke: 0.6pt)

  line((7.3, 2.41), (7.3, 2.13), stroke: (dash: "dashed", thickness: 0.55pt))
  line((7.3, 2.13), (7.3, 0.55), stroke: 0.6pt)

  bezier((7.53, 2.41), (7.5, 2.13), (7.518, 2.316), (7.508, 2.222), stroke: (dash: "dashed", thickness: 0.55pt))
  bezier((7.5, 2.13), (7.45, 1.15), (7.468, 1.813), (7.45, 1.497), stroke: 0.6pt)
  line((7.45, 1.15), (7.45, 0.55), stroke: 0.6pt)

  bezier((7.77, 2.41), (7.7, 2.13), (7.745, 2.316), (7.722, 2.222), stroke: (dash: "dashed", thickness: 0.55pt))
  bezier((7.7, 2.13), (7.6, 1.15), (7.635, 1.813), (7.6, 1.497), stroke: 0.6pt)
  line((7.6, 1.15), (7.6, 0.55), stroke: 0.6pt)

  bezier((6.6, 2.41), (6.7, 2.13), (6.637, 2.316), (6.67, 2.222), stroke: (dash: "dashed", thickness: 0.7pt))
  bezier((6.7, 2.13), (6.85, 1.15), (6.797, 1.813), (6.85, 1.497), stroke: 1pt)
  line((6.85, 1.15), (6.85, 0.55), stroke: 1pt)

  bezier((8.0, 2.41), (7.9, 2.13), (7.963, 2.316), (7.93, 2.222), stroke: (dash: "dashed", thickness: 0.7pt))
  bezier((7.9, 2.13), (7.75, 1.15), (7.803, 1.813), (7.75, 1.497), stroke: 1pt)
  line((7.75, 1.15), (7.75, 0.55), stroke: 1pt)

  arc((7.3, 1.15), start: 0deg, stop: 180deg, radius: (0.45, 0.13), anchor: "origin", stroke: (dash: "dashed", thickness: 0.65pt))
  arc((7.3, 1.15), start: 180deg, stop: 360deg, radius: (0.45, 0.13), anchor: "origin", stroke: 0.85pt)

  arc((7.3, 0.55), start: 0deg, stop: 180deg, radius: (0.45, 0.13), anchor: "origin", stroke: (dash: "dashed", thickness: 0.65pt))
  arc((7.3, 0.55), start: 180deg, stop: 360deg, radius: (0.45, 0.13), anchor: "origin", stroke: 1pt)

  line((5.0, 2.27), (8.7, 2.27), (9.6, 2.83), (5.9, 2.83), close: true, stroke: 0.9pt)
  line((5.0, 2.27), (5.0, 2.13), (8.7, 2.13), (8.7, 2.27), stroke: 0.9pt)
  line((8.7, 2.13), (9.6, 2.69), (9.6, 2.83), stroke: 0.9pt)
  circle((7.3, 2.55), radius: (0.7, 0.2), stroke: 0.9pt)
  arc((7.3, 2.41), start: 20.5deg, stop: 159.5deg, radius: (0.7, 0.2), anchor: "origin", stroke: 0.75pt)

  line((6.6, 2.62), (6.6, 3.22), stroke: 0.55pt)
  line((8.0, 2.62), (8.0, 3.22), stroke: 0.55pt)
  line((7.1, 3.08), (6.6, 3.08), mark: (end: ">"), stroke: 0.7pt)
  line((7.5, 3.08), (8.0, 3.08), mark: (end: ">"), stroke: 0.7pt)
  content((7.3, 3.08), text(size: 8.5pt)[$d$], anchor: "center")

  line((4.55, 2.41), (6.56, 2.41), stroke: (dash: "dashed", thickness: 0.5pt))
  line((4.55, 1.15), (6.8, 1.15), stroke: (dash: "dashed", thickness: 0.5pt))
  line((4.65, 1.98), (4.65, 2.41), mark: (end: ">"), stroke: 0.7pt)
  line((4.65, 1.58), (4.65, 1.15), mark: (end: ">"), stroke: 0.7pt)
  content((4.65, 1.78), text(size: 8.5pt)[$delta tilde d$], anchor: "center")

  // Punto B nel dettaglio (senza sovrapposizione con l'arco dell'ellisse)
  rect((7.37, 1.07), (7.60, 1.24), fill: white, stroke: none)
  circle((7.3, 1.15), radius: 0.045, fill: black, stroke: none)
  content((7.49, 1.155), text(size: 8.5pt)[$B$], anchor: "center")

  line((6.18, 0.45), (6.78, 0.72), mark: (end: ">"), stroke: 0.7pt)
  content((5.5, 0.38), text(size: 8pt)[traiettorie], anchor: "center")
  content((5.5, 0.12), text(size: 8pt)[parallele], anchor: "center")

  content((8.8, 0.55), text(size: 8pt)[Vena], anchor: "center")
  content((8.8, 0.29), text(size: 8pt)[contracta], anchor: "center")
})

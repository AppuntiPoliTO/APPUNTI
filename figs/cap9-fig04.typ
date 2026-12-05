// Disegno creato con Studio di LocalTypst
#import "@preview/cetz:0.3.4": canvas, draw
// Figura estratta da capitoli/cap9.typ
#import "../template.typ": *

#canvas(length: 1.4cm, {
      import draw: *

      // Superficie curva del corpo (arco centrato in (3.5, -4.6), R = 5.0)
      arc((3.5, -4.6), start: 50deg, stop: 130deg, radius: 5.0, anchor: "origin", fill: c-aux.transparentize(89%), stroke: none)
      arc((3.5, -4.6), start: 50deg, stop: 130deg, radius: 5.0, anchor: "origin", stroke: 1.4pt + black)

      // Coordinata curvilinea s lungo la parete
      arc((3.5, -4.6), start: 125deg, stop: 117deg, radius: 4.78, anchor: "origin", mark: (end: ">", scale: 0.45, fill: c-aux), stroke: 0.65pt + c-aux)
      content((1.16, -0.52), text(size: 7.5pt, fill: c-aux)[$s$], anchor: "north")

      // Bordo dello strato limite delta(s)
      bezier((0.25, 0.18), (3.50, 1.40), (1.15, 0.90), (2.30, 1.38), stroke: (paint: c-aux, thickness: 0.65pt, dash: "densely-dotted"))
      bezier((3.50, 1.40), (6.75, 0.86), (4.65, 1.42), (5.75, 1.15), stroke: (paint: c-aux, thickness: 0.65pt, dash: "densely-dotted"))
      content((0.68, 0.56), text(size: 7pt, fill: c-aux)[$delta(s)$], anchor: "south-east")

      // Linee di corrente del moto esterno
      bezier((0.35, 0.72), (3.50, 1.66), (1.35, 1.35), (2.40, 1.66), mark: (end: ">", scale: 0.45, fill: c-aux), stroke: 0.55pt + c-aux.transparentize(25%))
      bezier((3.50, 1.66), (6.80, 1.22), (4.65, 1.66), (5.80, 1.45), mark: (end: ">", scale: 0.45, fill: c-aux), stroke: 0.55pt + c-aux.transparentize(25%))
      bezier((0.50, 1.15), (3.50, 1.94), (1.45, 1.68), (2.45, 1.94), mark: (end: ">", scale: 0.45, fill: c-aux), stroke: 0.55pt + c-aux.transparentize(25%))
      bezier((3.50, 1.94), (6.70, 1.62), (4.65, 1.94), (5.75, 1.80), mark: (end: ">", scale: 0.45, fill: c-aux), stroke: 0.55pt + c-aux.transparentize(25%))
      content((0.44, 1.15), text(size: 7.5pt, fill: c-aux)[$U_infinity$], anchor: "east")

      // Linea di separazione p_min (U_max)
      line((3.50, 0.40), (3.50, 2.38), stroke: (paint: c-aux, thickness: 0.6pt, dash: "dashed"))
      circle((3.50, 0.40), radius: 0.065, fill: c-forza, stroke: none)
      content((3.50, 0.23), text(size: 7.5pt, fill: c-forza)[*$p_"min" (U_"max")$*], anchor: "north")

      // Profilo 1: gradiente favorevole (strato limite aderente)
      line((1.63, 0.04), (1.22, 1.04), mark: (end: ">", scale: 0.5, fill: c-aux), stroke: 0.7pt + c-aux)
      content((1.16, 1.07), text(size: 7.5pt)[$n$], anchor: "east")

      line((1.57, 0.18), (1.77, 0.26), mark: (end: ">", scale: 0.42, fill: c-vel), stroke: 0.6pt + c-vel)
      line((1.52, 0.31), (1.88, 0.46), mark: (end: ">", scale: 0.42, fill: c-vel), stroke: 0.6pt + c-vel)
      line((1.46, 0.45), (1.95, 0.65), mark: (end: ">", scale: 0.42, fill: c-vel), stroke: 0.6pt + c-vel)
      line((1.41, 0.59), (1.99, 0.82), mark: (end: ">", scale: 0.42, fill: c-vel), stroke: 0.6pt + c-vel)
      line((1.35, 0.72), (1.99, 0.98), mark: (end: ">", scale: 0.42, fill: c-vel), stroke: 0.6pt + c-vel)
      line((1.30, 0.86), (1.97, 1.13), mark: (end: ">", scale: 0.42, fill: c-vel), stroke: 0.6pt + c-vel)
      bezier((1.63, 0.04), (1.95, 1.16), (1.96, 0.51), (2.07, 0.88), stroke: 1.05pt + c-vel)

      // Profilo 2: punto di distacco S (derivata nulla a parete)
      line((4.63, 0.27), (4.91, 1.48), mark: (end: ">", scale: 0.5, fill: c-aux), stroke: 0.7pt + c-aux)
      content((4.95, 1.49), text(size: 7.5pt)[$n$], anchor: "west")

      line((4.71, 0.61), (4.86, 0.58), mark: (end: ">", scale: 0.4, fill: c-vel), stroke: 0.6pt + c-vel)
      line((4.75, 0.78), (5.03, 0.71), mark: (end: ">", scale: 0.42, fill: c-vel), stroke: 0.6pt + c-vel)
      line((4.79, 0.94), (5.21, 0.84), mark: (end: ">", scale: 0.42, fill: c-vel), stroke: 0.6pt + c-vel)
      line((4.82, 1.11), (5.37, 0.99), mark: (end: ">", scale: 0.42, fill: c-vel), stroke: 0.6pt + c-vel)
      line((4.86, 1.28), (5.46, 1.14), mark: (end: ">", scale: 0.42, fill: c-vel), stroke: 0.6pt + c-vel)
      bezier((4.63, 0.27), (5.48, 1.18), (4.71, 0.62), (5.40, 0.83), stroke: 1.05pt + c-vel)

      circle((4.63, 0.27), radius: 0.055, fill: c-norm, stroke: none)
      content((4.63, 0.13), text(size: 7.5pt, fill: c-norm)[*$S$*], anchor: "north")
      content((4.63, -0.18), text(size: 6.5pt, fill: c-norm)[$(partial u / partial n)_0 = 0$], anchor: "north")

      // Linea di corrente di separazione
      bezier((4.63, 0.27), (7.10, 0.44), (5.30, 0.34), (6.20, 0.52), mark: (end: ">", scale: 0.48, fill: c-norm), stroke: (paint: c-norm, thickness: 0.85pt, dash: "dashed"))

      // Profilo 3: inversione del profilo e flusso di ritorno
      line((5.92, -0.23), (6.64, 1.06), mark: (end: ">", scale: 0.5, fill: c-aux), stroke: 0.7pt + c-aux)
      content((6.68, 1.08), text(size: 7.5pt)[$n$], anchor: "west")

      line((5.99, -0.11), (5.82, -0.01), mark: (end: ">", scale: 0.4, fill: c-norm), stroke: 0.6pt + c-norm)
      line((6.05, 0.01), (5.83, 0.14), mark: (end: ">", scale: 0.4, fill: c-norm), stroke: 0.6pt + c-norm)
      line((6.12, 0.13), (5.95, 0.23), mark: (end: ">", scale: 0.4, fill: c-norm), stroke: 0.6pt + c-norm)

      line((6.26, 0.39), (6.46, 0.28), mark: (end: ">", scale: 0.4, fill: c-vel), stroke: 0.6pt + c-vel)
      line((6.35, 0.55), (6.73, 0.35), mark: (end: ">", scale: 0.42, fill: c-vel), stroke: 0.6pt + c-vel)
      line((6.46, 0.74), (6.95, 0.46), mark: (end: ">", scale: 0.42, fill: c-vel), stroke: 0.6pt + c-vel)
      line((6.55, 0.90), (7.09, 0.60), mark: (end: ">", scale: 0.42, fill: c-vel), stroke: 0.6pt + c-vel)

      bezier((5.92, -0.23), (6.19, 0.25), (5.71, 0.10), (5.80, 0.26), stroke: 1.05pt + c-norm)
      bezier((6.19, 0.25), (7.10, 0.62), (6.54, 0.25), (6.97, 0.38), stroke: 1.05pt + c-vel)
      content((7.16, 0.62), text(size: 8pt, fill: c-vel)[$u$], anchor: "west")
      content((5.92, -0.45), text(size: 6.5pt, fill: c-norm)[flusso di ritorno], anchor: "north")

      // Etichette dei gradienti di pressione
      
    })

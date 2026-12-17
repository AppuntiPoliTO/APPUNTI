// Disegno creato con Studio di LocalTypst
#import "@preview/cetz:0.3.4": canvas, draw
// Figura estratta da capitoli/02-statica-dei-fluidi-idrostatica.typ (riga 562) con LocalTypst
#import "../../template.typ": *

#canvas(length: 0.7cm, {
  import draw: *

  // Riempimento leggero del diagramma delle pressioni
  line((3, 1), (6, 4), (5.2, 4.8), (1.0, 3.0), close: true, fill: c-riemp, stroke: none)

  // Pelo libero e linee di riferimento orizzontali
  line((0.2, 6), (10.6, 6), stroke: (paint: c-geo, thickness: 0.75pt))
  line((1.82, 6.24), (2.18, 6.24), (2.0, 6.0), close: true, stroke: 0.6pt + c-geo)
  line((1.80, 5.88), (2.20, 5.88), stroke: 0.5pt + c-geo)
  line((1.90, 5.76), (2.10, 5.76), stroke: 0.5pt + c-geo)

  line((6, 4), (10.6, 4), stroke: (paint: c-aux, dash: "dashed", thickness: 0.6pt))
  line((0.2, 1), (3, 1), stroke: (paint: c-aux, dash: "dashed", thickness: 0.6pt))

  // Linee di riferimento perpendicolari per xG e xC
  line((8, 6), (9.85, 4.15), stroke: 0.5pt + c-aux)
  line((4.5, 2.5), (5.55, 1.45), stroke: 0.5pt + c-aux)
  line((4.0, 2.0), (5.85, 0.15), stroke: 0.5pt + c-aux)

  // Distribuzione di pressione (frecce leggere perpendicolari alla piastra)
  line((1.7, 3.3), (3.5, 1.5), mark: (end: "stealth", scale: 0.55, fill: c-forza.lighten(35%)), stroke: 0.5pt + c-forza.lighten(35%))
  line((3.1, 3.9), (4.5, 2.5), mark: (end: "stealth", scale: 0.55, fill: c-forza.lighten(35%)), stroke: 0.5pt + c-forza.lighten(35%))
  line((3.8, 4.2), (5.0, 3.0), mark: (end: "stealth", scale: 0.55, fill: c-forza.lighten(35%)), stroke: 0.5pt + c-forza.lighten(35%))
  line((4.5, 4.5), (5.5, 3.5), mark: (end: "stealth", scale: 0.55, fill: c-forza.lighten(35%)), stroke: 0.5pt + c-forza.lighten(35%))

  // Contorno del trapezio delle pressioni
  line((1.0, 3.0), (3, 1), mark: (end: "stealth", scale: 0.65, fill: c-forza), stroke: 1pt + c-forza)
  line((5.2, 4.8), (6, 4), mark: (end: "stealth", scale: 0.65, fill: c-forza), stroke: 1pt + c-forza)
  line((1.0, 3.0), (5.2, 4.8), stroke: 1pt + c-forza)

  // Piano inclinato e piastra immersa evidenziata
  line((1.5, -0.5), (8.6, 6.6), stroke: 0.8pt + c-geo)
  line((3, 1), (6, 4), stroke: (paint: c-geo, thickness: 2.4pt, cap: "round"))

  // Vettore Spinta risultante S
  line((1.8, 4.2), (4.0, 2.0), mark: (end: "stealth", scale: 0.9, fill: c-forza), stroke: (paint: c-forza, thickness: 1.8pt))

  // Punti notevoli
  circle((8, 6), radius: 0.08, fill: c-geo, stroke: none)
  circle((4.5, 2.5), radius: 0.08, fill: c-geo, stroke: none)
  circle((4.0, 2.0), radius: 0.08, fill: c-geo, stroke: none)

  // Linee di quota verticali (h1, h2)
  line((10.3, 6), (10.3, 4), mark: (start: "stealth", end: "stealth", scale: 0.75, fill: c-geo), stroke: 0.6pt + c-geo)
  line((0.45, 6), (0.45, 1), mark: (start: "stealth", end: "stealth", scale: 0.75, fill: c-geo), stroke: 0.6pt + c-geo)

  // Linee di quota parallele (xG, xC)
  line((8.9, 5.1), (5.4, 1.6), mark: (start: "stealth", end: "stealth", scale: 0.75, fill: c-geo), stroke: 0.6pt + c-geo)
  line((9.7, 4.3), (5.7, 0.3), mark: (start: "stealth", end: "stealth", scale: 0.75, fill: c-geo), stroke: 0.6pt + c-geo)

  // Angolo alpha
  arc((8, 6), start: 180deg, stop: 225deg, radius: 1.35, anchor: "origin", stroke: 0.6pt + c-geo)

  // Etichette di testo
  content((7.95, 6.45), [$O$])
  content((10.8, 5.0), [$h_1$])
  content((-0.05, 3.5), [$h_2$])
  content((6.05, 4.85), text(c-forza)[$h_1 gamma$])
  content((1.55, 1.65), text(c-forza)[$h_2 gamma$])
  content((2.25, 4.3), text(c-forza)[$arrow(S)$])
  content((4.95, 2.55), [$G$])
  content((4.12, 1.48), [$C$])
  content((6.75, 2.95), box(fill: white, inset: 2pt)[$x_G$])
  content((7.7, 2.3), box(fill: white, inset: 2pt)[$x_C$])
  content((6.35, 5.55), [$alpha$])
})

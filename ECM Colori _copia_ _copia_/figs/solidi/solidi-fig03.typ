// Disegno creato con Studio di LocalTypst
#import "@preview/cetz:0.3.4": canvas, draw
// Figura estratta da solidi.typ (riga 146) con LocalTypst

#canvas(length: 1cm, {
import draw: *

// Assi di simmetria
line((0, -2.2), (0, 2.2), stroke: (dash: "dash-dotted", thickness: 0.6pt))
line((-2.2, 0), (2.2, 0), stroke: (dash: "dash-dotted", thickness: 0.6pt))

// Faccia frontale
circle((0, 0), radius: 1.4, stroke: 1pt)
circle((0, 0), radius: 1.8, stroke: 1pt)

// Corpo del cilindro (linee tangenti)
line((-0.632, 1.685), (3.368, 3.185), stroke: 1pt)
line((0.632, -1.685), (4.632, -0.185), stroke: 1pt)

// Faccia posteriore (arco visibile tra i punti di tangenza)
arc((4.0, 1.5), start: -69.44deg, stop: 110.56deg, radius: 1.8, anchor: "origin", stroke: 1pt)

// Frecce pressione interna p_i
line((0.657, 0.176), (1.333, 0.357), mark: (end: ">", fill: black, scale: 0.8), stroke: 1pt)
line((0.481, 0.481), (0.976, 0.976), mark: (end: ">", fill: black, scale: 0.8), stroke: 1pt)
line((0.176, 0.657), (0.357, 1.333), mark: (end: ">", fill: black, scale: 0.8), stroke: 1pt)
line((-0.176, 0.657), (-0.357, 1.333), mark: (end: ">", fill: black, scale: 0.8), stroke: 1pt)
line((-0.481, 0.481), (-0.976, 0.976), mark: (end: ">", fill: black, scale: 0.8), stroke: 1pt)
line((-0.657, 0.176), (-1.333, 0.357), mark: (end: ">", fill: black, scale: 0.8), stroke: 1pt)
line((-0.657, -0.176), (-1.333, -0.357), mark: (end: ">", fill: black, scale: 0.8), stroke: 1pt)
line((-0.481, -0.481), (-0.976, -0.976), mark: (end: ">", fill: black, scale: 0.8), stroke: 1pt)
line((-0.176, -0.657), (-0.357, -1.333), mark: (end: ">", fill: black, scale: 0.8), stroke: 1pt)
line((0.176, -0.657), (0.357, -1.333), mark: (end: ">", fill: black, scale: 0.8), stroke: 1pt)
line((0.481, -0.481), (0.976, -0.976), mark: (end: ">", fill: black, scale: 0.8), stroke: 1pt)
line((0.657, -0.176), (1.333, -0.357), mark: (end: ">", fill: black, scale: 0.8), stroke: 1pt)

// Quota D_i (da 120 a 300 gradi, libera dalle frecce)
line((-0.700, 1.212), (0.700, -1.212), mark: (start: ">", end: ">", fill: black), stroke: 0.6pt)

// Quota L (lunghezza cilindro)
line((0.702, -1.872), (1.158, -3.089), stroke: 0.6pt)
line((4.702, -0.372), (5.158, -1.589), stroke: 0.6pt)
line((1.053, -2.808), (5.053, -1.308), mark: (start: ">", end: ">", fill: black), stroke: 0.6pt)

// Etichette
content((-0.36, -0.26), [$p_i$])
content((0.26, 0.26), [$D_i$])
content((2.18, 1.26), [$s$])
content((3.2, -2.4), [$L$])
})

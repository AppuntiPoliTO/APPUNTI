// Disegno creato con Studio di LocalTypst
#import "@preview/cetz:0.3.4": canvas, draw
// Figura estratta da solidi.typ (riga 549) con LocalTypst

#canvas(length: 0.8cm, {
import draw: *

// Blocco ad anello (bordi spessi, nero)
arc((0,0), start: 75deg, stop: 105deg, radius: 7.0, anchor: "origin", stroke: 2pt + black)
arc((0,0), start: 75deg, stop: 105deg, radius: 4.0, anchor: "origin", stroke: 2pt + black)
line((1.035, 3.864), (1.812, 6.761), stroke: 2pt + black)
line((-1.035, 3.864), (-1.812, 6.761), stroke: 2pt + black)

// Lati convergenti inferiori
line((0,0), (1.035, 3.864), stroke: 1.5pt + black)
line((0,0), (-1.035, 3.864), stroke: 1.5pt + black)

// Assi (tratteggiati)
line((0, -0), (0, 7.8), stroke: (dash: "dash-dotted", thickness: 1.2pt, paint: black))
line((-3.6, 5.2), (3.6, 5.2), stroke: (dash: "dashed", thickness: 1.2pt, paint: black))

// Vettori Forza
line((1.393, 5.2), (3.808, 4.553), mark: (end: ">", fill: black), stroke: 1.5pt + black)
line((-1.393, 5.2), (-3.808, 4.553), mark: (end: ">", fill: black), stroke: 1.5pt + black)

// Archetti angolari d(theta)/2
arc((0,0), start: 75deg, stop: 90deg, radius: 2.2, anchor: "origin", stroke: 1pt + black)
arc((0,0), start: 90deg, stop: 105deg, radius: 2.2, anchor: "origin", stroke: 1pt + black)

// Quota angolare esterna destra
arc((1.393, 5.2), start: 345deg, stop: 360deg, radius: 2.0, anchor: "origin", mark: (start: ">", fill: black, scale: 0.6), stroke: 1pt + black)

// Etichette (Testo puro Typst, nessun tag illegale o plugin LaTeX)
content((0.40, 2.80), text(fill: black)[$ (dif theta) / 2 $])
content((-0.40, 2.80), text(fill: black)[$ (dif theta) / 2 $])

content((3.35, 5.75), text(fill: black)[$ (dif theta) / 2 $])

content((2.8, 3.8), text(fill: black)[$ sigma_c dot dif r dot b $])
content((-2.8, 3.8), text(fill: black)[$ sigma_c dot dif r dot b $])

})

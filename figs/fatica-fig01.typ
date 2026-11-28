// Disegno creato con Studio di LocalTypst
#import "@preview/cetz:0.3.4": canvas, draw
#canvas(length: 0.6cm, {
  import draw: *

  line((-0.15, 0), (8.2, 0), stroke: 1.1pt, mark: (end: "stealth", fill: black, scale: 0.7))
  line((0, -0.1), (0, 4.3), stroke: 1.1pt, mark: (end: "stealth", fill: black, scale: 0.7))

  content((-0.25, 3.95), text(size: 8.5pt)[$sigma_a$], anchor: "east")
  content((-0.18, 2.75), text(size: 8.5pt)[$sigma_(D - 1)$], anchor: "east")
  content((6.5, -0.25), text(size: 8.5pt)[$R_m$], anchor: "north")
  content((7.5, -0.25), text(size: 8.5pt)[$sigma_m$], anchor: "north")

  line((0, 2.8), (6.5, 0), stroke: 2.2pt)

  circle((0.04, 2.8), radius: 0.075, fill: black, stroke: none)
  circle((6.5, 0.02), radius: 0.08, fill: black, stroke: none)

  rect((0.71, 2.66), (0.83, 2.76), fill: black, stroke: none)
  circle((1.62, 2.60), radius: 0.065, fill: black, stroke: none)
  rect((1.92, 2.38), (2.04, 2.48), fill: black, stroke: none)
  circle((2.53, 2.47), radius: 0.068, fill: black, stroke: none)
  rect((2.94, 2.18), (3.06, 2.32), fill: black, stroke: none)
  circle((3.73, 2.20), radius: 0.082, fill: black, stroke: none)
  circle((4.33, 1.80), radius: 0.075, fill: black, stroke: none)
  circle((4.95, 1.40), radius: 0.075, fill: black, stroke: none)
  circle((5.69, 1.22), radius: 0.075, fill: black, stroke: none)
  circle((6.24, 0.52), radius: 0.08, fill: black, stroke: none)

  content((2.0, 3.85), text(size: 8.5pt)[punti sperimentali], anchor: "center")
  line((1.72, 3.60), (0.93, 2.81), stroke: 1.0pt, mark: (end: "stealth", fill: black, scale: 0.65))
  line((2.22, 3.60), (3.0, 2.34), stroke: 1.0pt, mark: (end: "stealth", fill: black, scale: 0.65))

  content((5.1, 2.98), text(size: 8.5pt)[retta di Goodman ($sigma_D$)], anchor: "center")
  line((4.85, 2.82), (3.54, 1.51), stroke: 1.0pt, mark: (end: "stealth", fill: black, scale: 0.65))

  content((9.85, 3.35), text(size: 8.5pt)[$N = "costante"$], anchor: "center")

  
  content((10.0, 1.5), text(size: 8.5pt)[$N = 2 dot 10^6$ per acciaio], anchor: "center")
})

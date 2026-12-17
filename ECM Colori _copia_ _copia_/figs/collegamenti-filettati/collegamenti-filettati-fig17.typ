// Disegno creato con Studio di LocalTypst
#import "@preview/cetz:0.3.4": canvas, draw
// Figura estratta da collegamenti filettati.typ (riga 890) con LocalTypst

#canvas(length: 1cm, {
  import draw: *
  line((0.18, 1.0), (0.75, 1.0), (0.75, -1.0), (0.18, -1.0), stroke: 1.1pt)
  line((0.06, 0.50), (0.75, 0.50), stroke: 0.85pt)
  line((0.06, -0.50), (0.75, -0.50), stroke: 0.85pt)
  bezier((0.18, 1.0), (0.06, 0.50), (0.02, 1.0), (0.00, 0.72), stroke: 1.1pt)
  bezier((0.06, 0.50), (0.06, -0.50), (-0.02, 0.25), (-0.02, -0.25), stroke: 1.1pt)
  bezier((0.06, -0.50), (0.18, -1.0), (0.00, -0.72), (0.02, -1.0), stroke: 1.1pt)

  line((0.75, 0.45), (1.35, 0.45), (1.35, -0.45), (0.75, -0.45), stroke: 1.1pt)
  bezier((1.35, 0.45), (1.65, 0.25), (1.42, 0.28), (1.50, 0.25), stroke: 1.1pt)
  bezier((1.35, -0.45), (1.65, -0.25), (1.42, -0.28), (1.50, -0.25), stroke: 1.1pt)

  line((1.65, 0.25), (4.75, 0.25), stroke: 1.1pt)
  line((1.65, -0.25), (4.75, -0.25), stroke: 1.1pt)

  bezier((4.75, 0.25), (5.05, 0.45), (4.90, 0.25), (4.98, 0.28), stroke: 1.1pt)
  bezier((4.75, -0.25), (5.05, -0.45), (4.90, -0.25), (4.98, -0.28), stroke: 1.1pt)
  line((5.05, 0.45), (5.05, -0.45), stroke: 1.1pt)

  line((5.05, 0.45), (6.65, 0.45), stroke: 1.1pt)
  line((5.05, -0.45), (6.65, -0.45), stroke: 1.1pt)
  line((5.05, 0.37), (6.65, 0.37), stroke: 0.6pt)
  line((5.05, -0.37), (6.65, -0.37), stroke: 0.6pt)

  line((6.78, 1.0), (7.27, 1.0), stroke: 1.1pt)
  line((6.78, -1.0), (7.27, -1.0), stroke: 1.1pt)
  line((6.70, 0.50), (7.35, 0.50), stroke: 0.85pt)
  line((6.70, -0.50), (7.35, -0.50), stroke: 0.85pt)
  bezier((6.78, 1.0), (6.70, 0.50), (6.66, 1.0), (6.65, 0.72), stroke: 1.1pt)
  bezier((6.70, 0.50), (6.70, -0.50), (6.63, 0.25), (6.63, -0.25), stroke: 1.1pt)
  bezier((6.70, -0.50), (6.78, -1.0), (6.65, -0.72), (6.66, -1.0), stroke: 1.1pt)
  bezier((7.27, 1.0), (7.35, 0.50), (7.39, 1.0), (7.40, 0.72), stroke: 1.1pt)
  bezier((7.35, 0.50), (7.35, -0.50), (7.42, 0.25), (7.42, -0.25), stroke: 1.1pt)
  bezier((7.35, -0.50), (7.27, -1.0), (7.40, -0.72), (7.39, -1.0), stroke: 1.1pt)

  line((7.40, 0.45), (8.15, 0.45), (8.30, 0.32), (8.30, -0.32), (8.15, -0.45), (7.40, -0.45), stroke: 1.1pt)
  line((8.15, 0.45), (8.15, -0.45), stroke: 0.7pt)
  line((7.40, 0.37), (8.15, 0.37), stroke: 0.6pt)
  line((7.40, -0.37), (8.15, -0.37), stroke: 0.6pt)

  line((-0.30, 0), (8.60, 0), stroke: (dash: "dash-dotted", thickness: 0.6pt))

  line((0.75, -1.05), (0.75, -2.35), stroke: 0.55pt)
  line((1.35, -0.50), (1.35, -1.60), stroke: 0.55pt)
  line((5.05, -0.50), (5.05, -1.60), stroke: 0.55pt)
  line((6.65, -0.50), (6.65, -2.35), stroke: 0.55pt)

  line((0.05, -1.40), (0.75, -1.40), mark: (end: ">", fill: black), stroke: 0.65pt)
  line((1.35, -1.40), (5.05, -1.40), mark: (start: ">", end: ">", fill: black), stroke: 0.65pt)
  line((5.05, -1.40), (6.65, -1.40), mark: (start: ">", end: ">", fill: black), stroke: 0.65pt)
  line((0.75, -2.15), (6.65, -2.15), mark: (start: ">", end: ">", fill: black), stroke: 0.65pt)

  content((0.4, -1.35), text(size: 8.5pt)[$l_1, A_1$], anchor: "south-east")
  content((3.20, -1.30), text(size: 8.5pt)[$l_2, A_2$], anchor: "south")
  content((5.85, -1.30), text(size: 8.5pt)[$l_3, A_3$], anchor: "south")
  content((3.70, -2.05), text(size: 9pt)[$L_p$], anchor: "south")
})

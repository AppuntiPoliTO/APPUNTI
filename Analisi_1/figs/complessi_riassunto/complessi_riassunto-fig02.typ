// Figura estratta da complessi_riassunto.typ (riga 78) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1.28cm, {
  import cetz.draw: *
  line((-0.5, 0), (4.2, 0), mark: (end: "stealth", fill: c-geo), stroke: 0.75pt + c-geo)
  line((0, -0.5), (0, 3.4), mark: (end: "stealth", fill: c-geo), stroke: 0.75pt + c-geo)
  content((4.15, -0.35), text(size: 8.5pt)[$Re$])
  content((-0.48, 3.32), text(size: 8.5pt)[$Im$])
  let z = (2.1, 0.8)
  let w = (1.3, 1.9)
  let s = (3.4, 2.7)
  line((0, 0), z, mark: (end: "stealth", fill: c-norm), stroke: 1.1pt + c-norm)
  line((0, 0), w, mark: (end: "stealth", fill: c-forza), stroke: 1.1pt + c-forza)
  line((0, 0), s, mark: (end: "stealth", fill: c-vel), stroke: 1.35pt + c-vel)
  line(z, s, stroke: (dash: "dashed", paint: c-aux, thickness: 0.65pt))
  line(w, s, stroke: (dash: "dashed", paint: c-aux, thickness: 0.65pt))
  content((2.35, 0.55), text(size: 9pt, fill: c-norm)[$z$])
  content((1.0, 2.08), text(size: 9pt, fill: c-forza)[$w$])
  content((3.45, 3.05), text(size: 9pt, fill: c-vel)[$z + w$])
})

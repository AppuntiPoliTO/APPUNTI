// Figura estratta da complessi_riassunto.typ (riga 46) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1.32cm, {
  import cetz.draw: *
  line((-0.6, 0), (3.6, 0), mark: (end: "stealth", fill: c-geo), stroke: 0.75pt + c-geo)
  line((0, -0.6), (0, 2.8), mark: (end: "stealth", fill: c-geo), stroke: 0.75pt + c-geo)
  content((3.72, -0.35), text(size: 9pt)[$Re z$])
  content((-0.55, 2.75), text(size: 9pt)[$Im z$])
  let a = 2.4
  let b = 1.8
  line((0, 0), (a, b), stroke: 1.35pt + c-norm)
  line((a, 0), (a, b), stroke: (dash: "dashed", paint: c-aux, thickness: 0.65pt))
  line((0, b), (a, b), stroke: (dash: "dashed", paint: c-aux, thickness: 0.65pt))
  circle((a, b), radius: 0.08, fill: c-norm, stroke: c-norm)
  content((a, -0.35), text(size: 9pt)[$a$])
  content((-0.35, b), text(size: 9pt)[$b$])
  content((a + 0.35, b + 0.35), text(size: 9.5pt, fill: c-norm)[$z = a + i b$])
})

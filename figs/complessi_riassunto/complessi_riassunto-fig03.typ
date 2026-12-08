// Figura estratta da complessi_riassunto.typ (riga 122) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1.28cm, {
  import cetz.draw: *
  line((-0.7, 0), (3.2, 0), mark: (end: "stealth", fill: c-geo), stroke: 0.75pt + c-geo)
  line((0, -2.2), (0, 2.2), mark: (end: "stealth", fill: c-geo), stroke: 0.75pt + c-geo)
  content((3.25, -0.32), text(size: 8.5pt)[$Re$])
  content((-0.48, 2.18), text(size: 8.5pt)[$Im$])
  let a = 2.1
  let b = 1.5
  line((0, 0), (a, b), stroke: 1.35pt + c-norm)
  line((0, 0), (a, -b), stroke: 1.2pt + c-vel)
  line((a, -b), (a, b), stroke: (dash: "dashed", paint: c-aux, thickness: 0.65pt))
  circle((a, b), radius: 0.075, fill: c-norm, stroke: c-norm)
  circle((a, -b), radius: 0.075, fill: c-vel, stroke: c-vel)
  content((a + 0.38, b + 0.28), text(size: 9pt, fill: c-norm)[$z = a + i b$])
  content((a + 0.38, -b - 0.32), text(size: 9pt, fill: c-vel)[$overline(z) = a - i b$])
  content((0.88, 1.1), text(size: 9pt, fill: c-norm)[$|z|$])
  content((-0.32, b), text(size: 8.5pt)[$b$])
  content((-0.38, -b), text(size: 8.5pt)[$-b$])
})

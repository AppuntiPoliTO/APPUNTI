// Figura estratta da complessi_riassunto.typ (riga 381) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1.22cm, {
  import cetz.draw: *
  line((-2.0, 0), (2.1, 0), mark: (end: "stealth", fill: c-geo), stroke: 0.7pt + c-geo)
  line((0, -2.0), (0, 2.1), mark: (end: "stealth", fill: c-geo), stroke: 0.7pt + c-geo)
  circle((0, 0), radius: 1.45, stroke: (dash: "dashed", paint: c-aux, thickness: 0.65pt))
  let r = 1.45
  let pts = (0deg, 120deg, 240deg).map(a => (r * calc.cos(a), r * calc.sin(a)))
  line(pts.at(0), pts.at(1), pts.at(2), close: true, stroke: 1.2pt + c-forza)
  for p in pts {
    circle(p, radius: 0.07, fill: c-forza, stroke: c-forza)
  }
  content((pts.at(0).at(0) + 0.42, -0.32), text(size: 9pt)[$z_0 = 2$])
  content((pts.at(1).at(0) - 0.25, pts.at(1).at(1) + 0.25), text(size: 9pt)[$z_1$])
  content((pts.at(2).at(0) - 0.25, pts.at(2).at(1) - 0.25), text(size: 9pt)[$z_2$])
})

// Figura estratta da complessi_riassunto.typ (riga 357) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1.22cm, {
  import cetz.draw: *
  line((-2.0, 0), (2.1, 0), mark: (end: "stealth", fill: c-geo), stroke: 0.7pt + c-geo)
  line((0, -2.0), (0, 2.1), mark: (end: "stealth", fill: c-geo), stroke: 0.7pt + c-geo)
  circle((0, 0), radius: 1.45, stroke: (dash: "dashed", paint: c-aux, thickness: 0.65pt))
  let r = 1.45
  let pts = (22.5deg, 112.5deg, 202.5deg, 292.5deg).map(a => (r * calc.cos(a), r * calc.sin(a)))
  line(pts.at(0), pts.at(1), pts.at(2), pts.at(3), close: true, stroke: 1.2pt + c-norm)
  for p in pts {
    circle(p, radius: 0.07, fill: c-norm, stroke: c-norm)
  }
  arc((0.46, 0), start: 0deg, stop: 22.5deg, radius: 0.46, stroke: 0.85pt + c-vel)
  content((0.76, 0.16), box(fill: white, inset: 0.8pt, text(size: 8.5pt, fill: c-vel)[$pi slash 8$]))
  content((pts.at(0).at(0) + 0.3, pts.at(0).at(1) + 0.16), text(size: 9pt)[$z_0$])
  content((pts.at(1).at(0) - 0.25, pts.at(1).at(1) + 0.25), text(size: 9pt)[$z_1$])
  content((pts.at(2).at(0) - 0.3, pts.at(2).at(1) - 0.16), text(size: 9pt)[$z_2$])
  content((pts.at(3).at(0) + 0.25, pts.at(3).at(1) - 0.25), text(size: 9pt)[$z_3$])
})

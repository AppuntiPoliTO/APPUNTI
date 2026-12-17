// Figura estratta da complessi_riassunto.typ (riga 243) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1.32cm, {
  import cetz.draw: *
  line((-2.3, 0), (2.4, 0), mark: (end: "stealth", fill: c-geo), stroke: 0.75pt + c-geo)
  line((0, -2.0), (0, 2.35), mark: (end: "stealth", fill: c-geo), stroke: 0.75pt + c-geo)
  content((2.58, -0.25), text(size: 8.5pt)[$Re$])
  content((0.32, 2.30), text(size: 8.5pt)[$Im$])
  circle((0, 0), radius: 0.9, stroke: (dash: "dashed", paint: luma(180), thickness: 0.55pt))
  circle((0, 0), radius: 1.4, stroke: (dash: "dashed", paint: luma(180), thickness: 0.55pt))
  circle((0, 0), radius: 2.0, stroke: (dash: "dashed", paint: c-aux, thickness: 0.65pt))
  let pz = (0.9 * calc.cos(25deg), 0.9 * calc.sin(25deg))
  let pw = (1.4 * calc.cos(75deg), 1.4 * calc.sin(75deg))
  let pzw = (2.0 * calc.cos(100deg), 2.0 * calc.sin(100deg))
  line((0, 0), pz, stroke: 1.15pt + c-norm)
  line((0, 0), pw, stroke: 1.15pt + c-forza)
  line((0, 0), pzw, stroke: 1.35pt + c-vel)
  circle(pz, radius: 0.065, fill: c-norm, stroke: c-norm)
  circle(pw, radius: 0.065, fill: c-forza, stroke: c-forza)
  circle(pzw, radius: 0.065, fill: c-vel, stroke: c-vel)
  content((pz.at(0) + 0.26, pz.at(1) + 0.12), text(size: 9pt, fill: c-norm)[$z$])
  content((pw.at(0) + 0.25, pw.at(1) + 0.18), text(size: 9pt, fill: c-forza)[$w$])
  content((pzw.at(0) - 0.55, pzw.at(1) + 0.12), text(size: 9pt, fill: c-vel)[$z dot w$])
  content((1.95, -1.6), box(fill: white, inset: 1.5pt, text(size: 8.5pt)[$|z dot w| = |z| dot |w|$]))
})

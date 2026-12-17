// Figura estratta da complessi_riassunto.typ (riga 192) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1.28cm, {
  import cetz.draw: *
  line((-2.2, 0), (2.4, 0), mark: (end: "stealth", fill: c-geo), stroke: 0.75pt + c-geo)
  line((0, -2.2), (0, 2.3), mark: (end: "stealth", fill: c-geo), stroke: 0.75pt + c-geo)
  content((2.48, -0.32), text(size: 8.5pt)[$Re z$])
  content((-0.58, 2.22), text(size: 8.5pt)[$Im z$])
  circle((0, 0), radius: 1.75, stroke: (dash: "dashed", paint: c-aux, thickness: 0.75pt))
  let ang = 38deg
  let px = 1.75 * calc.cos(ang)
  let py = 1.75 * calc.sin(ang)
  line((0, 0), (px, py), stroke: 1.35pt + c-norm)
  arc((0.6, 0), start: 0deg, stop: ang, radius: 0.6, stroke: 0.9pt + c-vel)
  circle((px, py), radius: 0.075, fill: c-norm, stroke: c-norm)
  content((0.85, 0.28), text(size: 9pt, fill: c-vel)[$theta$])
  content((0.6, 0.9), text(size: 9pt, fill: c-norm)[$rho$])
  content((px + 0.24, py + 0.28), text(size: 9.5pt, fill: c-norm)[$z$])
})

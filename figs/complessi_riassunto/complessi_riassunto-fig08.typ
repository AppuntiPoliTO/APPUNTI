// Figura estratta da complessi_riassunto.typ (riga 380) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 0.85cm, {
  import cetz.draw: *
  let r1 = 0.85
  let r2 = 1.70
  merge-path(fill: c-fluido, stroke: 1.25pt + c-norm, {
    line((r1, 0), (r2, 0))
    arc((r2, 0), start: 0deg, stop: 90deg, radius: r2)
    line((0, r2), (0, r1))
    arc((0, r1), start: 90deg, stop: 0deg, radius: r1)
  })
  line((-0.55, 0), (2.25, 0), stroke: 0.7pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.65))
  line((0, -0.55), (0, 2.25), stroke: 0.7pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.65))
  content((2.35, -0.22), text(size: 7.5pt)[$Re z$])
  content((0.35, 2.22), text(size: 7.5pt)[$Im z$])
  content((r1, -0.24), text(size: 7pt)[$1$])
  content((r2, -0.24), text(size: 7pt)[$2$])
  content((0.95, 0.95), text(size: 7.5pt, weight: "bold", fill: c-norm)[$S$])

  line((2.75, 0.75), (4.15, 0.75), stroke: 1.1pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.8))
  content((3.45, 1.1), text(size: 8.5pt, weight: "bold")[$w = z^3$])

  let cx = 6.4
  let cy = 0.45
  let w1 = 0.45
  let w2 = 1.65
  merge-path(fill: c-fluido, stroke: 1.25pt + c-vel, {
    line((cx + w1, cy), (cx + w2, cy))
    arc((cx + w2, cy), start: 0deg, stop: 270deg, radius: w2)
    line((cx, cy - w2), (cx, cy - w1))
    arc((cx, cy - w1), start: 270deg, stop: 0deg, radius: w1)
  })
  line((cx - 2.0, cy), (cx + 2.15, cy), stroke: 0.7pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.65))
  line((cx, cy - 2.0), (cx, cy + 2.1), stroke: 0.7pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.65))
  content((cx + 2.28, cy - 0.22), text(size: 7.5pt)[$Re w$])
  content((cx + 0.42, cy + 2.05), text(size: 7.5pt)[$Im w$])
  content((cx + w1 + 0.08, cy - 0.24), text(size: 7pt)[$1$])
  content((cx + w2 + 0.08, cy - 0.24), text(size: 7pt)[$8$])
  content((cx - 0.85, cy + 0.75), text(size: 7.5pt, weight: "bold", fill: c-vel)[$w(S)$])
})

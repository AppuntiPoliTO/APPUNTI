// Figura estratta da limiti_riassunto.typ (riga 472) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 2.2cm, {
  import cetz.draw: *
  let ang = 44deg
  let cx = calc.cos(ang)
  let sy = calc.sin(ang)
  let ty = calc.tan(ang)

  line((0, 0), (1, 0), (1, ty), close: true, fill: rgb("#f1f5f9"), stroke: none)
  arc((1, 0), start: 0deg, stop: ang, radius: 1, mode: "PIE", fill: c-fluido, stroke: none)
  line((0, 0), (1, 0), (cx, sy), close: true, fill: rgb("#b8d4f2"), stroke: none)

  line((-0.25, 0), (1.38, 0), stroke: 0.75pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.7))
  line((0, -0.22), (0, 1.25), stroke: 0.75pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.7))
  content((1.45, 0), text(size: 8.5pt)[$x$])
  content((0, 1.33), text(size: 8.5pt)[$y$])

  arc((1, 0), start: 0deg, stop: 90deg, radius: 1, stroke: 1.0pt + c-norm)
  arc((1, 0), start: 0deg, stop: ang, radius: 1, stroke: 1.9pt + c-norm)

  line((0, 0), (1, ty), stroke: 0.85pt + c-geo)
  line((1, 0), (cx, sy), stroke: 1.0pt + c-norm)

  line((cx - 0.06, 0), (cx - 0.06, 0.06), (cx, 0.06), stroke: 0.55pt + c-forza)
  line((cx, 0), (cx, sy), stroke: (paint: c-forza, dash: "dashed", thickness: 1.35pt))
  line((1, 0), (1, ty), stroke: 1.5pt + c-vel)

  arc((0.26, 0), start: 0deg, stop: ang, radius: 0.26, stroke: 0.75pt + c-geo)
  content((0.35, 0.14), text(size: 8pt)[$x$])

  for pt in ((0, 0), (1, 0), (cx, sy), (cx, 0), (1, ty)) {
    circle(pt, radius: 0.025, fill: c-geo, stroke: none)
  }

  content((-0.11, -0.11), text(size: 8pt)[$O$])
  content((cx - 0.05, -0.11), text(size: 8pt)[$H$])
  content((1.09, -0.11), text(size: 8pt)[$A(1,0)$])
  content((cx - 0.07, sy + 0.10), text(size: 8pt)[$P$])
  content((1.09, ty + 0.06), text(size: 8pt)[$T$])

  content((cx - 0.16, sy * 0.45), text(size: 8pt, fill: c-forza)[$sin x$])
  content((1.19, ty * 0.50), text(size: 8pt, fill: c-vel)[$tan x$])
  content((0.96, 0.61), text(size: 8pt, fill: c-norm)[$x$])
})

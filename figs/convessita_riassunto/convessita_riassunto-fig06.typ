// Figura estratta da convessita_riassunto.typ (riga 297) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1.2cm, {
  import cetz.draw: *
  let sy = 2.4

  line((-4.4, 0), (4.6, 0), stroke: 0.75pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.7))
  line((0, -1.65), (0, 1.75), stroke: 0.75pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.7))
  content((4.75, -0.15), text(size: 8.5pt)[$x$])
  content((0.18, 1.78), text(size: 8.5pt)[$y$])

  line((-0.65, -0.65 * sy), (0.65, 0.65 * sy), stroke: (paint: c-vel, dash: "dashed", thickness: 0.85pt))
  content((-0.48, -1.35), text(size: 7.5pt, fill: c-vel)[$y = x$])

  let pts = range(0, 161).map(i => { let x = -4.2 + i * 8.4 / 160; (x, sy * x / (1 + x * x)) })
  line(..pts, stroke: 1.5pt + c-norm)

  let r3 = calc.sqrt(3)
  let f3 = r3 / 4
  for (xv, yv, col) in ((-r3, -f3, c-forza), (-1, -0.5, c-vel), (0, 0, c-forza), (1, 0.5, c-vel), (r3, f3, c-forza)) {
    if xv != 0 {
      line((xv, 0), (xv, sy * yv), stroke: (paint: c-aux, dash: "dotted", thickness: 0.65pt))
    }
    circle((xv, sy * yv), radius: 0.06, fill: col, stroke: none)
  }

  content((1, -0.22), text(size: 7.5pt)[$1$])
  content((-1, 0.22), text(size: 7.5pt)[$-1$])
  content((r3, -0.24), text(size: 7.5pt, fill: c-forza)[$sqrt(3)$])
  content((-r3, 0.24), text(size: 7.5pt, fill: c-forza)[$-sqrt(3)$])

  content((1.25, sy * 0.5 + 0.26), text(size: 7.5pt, fill: c-vel)[$"Max" (1, 1/2)$])
  content((-1.62, -sy * 0.5 - 0.25), text(size: 7.5pt, fill: c-vel)[$"Min" (-1, -1/2)$])
  content((r3 + 0.62, sy * f3 + 0.16), text(size: 7pt, fill: c-forza)[flesso])
  content((-r3 - 0.62, -sy * f3 - 0.18), text(size: 7pt, fill: c-forza)[flesso])
})

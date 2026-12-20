#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  // Assi
  line((-0.3, 0), (8.6, 0), stroke: 0.75pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.75))
  line((0, -0.2), (0, 2.0), stroke: 0.75pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.75))
  content((8.85, -0.1), text(size: 8.5pt)[$x$])
  content((0.25, 1.98), text(size: 8.5pt)[$y$])

  // Livello y = 1 (altezza costante dei picchi)
  line((0, 1.45), (8.2, 1.45), stroke: (paint: c-aux, dash: "dashed", thickness: 0.65pt))
  content((-0.22, 1.45), text(size: 8pt, fill: c-vel)[$1$], anchor: "east")

  // Picchi triangolari centrati in n = 1, 2, 3, 4 di altezza 1 e semi-base 1/n^2 (scalata per leggibilità)
  let peaks = ((1.4, 0.55, $1$), (3.4, 0.26, $2$), (5.4, 0.14, $3$), (7.2, 0.08, $4$))
  // Tratto nullo + picchi
  let prev = 0.0
  for (cx, hw, lbl) in peaks {
    line((prev, 0), (cx - hw, 0), stroke: 1.4pt + c-norm)
    line((cx - hw, 0), (cx, 1.45), (cx + hw, 0), close: true, fill: c-fluido, stroke: none)
    line((cx - hw, 0), (cx, 1.45), (cx + hw, 0), stroke: 1.4pt + c-norm)
    circle((cx, 1.45), radius: 0.055, fill: c-vel, stroke: none)
    content((cx, -0.32), text(size: 8pt)[#lbl])
    prev = cx + hw
  }
  line((prev, 0), (8.2, 0), stroke: 1.4pt + c-norm)
  content((8.15, 0.55), text(size: 9pt, fill: c-aux)[$dots.c$])
  content((4.4, 1.82), text(size: 8pt, fill: c-norm)[Area $n$-esimo picco $= 1 / n^2 ==> sum 1 / n^2 < +infinity$, ma $f(n) = 1$])
})

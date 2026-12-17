// Figura estratta da fondamenti_riassunto.typ (riga 71) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // Asse reale
  line((-0.5, 0), (8.6, 0), stroke: 0.9pt + c-geo, mark: (end: "stealth", fill: c-geo))
  content((8.95, 0), text(size: 9.5pt)[$RR$])
  // Minoranti (-inf, a]
  line((-0.3, 0.55), (1.8, 0.55), stroke: 1.35pt + c-vel)
  circle((1.8, 0.55), radius: 0.06, fill: c-vel, stroke: 0.8pt + c-vel)
  content((0.75, 0.95), text(size: 8.5pt, fill: c-vel)[Minoranti di $A$])
  // Insieme A = [a, b) sull'asse reale
  line((1.8, 0), (5.2, 0), stroke: 2.3pt + c-norm)
  circle((1.8, 0), radius: 0.08, fill: c-norm, stroke: 0.9pt + c-norm)
  circle((5.2, 0), radius: 0.08, fill: white, stroke: 1.1pt + c-norm)
  content((3.5, 0.30), text(size: 9pt, weight: "bold", fill: c-norm)[$A = [a, b)$])
  // Maggioranti [b, +inf)
  line((5.2, 0.55), (8.2, 0.55), stroke: 1.35pt + c-forza)
  circle((5.2, 0.55), radius: 0.06, fill: c-forza, stroke: 0.8pt + c-forza)
  content((6.75, 0.95), text(size: 8.5pt, fill: c-forza)[Maggioranti di $A$])
  // Quote verticali per a e b
  line((1.8, -0.22), (1.8, 0.55), stroke: (paint: c-aux, dash: "dotted", thickness: 0.7pt))
  line((5.2, -0.22), (5.2, 0.55), stroke: (paint: c-aux, dash: "dotted", thickness: 0.7pt))
  content((1.8, -0.52), text(size: 8.8pt)[$a = min A = inf A$])
  content((5.2, -0.52), text(size: 8.8pt)[$b = sup A$ (nessun $max A$)])
})

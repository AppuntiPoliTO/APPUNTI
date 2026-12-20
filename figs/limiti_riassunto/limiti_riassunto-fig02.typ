#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  // Asse reale
  line((-0.6, 0), (9.8, 0), stroke: 0.9pt + c-geo, mark: (end: "stealth", fill: c-geo))
  content((10.15, 0), text(size: 9.5pt)[$RR$])

  // Insieme A = (0, 1] U {2}
  // Coordinate: 0 -> x=1.5, 1 -> x=5.0, 2 -> x=8.2
  line((1.5, 0), (5.0, 0), stroke: 2.5pt + c-norm)
  circle((1.5, 0), radius: 0.09, fill: white, stroke: 1.2pt + c-vel)
  circle((5.0, 0), radius: 0.09, fill: c-norm, stroke: 0.9pt + c-norm)
  circle((8.2, 0), radius: 0.09, fill: c-vel, stroke: 0.9pt + c-vel)

  // Etichette coordinate sull'asse
  content((1.5, -0.42), text(size: 9pt, weight: "bold", fill: c-vel)[$0$])
  content((5.0, -0.42), text(size: 9pt, weight: "bold", fill: c-norm)[$1$])
  content((8.2, -0.42), text(size: 9pt, weight: "bold", fill: c-vel)[$2$])

  // Punti interni (0, 1) con graffa/barra verde sopra
  line((1.7, 0.58), (4.8, 0.58), stroke: 1.35pt + c-forza)
  line((1.7, 0.48), (1.7, 0.68), stroke: 1.0pt + c-forza)
  line((4.8, 0.48), (4.8, 0.68), stroke: 1.0pt + c-forza)
  content((3.25, 0.96), text(size: 8.6pt, weight: "bold", fill: c-forza)[Punti interni $intA(A) = (0, 1)$])

  // Callout: 0 punto di accumulazione esterno e di frontiera
  line((1.5, -0.72), (1.5, -1.18), stroke: (paint: c-vel, thickness: 0.75pt, dash: "dotted"))
  content((1.5, -1.48), text(size: 8.2pt, fill: c-vel)[$0 in.not A$: accumulazione \ da destra e frontiera])

  // Callout: 1 punto di frontiera e di accumulazione in A
  line((5.0, -0.72), (5.0, -1.18), stroke: (paint: c-norm, thickness: 0.75pt, dash: "dotted"))
  content((5.0, -1.48), text(size: 8.2pt, fill: c-norm)[$1 in A$: frontiera \ e accumulazione])

  // Callout: 2 punto isolato e di frontiera
  line((8.2, 0.16), (8.2, 0.68), stroke: (paint: c-vel, thickness: 0.75pt, dash: "dotted"))
  content((8.2, 1.02), text(size: 8.4pt, weight: "bold", fill: c-vel)[$2 in A$: punto isolato \ (frontiera, non accum.)])

  // Fascia vuota attorno al punto isolato 2
  arc((7.65, 0.18), start: 135deg, stop: 225deg, radius: 0.25, stroke: 0.8pt + c-aux)
  arc((8.75, -0.18), start: -45deg, stop: 45deg, radius: 0.25, stroke: 0.8pt + c-aux)
})

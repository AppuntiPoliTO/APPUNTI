// Figura estratta da equazioni_differenziali_riassunto.typ (riga 279) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot(zero: false)
  let a1 = calc.ln(0.5)
  let a3 = calc.ln(1.5)
  plot.plot(
    size: (8.2, 5.0),
    axis-style: "school-book",
    x-min: -2.75, x-max: 2.95,
    y-min: -2.45, y-max: 2.75,
    x-tick-step: none, y-tick-step: none,
    y-ticks: ((-2.0, [$-2$]), (1.0, box(fill: white, inset: (x: 1.5pt, y: 0.5pt))[$1$]), (2.0, [$2$])),
    x-label: $t$, y-label: $y$,
    {
      plot.add(((-2.6, 0), (2.75, 0)), style: (stroke: 1.3pt + c-vel))
      plot.add(((-2.6, 1.0), (2.75, 1.0)), style: (stroke: 1.3pt + c-vel))
      plot.add(domain: (-0.20, 2.75), samples: 180, style: (stroke: 1.35pt + c-norm), t => 1.0 - 1.0 / (1.0 - 2.0 * calc.exp(t)))
      plot.add(domain: (-2.6, 2.75), samples: 180, style: (stroke: 1.35pt + c-norm), t => 1.0 - 1.0 / (1.0 + calc.exp(t)))
      plot.add(domain: (-2.6, 0.05), samples: 180, style: (stroke: 1.35pt + c-norm), t => 1.0 - 1.0 / (1.0 - (2.0 / 3.0) * calc.exp(t)))
      plot.annotate(resize: false, {
        draw.line((a1, -0.15), (a1, 2.65), stroke: (paint: c-aux, dash: "dashed", thickness: 0.75pt))
        draw.line((a3, -2.38), (a3, 0.15), stroke: (paint: c-aux, dash: "dashed", thickness: 0.75pt))
        etichetta((-1.32, 1.85), [$log(1 slash 2)$], col: c-aux)
        etichetta((1.12, -1.35), [$log(3 slash 2)$], col: c-aux)
      })
      punto-plot(((0, 2.0), (0, 0.5), (0, -2.0)), fill: c-norm, stroke: 0.8pt + c-norm, size: 0.13)
    },
  )
})

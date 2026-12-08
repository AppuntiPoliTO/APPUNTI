// Figura estratta da equazioni_differenziali_riassunto.typ (riga 45) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot()
  let f-low(t) = 2.0 / (1.0 + 4.0 * calc.exp(-0.9 * t))
  let f-high(t) = 2.0 / (1.0 - 0.48 * calc.exp(-0.9 * t))
  let t-flesso = calc.ln(4.0) / 0.9
  plot.plot(
    size: (5.8, 4.2),
    axis-style: "school-book",
    x-min: -0.35, x-max: 4.95,
    y-min: -0.25, y-max: 4.15,
    x-tick-step: none, y-tick-step: none,
    y-ticks: ((2.0, $epsilon.alt / b$),),
    x-label: $t$, y-label: $N$,
    {
      plot.add(((-0.1, 2.0), (4.65, 2.0)), style: (stroke: (paint: c-vel, dash: "dashed", thickness: 0.95pt)))
      plot.add(domain: (0, 4.65), samples: 160, style: (stroke: 1.4pt + c-norm), f-low)
      plot.add(domain: (0, 4.65), samples: 160, style: (stroke: 1.4pt + c-norm), f-high)
      plot.annotate(resize: false, {
        etichetta((2.65, 3.10), [$N_0 > epsilon.alt / b$], col: c-norm)
        etichetta((2.85, 0.92), [$0 < N_0 < epsilon.alt / b$], col: c-norm)
      })
      punto-plot(((t-flesso, 1.0),), fill: c-vel, stroke: 0.7pt + c-geo, size: 0.12)
    },
  )
})

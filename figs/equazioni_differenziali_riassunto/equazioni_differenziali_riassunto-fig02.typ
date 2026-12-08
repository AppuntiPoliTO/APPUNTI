// Figura estratta da equazioni_differenziali_riassunto.typ (riga 127) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot(zero: false)
  plot.plot(
    size: (8.0, 4.5),
    axis-style: "school-book",
    x-min: -2.2, x-max: 3.35,
    y-min: -2.15, y-max: 2.2,
    x-tick-step: none, y-tick-step: none,
    x-label: $t$, y-label: $y$,
    {
      plot.add(((-2.05, 0), (3.15, 0)), style: (stroke: 1.5pt + c-vel))
      for k in (0.0, 0.75, 1.5) {
        let tmax = calc.min(3.1, k + 2.35)
        plot.add(domain: (k, tmax), samples: 180, style: (stroke: 1.2pt + c-norm), t => calc.pow(2.0 / 3.0 * (t - k), 1.5))
        plot.add(domain: (k, tmax), samples: 180, style: (stroke: 1.2pt + c-norm), t => -calc.pow(2.0 / 3.0 * (t - k), 1.5))
      }
      punto-plot(((0, 0), (0.75, 0), (1.5, 0)), fill: c-vel, stroke: 0.7pt + c-geo, size: 0.12)
      plot.annotate(resize: false, {
        etichetta((-0.38, -0.32), [$(0, 0)$], col: c-vel)
        etichetta((-1.25, 0.34), [$y equiv 0$], col: c-vel)
        etichetta((1.05, 1.82), [rami per $k >= 0$], col: c-norm)
      })
    },
  )
})

// Figura estratta da limiti_riassunto.typ (riga 1009) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot(zero: false)
  plot.plot(
    size: (5.6, 4.4),
    axis-style: "school-book",
    x-min: -3.2, x-max: 3.2,
    y-min: -3.2, y-max: 3.2,
    x-tick-step: none, y-tick-step: none,
    x-ticks: ((-1, $-1$), (1, $1$)),
    y-ticks: ((-1, $-1$), (1, $1$)),
    x-label: $x$, y-label: $y$,
    {
      plot.add(domain: (-3.0, -0.34), samples: 160, style: (stroke: 1.35pt + c-norm), x => 1 / x)
      plot.add(domain: (0.34, 3.0), samples: 160, style: (stroke: 1.35pt + c-norm), x => 1 / x)
      punto-plot(((0, 0),), fill: c-vel, stroke: 0.9pt + c-vel)
      plot.annotate(resize: false, {
        etichetta((1.75, 2.25), [$y = 1 / x$], col: c-norm)
      })
    },
  )
})

// Figura estratta da limiti_riassunto.typ (riga 976) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot(zero: false)
  plot.plot(
    size: (5.6, 3.6),
    axis-style: "school-book",
    x-min: -2.2, x-max: 2.2,
    y-min: -0.6, y-max: 1.7,
    x-tick-step: none, y-tick-step: none,
    x-ticks: ((-1, $-1$), (1, $1$)),
    y-ticks: ((1, $1$),),
    x-label: $x$, y-label: $f(x)$,
    {
      plot.add(domain: (-2.0, -0.02), samples: 30, style: (stroke: 1.5pt + c-norm), x => 0)
      plot.add(domain: (0.0, 2.0), samples: 30, style: (stroke: 1.5pt + c-norm), x => 1)
      punto-plot(((0, 0),), fill: white, stroke: 1.0pt + c-vel)
      punto-plot(((0, 1),), fill: c-vel, stroke: 0.9pt + c-vel)
      plot.annotate(resize: false, {
        etichetta((0.52, 0.30), [$(0, 0)$], col: c-vel)
        etichetta((-0.65, 1.25), [$(0, 1)$], col: c-vel)
      })
    },
  )
})

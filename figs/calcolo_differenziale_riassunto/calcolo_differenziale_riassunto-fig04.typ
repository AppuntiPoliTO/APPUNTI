// Figura estratta da calcolo_differenziale_riassunto.typ (riga 244) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot(zero: false)
  plot.plot(
    size: (5.4, 3.8),
    axis-style: "school-book",
    x-min: -1.9, x-max: 1.9,
    y-min: -1.45, y-max: 1.45,
    x-tick-step: none, y-tick-step: none,
    x-ticks: ((-1, $-1$), (1, $1$)),
    y-ticks: ((-1, $-1$), (1, $1$)),
    x-label: $x$, y-label: $y$,
    {
      // Parametrizzazione (t^3, t): tangente verticale esatta in (0, 0)
      plot.add(domain: (-1.2, 1.2), samples: 200, style: (stroke: 1.45pt + c-norm), t => (t * t * t, t))
      punto-plot(((0, 0),), fill: c-vel, stroke: 0.9pt + c-vel)
      plot.annotate(resize: false, {
        etichetta((1.25, 1.3), [$root(3, x)$], col: c-norm)
      })
    },
  )
})

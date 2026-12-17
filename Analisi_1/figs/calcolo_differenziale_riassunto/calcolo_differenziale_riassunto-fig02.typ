// Figura estratta da calcolo_differenziale_riassunto.typ (riga 178) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot(zero: false)
  plot.plot(
    size: (5.4, 3.5),
    axis-style: "school-book",
    x-min: -1.9, x-max: 1.9,
    y-min: -0.35, y-max: 2.0,
    x-tick-step: none, y-tick-step: none,
    x-ticks: ((-1, $-1$), (1, $1$)),
    y-ticks: ((1, $1$), (2, $2$)),
    x-label: $x$, y-label: $y$,
    {
      plot.add(domain: (-1.65, 1.65), samples: 80, style: (stroke: 1.45pt + c-norm), calc.abs)
      punto-plot(((0, 0),), fill: c-vel, stroke: 0.9pt + c-vel)
      plot.annotate(resize: false, {
        etichetta((1.25, 1.65), [$|x|$], col: c-norm)
      })
    },
  )
})

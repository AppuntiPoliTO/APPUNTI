// Figura estratta da limiti_riassunto.typ (riga 946) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot()
  plot.plot(
    size: (5.6, 3.8),
    axis-style: "school-book",
    x-min: -1.1, x-max: 2.6,
    y-min: -0.4, y-max: 3.5,
    x-tick-step: 1, y-tick-step: 1,
    x-label: $x$, y-label: $f(x)$,
    {
      plot.annotate(resize: false, {
        draw.line((1, 0), (1, 2), stroke: (paint: c-aux, dash: "dotted", thickness: 0.7pt))
        draw.line((0, 2), (1, 2), stroke: (paint: c-aux, dash: "dotted", thickness: 0.7pt))
      })
      plot.add(domain: (-0.9, 2.3), samples: 80, style: (stroke: 1.35pt + c-norm), x => x + 1)
      punto-plot(((1, 2),), fill: c-vel, stroke: 0.9pt + c-vel)
    },
  )
})

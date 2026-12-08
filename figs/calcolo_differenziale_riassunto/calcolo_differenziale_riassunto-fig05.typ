// Figura estratta da calcolo_differenziale_riassunto.typ (riga 340) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot()
  plot.plot(
    size: (5.4, 5.4),
    axis-style: "school-book",
    x-min: -0.3, x-max: 3.6,
    y-min: -0.3, y-max: 3.6,
    x-tick-step: 1, y-tick-step: 1,
    x-label: $x$, y-label: $y$,
    legend: "inner-north-east",
    {
      plot.add(domain: (-0.15, 3.3), samples: 20, style: (stroke: (paint: c-aux, dash: "dashed", thickness: 0.9pt)), label: $y = x$, x => x)
      plot.add(domain: (0, 2.95), samples: 160, style: (stroke: 1.45pt + c-norm), label: $f$, t => 0.22 * t * t + 1.15)
      plot.add(domain: (0, 2.95), samples: 160, style: (stroke: 1.45pt + c-vel), label: $f^(-1)$, t => (0.22 * t * t + 1.15, t))
      punto-plot(((0, 1.15),), fill: c-norm, stroke: 0.8pt + c-norm)
      punto-plot(((1.15, 0),), fill: c-vel, stroke: 0.8pt + c-vel)
    },
  )
})

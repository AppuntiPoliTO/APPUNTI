// Figura estratta da limiti_riassunto.typ (riga 305) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot()
  plot.plot(
    size: (7.6, 4.4),
    axis-style: "school-book",
    x-min: -3.2, x-max: 3.6,
    y-min: -0.6, y-max: 10.5,
    x-tick-step: 1, y-tick-step: 2,
    x-label: $x$, y-label: $y$,
    legend: "inner-north-west",
    {
      plot.add(
        domain: (-3.1, 3.35),
        samples: 200,
        style: (stroke: 1.4pt + c-norm),
        label: $y = 2^x$,
        x => calc.pow(2, x),
      )
      punto-plot(((0, 1),), fill: c-vel, stroke: 0.9pt + c-vel)
    },
  )
})

// Figura estratta da limiti_riassunto.typ (riga 423) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot()
  plot.plot(
    size: (8.4, 4.6),
    axis-style: "school-book",
    x-min: -3.2, x-max: 4.2,
    y-min: -5, y-max: 125,
    x-tick-step: 2, y-tick-step: 25,
    x-label: $x$, y-label: $y$,
    legend: "inner-north-east",
    {
      plot.add(
        domain: (-3.1, 4.1),
        samples: 200,
        style: (stroke: 1.35pt + c-norm),
        label: $f(x) = sin x + 10$,
        x => calc.sin(x) + 10,
      )
      plot.add(
        domain: (-3.0, 4.1),
        samples: 200,
        style: (stroke: (paint: c-vel, dash: "dashed", thickness: 1.35pt)),
        label: $g(x) = e^(-x) + 100$,
        x => calc.exp(-x) + 100,
      )
    },
  )
})

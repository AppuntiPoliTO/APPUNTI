// Figura estratta da limiti_riassunto.typ (riga 494) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot()
  plot.plot(
    size: (8.4, 4.8),
    axis-style: "school-book",
    x-min: -0.3, x-max: 3.1,
    y-min: -0.2, y-max: 2.3,
    x-tick-step: none, y-tick-step: 0.5,
    x-ticks: ((1.5, text(size: 8.5pt)[$xbar$]),),
    x-label: $x$, y-label: $y$,
    legend: "inner-north-east",
    {
      plot.add(
        domain: (0.2, 2.8),
        samples: 200,
        style: (stroke: 1.3pt + c-forza),
        label: $h(x)$,
        x => 1.1 + 0.45 * calc.pow(x - 1.5, 2),
      )
      plot.add(
        domain: (0.2, 2.8),
        samples: 250,
        style: (stroke: (paint: c-vel, dash: "dashed", thickness: 1.25pt)),
        label: $g(x)$,
        x => 1.1 + 0.05 * calc.pow(x - 1.5, 2) + 0.18 * calc.pow(x - 1.5, 2) * calc.sin(6 * (x - 1.5)),
      )
      plot.add(
        domain: (0.2, 2.8),
        samples: 200,
        style: (stroke: 1.3pt + c-norm),
        label: $f(x)$,
        x => 1.1 - 0.35 * calc.pow(x - 1.5, 2),
      )
      plot.annotate(resize: false, {
        draw.line((1.5, 0), (1.5, 1.1), stroke: (paint: c-aux, dash: "dotted", thickness: 0.75pt))
        draw.line((0, 1.1), (1.5, 1.1), stroke: (paint: c-aux, dash: "dotted", thickness: 0.75pt))
        etichetta((-0.18, 1.1), [$ell$], anchor: "east", col: c-geo)
      })
      punto-plot(((1.5, 1.1),), fill: c-geo, stroke: 0.8pt + c-geo)
    },
  )
})

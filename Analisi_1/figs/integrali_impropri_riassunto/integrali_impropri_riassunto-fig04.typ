// Figura estratta da integrali_impropri_riassunto.typ (riga 428) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot(zero: false)
  plot.plot(
    size: (5.8, 4.3),
    axis-style: "school-book",
    x-min: -0.15, x-max: 2.0,
    y-min: -0.25, y-max: 3.6,
    x-tick-step: none, y-tick-step: none,
    x-ticks: ((1, [1]),),
    y-ticks: ((1, [1]),),
    x-label: $x$, y-label: $y$,
    legend: "inner-north-east",
    legend-style: (spacing: 0.18, padding: 0.18),
    {
      plot.add-fill-between(domain: (0.082, 1.0), samples: 150, style: (fill: c-fluido, stroke: none), x => 1 / calc.sqrt(x), _ => 0)
      plot.add(domain: (0.535, 1.9), samples: 160, style: (stroke: 1.3pt + c-vel), label: [$1 slash x^2$ (div.)], x => 1 / (x * x))
      plot.add(domain: (0.286, 1.9), samples: 160, style: (stroke: 1.2pt + c-geo), label: [$1 slash x$ (div.)], x => 1 / x)
      plot.add(domain: (0.082, 1.9), samples: 180, style: (stroke: 1.45pt + c-norm), label: [$1 slash sqrt(x)$ (conv.)], x => 1 / calc.sqrt(x))
      plot.annotate(resize: false, {
        draw.line((1, 0), (1, 1), stroke: (paint: c-aux, dash: "dotted", thickness: 0.6pt))
        draw.line((0, 1), (1, 1), stroke: (paint: c-aux, dash: "dotted", thickness: 0.6pt))
      })
      punto-plot(((1, 1),), fill: c-geo, stroke: 0.7pt + c-geo, size: 0.13)
    },
  )
})

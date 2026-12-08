// Figura estratta da integrali_riemann_riassunto.typ (riga 458) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot()
  plot.plot(
    size: (5.8, 4.0),
    axis-style: "school-book",
    x-min: -0.25, x-max: 2.75,
    y-min: -0.35, y-max: 5.05,
    x-tick-step: none, y-tick-step: none,
    x-ticks: ((0.5, [0.5]), (1, [1]), (1.5, [1.5]), (2, [2]), (2.5, [2.5])),
    y-ticks: ((2, [2]), (4, [4])),
    x-label: $t$, y-label: $f(t)$,
    {
      plot.add-fill-between(domain: (0, 2), samples: 120, style: (fill: c-fluido, stroke: none), t => t * t, _ => 0)
      plot.add(domain: (0, 2.2), samples: 160, style: (stroke: 1.4pt + c-norm), t => t * t)
      plot.annotate(resize: false, {
        draw.line((2, 0), (2, 4), stroke: (paint: c-aux, dash: "dashed", thickness: 0.75pt))
        etichetta((1.55, 4.35), [$t^2$], col: c-norm)
        etichetta((2.36, 2.1), [$t = 2$], col: c-geo)
      })
    },
  )
})

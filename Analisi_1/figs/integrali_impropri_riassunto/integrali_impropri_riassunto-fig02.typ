// Figura estratta da integrali_impropri_riassunto.typ (riga 207) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot(zero: false)
  let g(x) = 2.5 / (0.5 * x + 0.5)
  let f(x) = 1.45 / (0.55 * x + 0.65)
  plot.plot(
    size: (8.0, 4.4),
    axis-style: "school-book",
    x-min: -0.3, x-max: 5.35,
    y-min: -0.3, y-max: 3.35,
    x-tick-step: none, y-tick-step: none,
    x-ticks: ((0.8, $a$),),
    x-label: $x$, y-label: $y$,
    legend: "inner-north-east",
    {
      plot.add-fill-between(domain: (0.8, 5.0), samples: 120, style: (fill: c-tabella-accent, stroke: none), g, f)
      plot.add-fill-between(domain: (0.8, 5.0), samples: 120, style: (fill: c-fluido, stroke: none), f, _ => 0)
      plot.add(domain: (0.55, 5.0), samples: 160, style: (stroke: 1.4pt + c-norm), label: [$g(x)$], g)
      plot.add(domain: (0.55, 5.0), samples: 160, style: (stroke: 1.4pt + c-geo), label: [$f(x)$], f)
      plot.annotate(resize: false, {
        draw.line((0.8, 0), (0.8, g(0.8)), stroke: 0.65pt + c-aux)
      })
    },
  )
})

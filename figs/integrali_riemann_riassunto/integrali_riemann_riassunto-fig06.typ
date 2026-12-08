// Figura estratta da integrali_riemann_riassunto.typ (riga 534) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot()
  plot.plot(
    size: (5.6, 4.2),
    axis-style: "school-book",
    x-min: -0.18, x-max: 1.32,
    y-min: -0.18, y-max: 1.28,
    x-tick-step: none, y-tick-step: none,
    x-ticks: ((1, $1$),),
    y-ticks: ((1, $1$),),
    x-label: $x$, y-label: $y$,
    {
      plot.add-fill-between(domain: (0, 1), samples: 180, style: (fill: c-fluido, stroke: none), x => calc.sqrt(x), x => x * x)
      plot.add(domain: (0, 1.08), samples: 180, style: (stroke: 1.4pt + c-norm), t => (t * t, t))
      plot.add(domain: (0, 1.10), samples: 160, style: (stroke: 1.4pt + c-vel), x => x * x)
      plot.annotate(resize: false, {
        draw.line((1, 0), (1, 1), stroke: (paint: c-aux, dash: "dashed", thickness: 0.55pt))
        draw.line((0, 1), (1, 1), stroke: (paint: c-aux, dash: "dashed", thickness: 0.55pt))
        etichetta((0.48, 0.48), [$A$], col: c-primario)
        etichetta((0.36, 0.90), [$y = sqrt(x)$], col: c-norm)
        etichetta((0.72, 0.24), [$y = x^2$], col: c-vel)
      })
      punto-plot(((0, 0), (1, 1)), fill: c-geo, stroke: 0.8pt + c-geo, size: 0.13)
    },
  )
})

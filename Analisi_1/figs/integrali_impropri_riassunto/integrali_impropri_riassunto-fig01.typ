// Figura estratta da integrali_impropri_riassunto.typ (riga 29) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot(zero: false)
  let f(x) = 2.6 / (0.6 * x + 0.5)
  plot.plot(
    size: (8.2, 4.4),
    axis-style: "school-book",
    x-min: -0.35, x-max: 5.55,
    y-min: -0.35, y-max: 3.15,
    x-tick-step: none, y-tick-step: none,
    x-ticks: ((0.8, $a$), (3.3, $t$)),
    x-label: $x$, y-label: $y$,
    {
      plot.add-fill-between(domain: (0.8, 3.3), samples: 120, style: (fill: c-fluido, stroke: none), f, _ => 0)
      plot.add(domain: (0.65, 5.15), samples: 160, style: (stroke: 1.4pt + c-norm), f)
      plot.annotate(resize: false, {
        draw.line((0.8, 0), (0.8, f(0.8)), stroke: 0.75pt + c-geo)
        draw.line((3.3, 0), (3.3, f(3.3)), stroke: (paint: c-vel, dash: "dashed", thickness: 0.9pt))
        draw.line((3.72, -0.28), (4.85, -0.28), mark: (end: "stealth", fill: c-vel), stroke: 0.8pt + c-vel)
        etichetta((5.25, -0.28), [$+infinity$], col: c-vel)
        etichetta((4.40, 1.38), [$y = f(x)$], col: c-norm)
        etichetta((2.05, 0.58), [$F(t)$], col: c-primario)
      })
    },
  )
})

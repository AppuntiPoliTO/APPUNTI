// Figura estratta da integrali_impropri_riassunto.typ (riga 387) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot(zero: false)
  let f(x) = 1.15 / calc.sqrt(x - 1.0)
  plot.plot(
    size: (5.8, 4.0),
    axis-style: "school-book",
    x-min: -0.25, x-max: 4.55,
    y-min: -0.38, y-max: 3.55,
    x-tick-step: none, y-tick-step: none,
    x-ticks: ((1.0, $a$), (1.65, $t$), (4.1, $b$)),
    x-label: $x$, y-label: $y$,
    {
      plot.add-fill-between(domain: (1.65, 4.1), samples: 120, style: (fill: c-fluido, stroke: none), f, _ => 0)
      plot.add(domain: (1.13, 4.1), samples: 180, style: (stroke: 1.4pt + c-norm), f)
      plot.annotate(resize: false, {
        draw.line((1.0, 0), (1.0, 3.25), stroke: (paint: c-vel, dash: "dashed", thickness: 0.9pt))
        draw.line((1.65, 0), (1.65, f(1.65)), stroke: (paint: c-norm, dash: "dashed", thickness: 0.85pt))
        draw.line((4.1, 0), (4.1, f(4.1)), stroke: 0.75pt + c-geo)
        draw.line((2.65, -0.26), (1.92, -0.26), mark: (end: "stealth", fill: c-norm), stroke: 0.8pt + c-norm)
        etichetta((3.15, 1.55), [$y = f(x)$], col: c-norm)
      })
    },
  )
})

// Figura estratta da limiti_riassunto.typ (riga 76) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot(zero: false)
  plot.plot(
    size: (8.2, 4.8),
    axis-style: "school-book",
    x-min: -0.3, x-max: 4.5,
    y-min: -0.2, y-max: 3.15,
    x-label: $x$, y-label: $y$,
    x-tick-step: none, y-tick-step: none,
    x-ticks: (
      (1.7, text(size: 8pt)[$xbar - delta$]),
      (2.3, text(size: 8.5pt)[$xbar$]),
      (2.9, text(size: 8pt)[$xbar + delta$]),
    ),
    y-ticks: (
      (1.9, text(size: 8pt, fill: c-vel)[$ell - epsilon$]),
      (2.3, text(size: 8.5pt, fill: c-vel)[$ell$]),
      (2.7, text(size: 8pt, fill: c-vel)[$ell + epsilon$]),
    ),
    {
      plot.annotate(resize: false, {
        draw.rect((0, 1.9), (4.3, 2.7), fill: c-vel.transparentize(92%), stroke: none)
        draw.rect((1.7, 1.9), (2.9, 2.7), fill: c-fluido.transparentize(45%), stroke: 0.5pt + c-aux)
        draw.line((1.7, 0), (1.7, 2.7), stroke: (paint: c-aux, dash: "dotted", thickness: 0.7pt))
        draw.line((2.9, 0), (2.9, 2.7), stroke: (paint: c-aux, dash: "dotted", thickness: 0.7pt))
        draw.line((2.3, 0), (2.3, 2.3), stroke: (paint: c-aux, dash: "dashed", thickness: 0.7pt))
        draw.line((0, 2.3), (2.3, 2.3), stroke: (paint: c-aux, dash: "dashed", thickness: 0.7pt))
        draw.line((0, 1.9), (4.3, 1.9), stroke: (paint: c-vel, dash: "dotted", thickness: 0.75pt))
        draw.line((0, 2.7), (4.3, 2.7), stroke: (paint: c-vel, dash: "dotted", thickness: 0.75pt))
      })
      plot.add(
        domain: (0.45, 4.15),
        samples: 200,
        style: (stroke: 1.4pt + c-norm),
        x => 1.1 + 1.2 * calc.exp(-0.8 * calc.pow(x - 2.3, 2)),
      )
      punto-plot(((2.3, 2.3),), fill: c-vel, stroke: 0.9pt + c-vel)
    },
  )
})

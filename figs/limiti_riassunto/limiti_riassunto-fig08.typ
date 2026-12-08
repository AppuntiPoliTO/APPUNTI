// Figura estratta da limiti_riassunto.typ (riga 1078) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot()
  let fz(x) = 0.45 * x * (x * x - 2)
  plot.plot(
    size: (8.0, 4.8),
    axis-style: "school-book",
    x-min: -2.3, x-max: 2.3,
    y-min: -2.4, y-max: 2.4,
    x-tick-step: 1, y-tick-step: 1,
    x-label: $x$, y-label: $y$,
    {
      plot.add(
        domain: (-2.05, 2.05),
        samples: 200,
        style: (stroke: 1.4pt + c-norm),
        fz,
      )
      punto-plot(((-1.85, fz(-1.85)), (0, 0), (1.85, fz(1.85))), fill: c-vel, stroke: 0.9pt + c-vel)
      plot.annotate(resize: false, {
        draw.line((0.28, 0.52), (0.05, 0.06), mark: (end: "stealth", fill: c-vel), stroke: 0.6pt + c-vel)
        etichetta((-1.75, fz(-1.85) - 0.12), [$f(a) < 0$], anchor: "west", col: c-vel)
        etichetta((0.18, 0.58), [$c$ ($f(c) = 0$)], anchor: "south-west", col: c-vel)
        etichetta((1.72, fz(1.85) - 0.05), [$f(b) > 0$], anchor: "east", col: c-vel)
      })
    },
  )
})

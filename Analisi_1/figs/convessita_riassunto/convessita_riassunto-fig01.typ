// Figura estratta da convessita_riassunto.typ (riga 42) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot(zero: false)
  let f(x) = 0.45 * calc.pow(x - 1.5, 2) + 0.9
  let x0 = 2.3
  let y0 = f(x0)
  let xg = 1.1
  let yg = f(xg)
  let yt = y0 + 0.72 * (xg - x0)

  plot.plot(
    size: (5.8, 3.6),
    axis-style: "school-book",
    x-min: -0.2, x-max: 4.1,
    y-min: -0.2, y-max: 3.1,
    x-tick-step: none, y-tick-step: none,
    x-ticks: ((xg, $x_1$), (x0, $x_0$)),
    x-label: $x$, y-label: $y$,
    {
      plot.add(domain: (0.45, 3.65), samples: 160, style: (stroke: 1.4pt + c-norm), f)
      plot.add(domain: (0.65, 3.9), samples: 20, style: (stroke: 1.1pt + c-vel), x => y0 + 0.72 * (x - x0))
      plot.annotate(resize: false, {
        draw.line((x0, 0), (x0, y0), stroke: (paint: c-aux, dash: "dashed", thickness: 0.75pt))
        draw.line((xg, 0), (xg, yg), stroke: (paint: c-aux, dash: "dotted", thickness: 0.75pt))
        etichetta((3.15, 2.85), [$Gamma(f)$], col: c-norm)
      })
      punto-plot(((x0, y0),), fill: c-norm, stroke: 0.8pt + c-norm)
      punto-plot(((xg, yg),), fill: c-geo, stroke: 0.8pt + c-geo)
      punto-plot(((xg, yt),), fill: c-vel, stroke: 0.8pt + c-vel)
    },
  )
})

// Figura estratta da convessita_riassunto.typ (riga 230) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot(zero: false)
  let f(x) = 0.55 * calc.pow(x - 2.3, 2) + 0.75
  let x1 = 1.0
  let y1 = f(x1)
  let x2 = 3.8
  let y2 = f(x2)
  let xm = 2.4
  let ym_c = y1 + (xm - x1) / (x2 - x1) * (y2 - y1)
  let ym_f = f(xm)

  plot.plot(
    size: (6.4, 4.2),
    axis-style: "school-book",
    x-min: -0.2, x-max: 4.5,
    y-min: -0.2, y-max: 3.4,
    x-tick-step: none, y-tick-step: none,
    x-ticks: ((x1, $x_1$), (xm, $x$), (x2, $x_2$)),
    x-label: $x$, y-label: $y$,
    {
      plot.add(domain: (0.55, 4.15), samples: 180, style: (stroke: 1.4pt + c-norm), f)
      plot.add(((x1, y1), (x2, y2)), style: (stroke: 1.25pt + c-forza))
      plot.annotate(resize: false, {
        draw.line((x1, 0), (x1, y1), stroke: (paint: c-aux, dash: "dotted", thickness: 0.75pt))
        draw.line((x2, 0), (x2, y2), stroke: (paint: c-aux, dash: "dotted", thickness: 0.75pt))
        draw.line((xm, 0), (xm, ym_c), stroke: (paint: c-aux, dash: "dashed", thickness: 0.75pt))
        etichetta((4.15, 2.95), [$Gamma(f)$], col: c-norm)
        etichetta((x1 + 0.15, y1 + 0.28), [$P_1$], col: c-forza)
        etichetta((x2 - 0.18, y2 + 0.28), [$P_2$], col: c-forza)
      })
      punto-plot(((x1, y1), (x2, y2), (xm, ym_c)), fill: c-forza, stroke: 0.8pt + c-forza)
      punto-plot(((xm, ym_f),), fill: c-norm, stroke: 0.8pt + c-norm)
    },
  )
})

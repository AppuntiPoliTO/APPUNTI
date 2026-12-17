// Figura estratta da calcolo_differenziale_riassunto.typ (riga 19) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot()
  let f(t) = 0.7 + 1.8 * calc.sin(0.55 * t) + 0.12 * t
  let x0 = 1.2
  let y0 = f(x0)
  let x1 = 3.2
  let y1 = f(x1)
  let m = (y1 - y0) / (x1 - x0)

  plot.plot(
    size: (8.2, 4.8),
    axis-style: "school-book",
    x-min: -0.3, x-max: 4.5,
    y-min: -0.3, y-max: 3.3,
    x-tick-step: none, y-tick-step: none,
    x-ticks: ((x0, $x_0$), (x1, $x$)),
    x-label: $x$, y-label: $y$,
    {
      plot.add(domain: (0.3, 4.3), samples: 200, style: (stroke: 1.4pt + c-norm), f)
      plot.add(domain: (0.4, 4.2), samples: 40, style: (stroke: 1.1pt + c-vel), t => y0 + m * (t - x0))
      plot.annotate(resize: false, {
        draw.line((x0, y0), (x1, y0), stroke: (paint: c-vel, dash: "dotted", thickness: 0.8pt))
        draw.line((x1, y0), (x1, y1), stroke: (paint: c-vel, dash: "dotted", thickness: 0.8pt))
        draw.line((x0, 0), (x0, y0), stroke: (paint: c-aux, dash: "dotted", thickness: 0.75pt))
        draw.line((x1, 0), (x1, y1), stroke: (paint: c-aux, dash: "dotted", thickness: 0.75pt))
        etichetta((x0 - 0.14, y0 + 0.28), [$P_0$], anchor: "east")
        etichetta((x1 + 0.12, y1 + 0.25), [$P$], anchor: "west")
        etichetta((x0 + 0.72, y0 + 0.15), [$alpha$], col: c-vel)
        etichetta((2.2, y0 - 0.26), [$Delta x = x - x_0$], col: c-vel)
        etichetta((x1 + 0.15, (y0 + y1) / 2), [$Delta y$], anchor: "west", col: c-vel)
      })
      punto-plot(((x0, y0), (x1, y1)), fill: c-geo, stroke: 0.8pt + c-geo)
    },
  )
})

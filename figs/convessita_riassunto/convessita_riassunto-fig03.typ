// Figura estratta da convessita_riassunto.typ (riga 120) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot(zero: false)
  let x0 = 2.1
  let y0 = 1.55
  plot.plot(
    size: (5.8, 3.6),
    axis-style: "school-book",
    x-min: -0.2, x-max: 4.1,
    y-min: -0.2, y-max: 3.1,
    x-tick-step: none, y-tick-step: none,
    x-ticks: ((x0, $x_0$),),
    x-label: $x$, y-label: $y$,
    {
      plot.add(domain: (0.6, 3.55), samples: 160, style: (stroke: 1.4pt + c-norm), x => y0 + 0.55 * (x - x0) + 0.38 * calc.pow(x - x0, 3))
      plot.add(domain: (0.5, 3.8), samples: 20, style: (stroke: 1.1pt + c-vel), x => y0 + 0.55 * (x - x0))
      plot.annotate(resize: false, {
        draw.line((x0, 0), (x0, y0), stroke: (paint: c-aux, dash: "dashed", thickness: 0.75pt))
      })
      punto-plot(((x0, y0),), fill: c-vel, stroke: 0.8pt + c-vel)
    },
  )
})

// Figura estratta da limiti_riassunto.typ (riga 1206) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot()
  plot.plot(
    size: (7.8, 4.6),
    axis-style: "school-book",
    x-min: -2.6, x-max: 2.6,
    y-min: -0.95, y-max: 5.0,
    x-tick-step: 1, y-tick-step: 1,
    x-grid: true, y-grid: true,
    x-label: $x$, y-label: $f(x)$,
    {
      plot.add(domain: (-2.0, 2.0), samples: 200, style: (stroke: 1.5pt + c-norm), x => x * x)
      punto-plot(((-2, 4), (2, 4)), fill: c-vel, stroke: 0.9pt + c-vel)
      punto-plot(((0, 0),), fill: c-forza, stroke: 0.9pt + c-forza)
      plot.annotate(resize: false, {
        etichetta((-2.0, 4.42), [Massimo], col: c-vel)
        etichetta((2.0, 4.42), [Massimo], col: c-vel)
        etichetta((0.52, -0.68), [Minimo], col: c-forza)
        draw.line((0.24, -0.54), (0.04, -0.08), mark: (end: "stealth", fill: c-forza), stroke: 0.65pt + c-forza)
      })
    },
  )
})

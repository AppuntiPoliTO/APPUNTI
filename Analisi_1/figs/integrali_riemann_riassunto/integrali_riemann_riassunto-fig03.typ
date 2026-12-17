// Figura estratta da integrali_riemann_riassunto.typ (riga 153) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot(zero: false)
  let rects = ((0.6, 1.7, 1.0, $R_1$), (1.7, 2.8, 1.75, $R_2$), (2.8, 4.0, 2.35, $R_3$))
  plot.plot(
    size: (5.8, 3.8),
    axis-style: "school-book",
    x-min: -0.25, x-max: 4.5,
    y-min: -0.2, y-max: 2.95,
    x-tick-step: none, y-tick-step: none,
    x-ticks: ((0.6, $a$), (1.7, $x_1$), (2.8, $x_2$), (4.0, $b$)),
    x-label: $x$, y-label: $y$,
    {
      for (xa, xb, y, lbl) in rects {
        plot.add-fill-between(domain: (xa, xb), samples: 4, style: (fill: c-fluido, stroke: none), _ => y, _ => 0)
        plot.add(((xa, 0), (xa, y), (xb, y), (xb, 0)), style: (stroke: 1.0pt + c-norm))
      }
      plot.annotate(resize: false, {
        for (xa, xb, y, lbl) in rects {
          etichetta(((xa + xb) / 2, y + 0.25), lbl, col: c-primario)
        }
      })
    },
  )
})

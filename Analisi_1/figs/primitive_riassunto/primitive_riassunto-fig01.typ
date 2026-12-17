// Figura estratta da primitive_riassunto.typ (riga 73) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot(zero: false)
  let x0 = 0.65
  plot.plot(
    size: (6.0, 4.5),
    axis-style: "school-book",
    x-min: -2.0, x-max: 2.45,
    y-min: -1.45, y-max: 3.45,
    x-tick-step: none, y-tick-step: none,
    x-ticks: ((x0, box(fill: white, inset: (x: 1.5pt, y: 0.5pt))[$x_0$]),),
    x-label: $x$, y-label: $y$,
    {
      let ks = (-1.0, 0.0, 1.0, 2.0)
      let cols = (c-aux, c-norm, c-forza, c-vel)
      let doms = ((-1.85, 1.85), (-1.85, 1.85), (-1.85, 1.85), (-1.58, 1.58))
      for idx in range(0, 4) {
        let k = ks.at(idx)
        let col = cols.at(idx)
        let (dmin, dmax) = doms.at(idx)
        let y0 = 0.5 * x0 * x0 + k
        plot.add(domain: (dmin, dmax), samples: 160, style: (stroke: 1.35pt + col), x => 0.5 * x * x + k)
        plot.add(domain: (x0 - 0.34, x0 + 0.34), samples: 12, style: (stroke: 0.9pt + c-geo), x => y0 + x0 * (x - x0))
        punto-plot(((x0, y0),), fill: col, stroke: 0.8pt + c-geo, size: 0.13)
      }
      plot.annotate(resize: false, {
        draw.line((x0, 0.5 * x0 * x0 - 1.0), (x0, 0.5 * x0 * x0 + 2.0), stroke: (paint: c-aux, dash: "dotted", thickness: 0.8pt))
        etichetta((1.92, 3.22), [$k = 2$], col: c-vel)
        etichetta((2.16, 2.68), [$k = 1$], col: c-forza)
        etichetta((2.16, 1.71), [$k = 0$], col: c-norm)
        etichetta((2.16, 0.71), [$k = -1$], col: c-aux)
      })
    },
  )
})

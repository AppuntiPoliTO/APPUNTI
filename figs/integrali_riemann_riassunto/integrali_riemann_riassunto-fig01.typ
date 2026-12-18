// Figura estratta da integrali_riemann_riassunto.typ (riga 28) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot(zero: false)
  let segs = ((0.65, 1.45, 1.0), (1.45, 2.25, 2.1), (2.25, 3.05, -0.7), (3.05, 3.90, 1.6), (3.90, 4.80, 2.4))
  let xs = (0.65, 1.45, 2.25, 3.05, 3.90, 4.80)
  plot.plot(
    size: (8.4, 4.4),
    axis-style: "school-book",
    x-min: -0.35, x-max: 5.45,
    y-min: -1.15, y-max: 2.95,
    x-tick-step: none, y-tick-step: none,
    x-ticks: ((0.65, $x_0 = a$), (1.45, $x_1$), (3.90, $x_4$), (4.80, $x_5 = b$)),
    x-label: $x$, y-label: $y$,
    {
      for (xa, xb, y) in segs {
        let fill-col = if y >= 0 { c-fluido.transparentize(30%) } else { c-vel.lighten(82%) }
        plot.add-fill-between(domain: (xa, xb), samples: 4, style: (fill: fill-col, stroke: none), _ => y, _ => 0)
        plot.add(((xa, y), (xb, y)), style: (stroke: 1.45pt + c-norm))
        punto-plot(((xa, y), (xb, y)), fill: white, stroke: 0.95pt + c-norm, size: 0.13)
      }
      plot.annotate(resize: false, {
        for (xa, xb, y) in segs {
          draw.line((xa, 0), (xa, y), stroke: (paint: c-aux, dash: "dashed", thickness: 0.55pt))
          draw.line((xb, 0), (xb, y), stroke: (paint: c-aux, dash: "dashed", thickness: 0.55pt))
        }
        draw.content((2.25, 0.08), text(size: 8.5pt)[$x_2$], anchor: "south", padding: 3pt)
        draw.content((3.05, 0.08), text(size: 8.5pt)[$x_3$], anchor: "south", padding: 3pt)
      })
    },
  )
})

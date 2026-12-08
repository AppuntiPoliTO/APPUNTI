// Figura estratta da integrali_riemann_riassunto.typ (riga 88) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot()
  let gpts = ((0, 1.1), (1, 1.1), (1, 1.85), (2, 1.85), (2, 2.6), (3, 2.6), (3, 3.35), (4, 3.35))
  let hpts = ((0, 1.85), (1, 1.85), (1, 2.6), (2, 2.6), (2, 3.35), (3, 3.35), (3, 4.1), (4, 4.1))
  plot.plot(
    size: (8.0, 4.6),
    axis-style: "school-book",
    x-min: -0.3, x-max: 4.55,
    y-min: -0.3, y-max: 4.5,
    x-tick-step: none, y-tick-step: none,
    x-ticks: ((1, [1]), (2, [2]), (3, [3]), (4, [4])),
    y-ticks: ((2, [2]), (4, [4])),
    x-label: $x$, y-label: $y$,
    legend: "inner-south-east",
    {
      plot.add(domain: (0, 4), samples: 40, style: (stroke: 1.45pt + c-geo), label: [$f(x)$], x => 1.1 + 0.75 * x)
      plot.add(gpts, style: (stroke: 1.2pt + c-vel), label: [$g in H_f^-$])
      plot.add(hpts, style: (stroke: 1.2pt + c-norm), label: [$h in H_f^+$])
      plot.annotate(resize: false, {
        for (xa, ya) in ((1, 1.85), (2, 2.6), (3, 3.35), (4, 4.1)) {
          draw.line((xa, 0), (xa, ya), stroke: (paint: c-aux, dash: "dotted", thickness: 0.6pt))
        }
      })
    },
  )
})

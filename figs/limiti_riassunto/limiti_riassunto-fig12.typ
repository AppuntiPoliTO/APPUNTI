#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot(zero: false)
  let f(x) = 2.1 - 0.55 * calc.pow(x - 2.3, 2) + 0.08 * (x - 2.3)
  let x1 = 0.7
  let x2 = 2.35
  let x3 = 3.7
  let y0 = 1.45
  plot.plot(
    size: (6.6, 2.75),
    axis-style: "school-book",
    x-min: -0.2, x-max: 4.5,
    y-min: -0.2, y-max: 2.65,
    x-tick-step: none, y-tick-step: none,
    x-ticks: ((x1, $x_1$), (1.22, text(fill: c-vel)[$c_1$]), (x2, $x_2$), (3.49, text(fill: c-vel)[$c_2$]), (3.74, $x_3$)),
    y-ticks: ((y0, text(fill: c-vel)[$y_0$]),),
    x-label: $x$, y-label: $y$,
    {
      plot.add(domain: (0.45, 4.05), samples: 160, style: (stroke: 1.45pt + c-norm), f)
      plot.add(((0, y0), (4.2, y0)), style: (stroke: (paint: c-vel, dash: "dashed", thickness: 1.05pt)))
      plot.annotate(resize: false, {
        draw.line((x1, 0), (x1, f(x1)), stroke: (paint: c-aux, dash: "dotted", thickness: 0.65pt))
        draw.line((x2, 0), (x2, f(x2)), stroke: (paint: c-aux, dash: "dotted", thickness: 0.65pt))
        draw.line((x3, 0), (x3, f(x3)), stroke: (paint: c-aux, dash: "dotted", thickness: 0.65pt))
        draw.line((1.22, 0), (1.22, y0), stroke: (paint: c-vel, dash: "dotted", thickness: 0.8pt))
        draw.line((3.52, 0), (3.52, y0), stroke: (paint: c-vel, dash: "dotted", thickness: 0.8pt))
        etichetta((2.35, 2.42), [$f(x_2)$], col: c-norm)
        etichetta((4.05, 1.68), [$y = y_0$], col: c-vel)
      })
      punto-plot(((x1, f(x1)), (x2, f(x2)), (x3, f(x3))), fill: c-norm, stroke: 0.8pt + c-norm, size: 0.14)
      // Due intersezioni distinte c_1 in (x_1, x_2) e c_2 in (x_2, x_3)
      punto-plot(((1.22, y0), (3.52, y0)), fill: c-vel, stroke: 0.8pt + c-vel, size: 0.15)
    },
  )
})

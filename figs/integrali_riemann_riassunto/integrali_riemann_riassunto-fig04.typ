// Figura estratta da integrali_riemann_riassunto.typ (riga 305) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot(zero: false)
  let f(x) = 1.65 + 0.65 * calc.sin(calc.pi * (x - 0.7) / 1.6) - 0.25 * calc.cos(calc.pi * (x - 0.7) / 1.6)
  let xc = 0.7 + 1.6 * (calc.pi + (calc.atan(5.0 / 13.0)).rad()) / calc.pi
  let mval = 1.65

  plot.plot(
    size: (8.0, 4.5),
    axis-style: "school-book",
    x-min: -0.3, x-max: 4.45,
    y-min: -0.25, y-max: 2.85,
    x-tick-step: none, y-tick-step: none,
    x-ticks: ((0.7, $a$), (xc, $c$), (3.9, $b$)),
    y-ticks: ((mval, $f(c)$),),
    x-label: $x$, y-label: $y$,
    {
      plot.add-fill-between(domain: (0.7, 3.9), samples: 4, style: (fill: c-fluido.transparentize(25%), stroke: none), _ => mval, _ => 0)
      plot.add(((0.7, mval), (3.9, mval)), style: (stroke: (paint: c-vel, dash: "dashed", thickness: 1.0pt)))
      plot.add(domain: (0.7, 3.9), samples: 180, style: (stroke: 1.45pt + c-norm), f)
      plot.annotate(resize: false, {
        draw.line((0.7, 0), (0.7, f(0.7)), stroke: (paint: c-aux, dash: "dashed", thickness: 0.6pt))
        draw.line((3.9, 0), (3.9, f(3.9)), stroke: (paint: c-aux, dash: "dashed", thickness: 0.6pt))
        draw.line((xc, 0), (xc, mval), stroke: (paint: c-vel, dash: "dotted", thickness: 0.9pt))
      })
      punto-plot(((xc, mval),), fill: c-vel, stroke: 0.8pt + c-vel)
    },
  )
})

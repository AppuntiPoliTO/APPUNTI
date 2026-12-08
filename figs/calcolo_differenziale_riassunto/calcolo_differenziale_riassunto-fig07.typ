// Figura estratta da calcolo_differenziale_riassunto.typ (riga 588) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot(zero: false)
  let a = 0.8
  let b = 4.6
  let f(t) = 0.65 + 0.42 * t + 1.05 * calc.sin(calc.pi * (t - 0.8) / 3.8)
  let fa = f(a)
  let fb = f(b)
  let m = (fb - fa) / (b - a)
  let c = 2.7
  let fc = f(c)

  plot.plot(
    size: (8.2, 4.8),
    axis-style: "school-book",
    x-min: -0.2, x-max: 5.0,
    y-min: -0.2, y-max: 3.4,
    x-tick-step: none, y-tick-step: none,
    x-ticks: ((a, $a$), (c, $x_0$), (b, $b$)),
    x-label: $x$, y-label: $y$,
    {
      plot.add(domain: (a, b), samples: 200, style: (stroke: 1.45pt + c-norm), f)
      plot.add(domain: (a, b), samples: 20, style: (stroke: (paint: c-vel, dash: "dashed", thickness: 0.95pt)), t => fa + m * (t - a))
      plot.add(domain: (c - 1.15, c + 1.15), samples: 20, style: (stroke: 1.25pt + c-forza), t => fc + m * (t - c))
      plot.annotate(resize: false, {
        draw.line((a, 0), (a, fa), stroke: (paint: c-aux, dash: "dotted", thickness: 0.75pt))
        draw.line((b, 0), (b, fb), stroke: (paint: c-aux, dash: "dotted", thickness: 0.75pt))
        draw.line((c, 0), (c, fc), stroke: (paint: c-aux, dash: "dotted", thickness: 0.75pt))
        etichetta((c + 0.1, fc + 0.45), [tangente $parallel$ secante], col: c-forza)
      })
      punto-plot(((a, fa), (b, fb)), fill: c-geo, stroke: 0.8pt + c-geo)
      punto-plot(((c, fc),), fill: c-forza, stroke: 0.8pt + c-forza)
    },
  )
})

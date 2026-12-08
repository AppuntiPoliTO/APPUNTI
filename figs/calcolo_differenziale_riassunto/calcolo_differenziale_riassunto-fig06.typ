// Figura estratta da calcolo_differenziale_riassunto.typ (riga 501) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot(zero: false)
  let a = 0.8
  let b = 4.2
  let fa = 1.25
  let f(t) = 1.25 + 1.45 * calc.sin(calc.pi * (t - 0.8) / 3.4) + 0.25 * calc.sin(2 * calc.pi * (t - 0.8) / 3.4)
  let c = 2.1842
  let fc = f(c)

  plot.plot(
    size: (8.2, 4.6),
    axis-style: "school-book",
    x-min: -0.2, x-max: 4.8,
    y-min: -0.2, y-max: 3.1,
    x-tick-step: none, y-tick-step: none,
    x-ticks: ((a, $a$), (c, $c$), (b, $b$)),
    x-label: $x$, y-label: $y$,
    {
      plot.add(domain: (a, b), samples: 200, style: (stroke: 1.45pt + c-norm), f)
      plot.annotate(resize: false, {
        draw.line((a, fa), (b, fa), stroke: (paint: c-vel, dash: "dashed", thickness: 0.9pt))
        draw.line((a, 0), (a, fa), stroke: (paint: c-aux, dash: "dotted", thickness: 0.75pt))
        draw.line((b, 0), (b, fa), stroke: (paint: c-aux, dash: "dotted", thickness: 0.75pt))
        draw.line((c, 0), (c, fc), stroke: (paint: c-aux, dash: "dotted", thickness: 0.75pt))
        draw.line((c - 0.9, fc), (c + 0.9, fc), stroke: (paint: c-forza, thickness: 1.25pt))
        etichetta((c, fc + 0.34), [$f'(c) = 0$], col: c-forza)
        etichetta((b + 0.12, fa), [$f(a) = f(b)$], anchor: "west", col: c-vel)
      })
      punto-plot(((a, fa), (b, fa)), fill: c-geo, stroke: 0.8pt + c-geo)
      punto-plot(((c, fc),), fill: c-forza, stroke: 0.8pt + c-forza)
    },
  )
})

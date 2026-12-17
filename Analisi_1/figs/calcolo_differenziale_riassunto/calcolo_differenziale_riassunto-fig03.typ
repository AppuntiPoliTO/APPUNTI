// Figura estratta da calcolo_differenziale_riassunto.typ (riga 210) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  stile-plot(zero: false)
  plot.plot(
    size: (5.4, 3.5),
    axis-style: "school-book",
    x-min: -1.9, x-max: 1.9,
    y-min: -0.35, y-max: 1.65,
    x-tick-step: none, y-tick-step: none,
    x-ticks: ((-1, $-1$), (1, $1$)),
    y-ticks: ((1, $1$),),
    x-label: $x$, y-label: $y$,
    {
      // Parametrizzazione (t^2, t) e (-t^2, t): densità massima vicino a 0 e tangente verticale esatta
      plot.add(domain: (0, 1.32), samples: 150, style: (stroke: 1.45pt + c-norm), t => (t * t, t))
      plot.add(domain: (0, 1.32), samples: 150, style: (stroke: 1.45pt + c-norm), t => (-t * t, t))
      punto-plot(((0, 0),), fill: c-vel, stroke: 0.9pt + c-vel)
      plot.annotate(resize: false, {
        etichetta((1.25, 1.42), [$sqrt(|x|)$], col: c-norm)
      })
    },
  )
})

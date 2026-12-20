// Figura estratta da integrali_riemann_riassunto.typ (riga 467) con LocalTypst
#import "../../template.typ": *

#cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  let r2 = calc.sqrt(2)
  let y-top = 1.65
  let y-bot = -1.35

  let g(t) = calc.exp(-t * t) * (t * t - 1)

  let N = 160
  let xmax = 3.2
  let dx = xmax / N
  let G-pos = (0.0,)
  let acc = 0.0
  for i in range(1, N + 1) {
    let t0 = (i - 1) * dx
    let t1 = i * dx
    acc = acc + 0.5 * (g(t0) + g(t1)) * dx
    G-pos.push(acc)
  }

  for xv in (-r2, -1, 1, r2) {
    line((xv, y-bot - 0.95), (xv, y-top + 0.65), stroke: (paint: c-aux, dash: "dotted", thickness: 0.65pt))
  }

  let sy1 = 0.95
  line((-3.4, y-top), (3.55, y-top), stroke: 0.75pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.7))
  line((0, y-top - 1.15), (0, y-top + 0.75), stroke: 0.75pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.7))
  content((3.7, y-top - 0.1), text(size: 8pt)[$t$])
  content((0.96, y-top + 0.74), text(size: 8pt, weight: "bold", fill: c-norm)[$g(t) = G'(t)$])

  let pts-g = range(-N, N + 1).map(i => { let t = i * dx; (t, y-top + sy1 * g(t)) })
  line(..pts-g, stroke: 1.4pt + c-norm)

  for xv in (-1, 1) {
    circle((xv, y-top), radius: 0.06, fill: c-vel, stroke: none)
  }
  for (xv, yv) in ((-r2, g(-r2)), (0, -1), (r2, g(r2))) {
    circle((xv, y-top + sy1 * yv), radius: 0.055, fill: c-forza, stroke: none)
  }
  content((-1.08, y-top - 0.24), text(size: 7.2pt, fill: c-vel)[$-1$])
  content((1.21, y-top - 0.22), text(size: 7.2pt, fill: c-vel)[$1$])
  content((r2 + 0.34, y-top + sy1 * g(r2) + 0.2), text(size: 7pt, fill: c-forza)[$sqrt(2)$])
  content((-r2 - 0.42, y-top + sy1 * g(-r2) + 0.2), text(size: 7pt, fill: c-forza)[$-sqrt(2)$])

  let sy2 = 1.45
  let ell-val = calc.sqrt(calc.pi) / 4
  line((-3.4, y-bot), (3.55, y-bot), stroke: 0.75pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.7))
  line((0, y-bot - 1.05), (0, y-bot + 1.05), stroke: 0.75pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.7))
  content((3.7, y-bot - 0.1), text(size: 8pt)[$x$])
  content((0.55, y-bot + 1.02), text(size: 8pt, weight: "bold", fill: c-vel)[$G(x)$])

  line((-3.3, y-bot + sy2 * ell-val), (3.4, y-bot + sy2 * ell-val), stroke: (paint: c-vel, dash: "dashed", thickness: 0.65pt))
  line((-3.3, y-bot - sy2 * ell-val), (3.4, y-bot - sy2 * ell-val), stroke: (paint: c-vel, dash: "dashed", thickness: 0.65pt))
  content((3.1, y-bot - sy2 * ell-val - 0.2), text(size: 7.5pt, fill: c-vel)[$-ell$])
  content((-3.1, y-bot + sy2 * ell-val + 0.2), text(size: 7.5pt, fill: c-vel)[$+ell$])

  let pts-G = range(-N, N + 1).map(i => {
    let x = i * dx
    let val = if i >= 0 { G-pos.at(i) } else { -G-pos.at(-i) }
    (x, y-bot + sy2 * val)
  })
  line(..pts-G, stroke: 1.45pt + c-vel)

  let i1 = int(calc.round(1.0 / dx))
  let ir2 = int(calc.round(r2 / dx))
  let G1 = G-pos.at(i1)
  let Gr2 = G-pos.at(ir2)

  circle((-1, y-bot - sy2 * G1), radius: 0.06, fill: c-vel, stroke: none)
  circle((1, y-bot + sy2 * G1), radius: 0.06, fill: c-vel, stroke: none)
  circle((0, y-bot), radius: 0.055, fill: c-forza, stroke: none)
  circle((-r2, y-bot - sy2 * Gr2), radius: 0.055, fill: c-forza, stroke: none)
  circle((r2, y-bot + sy2 * Gr2), radius: 0.055, fill: c-forza, stroke: none)

  content((-1, y-bot - sy2 * G1 + 0.24), text(size: 7pt, fill: c-vel)[Max])
  content((1, y-bot + sy2 * G1 - 0.24), text(size: 7pt, fill: c-vel)[Min])
})

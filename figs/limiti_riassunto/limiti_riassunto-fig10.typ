#import "../../template.typ": *

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  // Riga 1 sx: Intorno B_r(xbar)
  let draw-axis(x0, y0, w) = {
    line((x0, y0), (x0 + w, y0), stroke: 0.75pt + c-geo, mark: (end: "stealth", fill: c-geo, size: 0.14))
  }

  // 1) B_r(xbar)
  draw-axis(0, 1.55, 5.2)
  line((1.1, 1.55), (3.7, 1.55), stroke: 2.2pt + c-norm)
  circle((1.1, 1.55), radius: 0.075, fill: white, stroke: 1.05pt + c-norm)
  circle((3.7, 1.55), radius: 0.075, fill: white, stroke: 1.05pt + c-norm)
  circle((2.4, 1.55), radius: 0.065, fill: c-vel, stroke: 0.8pt + c-vel)
  content((1.1, 1.15), text(size: 8.2pt)[$xbar - r$])
  content((2.4, 1.15), text(size: 8.5pt, fill: c-vel)[$xbar$])
  content((3.7, 1.15), text(size: 8.2pt)[$xbar + r$])
  content((2.4, 2.02), text(size: 8.6pt, weight: "bold", fill: c-norm)[Intorno $B_r (xbar)$])

  // 2) Intorno bucato B_r(xbar) \ {xbar}
  draw-axis(6.4, 1.55, 5.2)
  line((7.5, 1.55), (10.1, 1.55), stroke: 2.2pt + c-norm)
  circle((7.5, 1.55), radius: 0.075, fill: white, stroke: 1.05pt + c-norm)
  circle((10.1, 1.55), radius: 0.075, fill: white, stroke: 1.05pt + c-norm)
  circle((8.8, 1.55), radius: 0.08, fill: white, stroke: 1.1pt + c-vel)
  content((7.5, 1.15), text(size: 8.2pt)[$xbar - r$])
  content((8.8, 1.15), text(size: 8.5pt, fill: c-vel)[$xbar$ (escluso)])
  content((10.1, 1.15), text(size: 8.2pt)[$xbar + r$])
  content((8.8, 2.02), text(size: 8.6pt, weight: "bold", fill: c-norm)[Intorno bucato $B_r (xbar) without {xbar}$])

  // 3) Intorno destro B_r^+(xbar)
  draw-axis(0, 0, 5.2)
  line((2.0, 0), (4.0, 0), stroke: 2.2pt + c-forza)
  circle((2.0, 0), radius: 0.075, fill: c-forza, stroke: 0.9pt + c-forza)
  circle((4.0, 0), radius: 0.075, fill: white, stroke: 1.05pt + c-forza)
  content((2.0, -0.40), text(size: 8.5pt, fill: c-forza)[$xbar$])
  content((4.0, -0.40), text(size: 8.2pt)[$xbar + r$])
  content((2.6, 0.48), text(size: 8.6pt, weight: "bold", fill: c-forza)[Intorno destro $B_r^+ (xbar) = [xbar, xbar + r)$])

  // 4) Intorno di +infinity
  draw-axis(6.4, 0, 5.2)
  line((8.6, 0), (11.35, 0), stroke: 2.2pt + c-vel)
  circle((8.6, 0), radius: 0.075, fill: white, stroke: 1.05pt + c-vel)
  content((8.6, -0.40), text(size: 8.5pt, fill: c-vel)[$M$])
  content((11.35, -0.40), text(size: 8.5pt)[$+infinity$])
  content((9.0, 0.48), text(size: 8.6pt, weight: "bold", fill: c-vel)[Intorno di $+infinity$: $(M, +infinity)$])
})

// Disegno creato con Studio di LocalTypst
#import "@preview/cetz:0.3.4": canvas, draw
// 3. Tubo di Pitot-statico (semicorpo di Rankine, linee di corrente esatte)
#import "../comuni/style.typ": *

#canvas(length: 0.88cm, {
  import draw: *
  let R = 0.88          // raggio del tubo (asintoto del semicorpo)
  let Lb = 5.4          // ascissa della sezione posteriore
  let r0 = 0.20         // raggio del canale centrale (presa totale)
  let rs = 0.46         // raggio interno del canale della presa statica
  let tw = 0.14         // spessore della parete esterna dopo il foro statico
  let xs = 3.2          // posizione del foro della presa statica
  let ws = 0.26         // larghezza del foro statico
  let x1 = -2.2         // sezione 1 a monte
  let a = R / calc.pi   // la punta (punto di ristagno) sta in x = -a
  let c-fluido = rgb("#edf4fa")

  // semicorpo: r(θ) = R (π - θ) / (π sin θ)
  let corpo(th) = {
    let r = R * (calc.pi - th) / (calc.pi * calc.sin(th))
    (r * calc.cos(th), r * calc.sin(th))
  }
  let yb(x) = {
    let (lo, hi) = (0.01, calc.pi - 0.0001)
    for i in range(50) {
      let mid = (lo + hi) / 2
      if corpo(mid).at(0) > x { lo = mid } else { hi = mid }
    }
    corpo((lo + hi) / 2).at(1)
  }
  // linea di corrente con quota asintotica y0: y = y0 + R (1 - θ/π), x = y / tan θ
  let corrente(y0) = x => {
    let (lo, hi) = (0.0001, calc.pi - 0.0001)
    for i in range(60) {
      let mid = (lo + hi) / 2
      let y = y0 + R * (1 - mid / calc.pi)
      if y / calc.tan(mid) > x { lo = mid } else { hi = mid }
    }
    let th = (lo + hi) / 2
    (x, y0 + R * (1 - th / calc.pi))
  }

  let quote-y0 = (0.32, 0.78, 1.26)
  let th-max = calc.pi * (1 - r0 / R)
  let x-bocca = corpo(th-max).at(0)
  let ht = 0.048                                // semilarghezza dei tubicini al trasduttore
  let ys-tubo = (rs + yb(Lb) - tw) / 2          // asse del canale statico superiore in uscita
  let (bx0, bx1, by0, by1) = (Lb + 1.15, Lb + 2.45, -0.36, 0.36)
  let x-mid = (bx0 + bx1) / 2

  // riempimento del fluido fermo nei canalini interni
  rect((x-bocca, -r0), (Lb, r0), fill: c-fluido, stroke: none)
  let fluido-statico = {
    let pts-foro = campiona(x => (x, yb(x)), xs, xs + ws, n: 8)
    let pts-tetto = campiona(x => (x, yb(x) - tw), xs + ws, Lb, n: 20)
    line((xs, rs), ..pts-foro, ..pts-tetto, (Lb, rs), close: true, fill: c-fluido, stroke: none)
  }
  fluido-statico
  scope({ scale(y: -1); fluido-statico })

  // fluido nei due tubicini verso il trasduttore
  rect((Lb - 0.02, -ht), (bx0 + 0.02, ht), fill: c-fluido, stroke: none)
  let p1-est = ((Lb - 0.02, ys-tubo + ht), (x-mid + ht, ys-tubo + ht), (x-mid + ht, by1 - 0.02))
  let p1-int = ((Lb - 0.02, ys-tubo - ht), (x-mid - ht, ys-tubo - ht), (x-mid - ht, by1 - 0.02))
  line(..p1-est, ..p1-int.rev(), close: true, fill: c-fluido, stroke: none)

  // geometria simmetrica del corpo e linee di corrente
  let meta = {
    let pts-naso = range(0, 121).map(i => corpo(th-max - (th-max - 0.02) * i / 120)).filter(q => q.at(0) <= xs)
    line(..pts-naso, (xs, yb(xs)), (xs, rs), (Lb, rs), (Lb, r0), (x-bocca, r0), close: true, fill: c-riemp, stroke: sp-geo + c-geo)
    let pts-est = campiona(x => (x, yb(x)), xs + ws, Lb, n: 20)
    let pts-int = campiona(x => (x, yb(x) - tw), xs + ws, Lb, n: 20).rev()
    line(..pts-est, ..pts-int, close: true, fill: c-riemp, stroke: sp-geo + c-geo)
    for y0 in quote-y0 {
      line(..campiona(corrente(y0), x1, Lb + 0.25, n: 120), stroke: sp-vec + c-vel, mark: punta(c-vel))
      let y1 = corrente(y0)(x1).at(1)
      vettore((x1 - 0.58, y1), (x1 - 0.03, y1), col: c-vel)
    }
  }
  meta
  scope({ scale(y: -1); meta })

  // chiusure posteriori con aperture in corrispondenza dei tubicini
  line((Lb, -r0), (Lb, -ht), stroke: sp-geo + c-geo)
  line((Lb, ht), (Lb, r0), stroke: sp-geo + c-geo)
  line((Lb, rs), (Lb, ys-tubo - ht), stroke: sp-geo + c-geo)
  line((Lb, ys-tubo + ht), (Lb, yb(Lb) - tw), stroke: sp-geo + c-geo)
  line((Lb, -rs), (Lb, -(yb(Lb) - tw)), stroke: sp-geo + c-geo)

  // pareti dei tubicini verso il trasduttore differenziale
  line((Lb, ht), (bx0, ht), stroke: sp-geo + c-geo)
  line((Lb, -ht), (bx0, -ht), stroke: sp-geo + c-geo)
  line((Lb, ys-tubo + ht), (x-mid + ht, ys-tubo + ht), (x-mid + ht, by1), stroke: sp-geo + c-geo)
  line((Lb, ys-tubo - ht), (x-mid - ht, ys-tubo - ht), (x-mid - ht, by1), stroke: sp-geo + c-geo)

  // trasduttore differenziale
  rect((bx0, by0), (bx1, by1), fill: c-riemp, stroke: sp-geo + c-geo)
  lab((x-mid, 0), $Delta p$)
  lab((x-mid, by0 - 0.10), text(size: 0.78em)[trasduttore], anchor: "north")
  lab((Lb + 0.58, -ht - 0.06), $p_0$, anchor: "north")
  lab((Lb + 0.95, ys-tubo + ht + 0.06), $p_1$, anchor: "south")

  // linea di corrente centrale fino al punto di ristagno 0
  line((x1, 0), (-1.15, 0), stroke: sp-vec + c-vel, mark: punta(c-vel))
  line((-1.15, 0), (-a, 0), stroke: sp-vec + c-vel)
  circle((-a, 0), radius: 0.075, fill: c-geo, stroke: none)
  lab((-a - 0.08, 0.12), $0$, anchor: "south-east")

  // sezione 1 a monte, profilo di velocità uniforme
  line((x1, -1.75), (x1, 1.75), stroke: sp-aux + c-aux)
  vettore((x1 - 0.58, 0), (x1 - 0.03, 0), col: c-vel)
  lab((x1, 1.78), $1$, anchor: "south")
  lab((x1 - 0.30, -1.68), $u_1$, col: c-vel, anchor: "north")

  // richiami descrittivi delle due prese
  let x-ps = xs + ws / 2
  let y-ps = yb(x-ps)
  line((x-ps, y-ps + 0.04), (x-ps, 2.26), stroke: (paint: c-aux, thickness: 0.6pt, dash: "densely-dotted"))
  circle((x-ps, y-ps + 0.02), radius: 0.045, fill: c-aux, stroke: none)
  lab((x-ps, 2.30), text(size: 0.82em)[presa statica], anchor: "south")

  line((-a, -0.10), (-a, -2.12), stroke: (paint: c-aux, thickness: 0.6pt, dash: "densely-dotted"))
  lab((-a, -2.16), text(size: 0.82em)[presa totale (ristagno)], anchor: "north")
})

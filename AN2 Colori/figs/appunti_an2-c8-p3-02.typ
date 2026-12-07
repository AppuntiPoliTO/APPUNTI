// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const f = (x) => 3.4 / (x + 0.35) + 0.25;

const xMin = 0.75;
const xMax = 6.8;
const x1 = 2.4;
const x2 = 3.7;
const y1 = f(x1);
const y2 = f(x2);

const p1 = [x1, y1];
const p2 = [x2, y2];

const axisCol = "#334155";
const curveCol = "#15803d";
const areaCol = "#1d4ed8";
const circCol = "#b91c1c";
const inscCol = "#475569";

// assi cartesiani
axes(-0.4, 7.2, -0.35, 3.6, {
  xStep: false,
  yStep: false,
  headSize: 0.14,
  stroke: axisCol,
  width: 0.75,
});

// area tratteggiata sotto la curva tra n e n+1
const curvePts = linspace(x1, x2, 60).map((x) => [x, f(x)]);
polygon([[x1, 0], ...curvePts, [x2, 0]], {
  fill: "#dbeafe",
  fillOpacity: 0.55,
  stroke: null,
});

style({ stroke: areaCol, width: 0.45, opacity: 0.5 });
const m = 1.0;
const x0Min = x1 - y1 / m;
for (let x0 = x0Min + 0.1; x0 < x2; x0 += 0.22) {
  let xs, ys;
  if (x0 < x1) {
    xs = x1;
    ys = m * (x1 - x0);
    if (ys >= y1) continue;
  } else {
    xs = x0;
    ys = 0;
  }
  let xe, ye;
  if (m * (x2 - x0) <= y2) {
    xe = x2;
    ye = m * (x2 - x0);
  } else {
    let lo = xs, hi = x2;
    for (let i = 0; i < 30; i++) {
      const mx = 0.5 * (lo + hi);
      if (m * (mx - x0) < f(mx)) lo = mx;
      else hi = mx;
    }
    xe = 0.5 * (lo + hi);
    ye = f(xe);
  }
  if (xe > xs + 1e-4) {
    line(xs, ys, xe, ye);
  }
}

// rettangolo circoscritto R' (bordeaux) e lato superiore del rettangolo inscritto R (ambra)
rect(x1, 0, x2 - x1, y1, { stroke: circCol, width: 0.9, opacity: 1 });
line(x1, y2, x2, y2, { stroke: inscCol, width: 1.05 });

// tacche sull'asse delle ascisse
line(x1, -0.07, x1, 0.07, { stroke: axisCol, width: 0.7 });
line(x2, -0.07, x2, 0.07, { stroke: axisCol, width: 0.7 });

// curva f(x) e punti (n, a_n), (n+1, a_{n+1})
plot(f, xMin, xMax, { stroke: curveCol, width: 1.25, samples: 200 });
circle(p1, 0.06, { fill: circCol, stroke: "white", width: 0.5 });
circle(p2, 0.06, { fill: inscCol, stroke: "white", width: 0.5 });

// graffa sinistra per R'
const bxIn = x1 - 0.14;
const bxMid = bxIn - 0.10;
const bxOut = bxIn - 0.20;
const by0 = 0.03;
const by1 = y1 - 0.03;
const byM = 0.5 * (by0 + by1);
const br = Math.min(0.14, (by1 - by0) / 4);

path({ stroke: circCol, width: 0.65 })
  .moveTo(bxIn, by0)
  .curveTo(bxMid, by0, bxMid, by0 + 0.5 * br, bxMid, by0 + br)
  .lineTo(bxMid, byM - br)
  .curveTo(bxMid, byM - 0.3 * br, bxOut + 0.03, byM, bxOut, byM)
  .curveTo(bxOut + 0.03, byM, bxMid, byM + 0.3 * br, bxMid, byM + br)
  .lineTo(bxMid, by1 - br)
  .curveTo(bxMid, by1 - 0.5 * br, bxMid, by1, bxIn, by1);

// frecce per a_n e a_{n+1}
const a1Tail = vadd(p1, polar(0.68, 72));
const a1Tip = vadd(p1, polar(0.11, 72));
arrow(a1Tail, a1Tip, { stroke: circCol, width: 0.65, headSize: 0.13 });

const a2Tail = vadd(p2, polar(0.72, 22));
const a2Tip = vadd(p2, polar(0.11, 22));
arrow(a2Tail, a2Tip, { stroke: inscCol, width: 0.65, headSize: 0.13 });

// etichette
const rCenter = [0.5 * (x1 + x2), 0.5 * y2];
ellipse(rCenter, 0.19, 0.17, { fill: "white", stroke: null, opacity: 0.9 });
label("$R$", rCenter, { anchor: "center", color: inscCol });
label("$R'$", [bxOut, byM], { anchor: "left", dx: -0.08, color: circCol });
label("$a_n$", a1Tail, { anchor: "above", dy: 0.05, color: circCol });
label("$a_(n+1)$", a2Tail, { anchor: "right", dx: 0.06, color: inscCol });
label("$n$", [x1, -0.07], { anchor: "below", dy: -0.06, color: axisCol });
label("$n + 1$", [x2, -0.07], { anchor: "below", dy: -0.06, color: axisCol });
label("$f(x)$", [xMax, f(xMax)], { anchor: "right", dx: 0.1, color: curveCol });
```)
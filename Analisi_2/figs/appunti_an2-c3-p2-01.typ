// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const S = 2.0;
const pt = (x, y) => [x * S, y * S];

// Assi cartesiani
axes(-1.85 * S, 2.05 * S, -1.75 * S, 1.85 * S, {
  xStep: false,
  yStep: false,
  stroke: "#4b5563",
  width: 0.65,
  headSize: 0.14
});

// Regione compresa tra le due parabole
const xs = linspace(-1, 1, 140);
const regionPts = [
  ...xs.map(x => pt(x, 1 - x * x)),
  ...xs.slice().reverse().map(x => pt(x, x * x - 1))
];
polygon(regionPts, { fill: "#2563eb1c", stroke: null });

// Tratteggio obliquo interno alla regione
const k = 0.42;
for (const c of linspace(-0.78, 0.78, 8)) {
  const d1 = k * k + 4 * (1 + c);
  const d2 = k * k + 4 * (1 - c);
  if (d1 > 0 && d2 > 0) {
    const xA = Math.max((k - Math.sqrt(d1)) / 2, (-k - Math.sqrt(d2)) / 2);
    const xB = Math.min((k + Math.sqrt(d1)) / 2, (-k + Math.sqrt(d2)) / 2);
    if (xB - xA > 0.05) {
      line(pt(xA, k * xA + c), pt(xB, k * xB + c), {
        stroke: "#1d4ed8",
        width: 0.45,
        opacity: 0.55
      });
    }
  }
}

// Parabole complete
const xExt = 1.55;
plot(X => S * ((X / S) ** 2 - 1), -xExt * S, xExt * S, {
  samples: 200,
  stroke: "#1d4ed8",
  width: 0.85
});
plot(X => S * (1 - (X / S) ** 2), -xExt * S, xExt * S, {
  samples: 200,
  stroke: "#1d4ed8",
  width: 0.85
});

// Contorno evidenziato della regione
plot(X => S * ((X / S) ** 2 - 1), -S, S, {
  samples: 140,
  stroke: "#1e3a8a",
  width: 1.2
});
plot(X => S * (1 - (X / S) ** 2), -S, S, {
  samples: 140,
  stroke: "#1e3a8a",
  width: 1.2
});

// Punti notevoli sugli assi
for (const p of [[-1, 0], [1, 0], [0, 1], [0, -1]]) {
  circle(pt(p[0], p[1]), 0.06, { fill: "#1e3a8a", stroke: null });
}

// Etichette e frecce ai punti sugli assi
const pLeft = pt(-1, 0);
const pLeftTail = vadd(pLeft, polar(0.85, 220));
const pLeftHead = vadd(pLeft, polar(0.12, 220));
arrow(pLeftTail, pLeftHead, { stroke: "#1f2937", width: 0.6, headSize: 0.13 });
label("$-1$", pLeftTail, { anchor: "below-left", dx: -0.04, dy: -0.03 });

const pRight = pt(1, 0);
const pRightTail = vadd(pRight, polar(0.85, 22));
const pRightHead = vadd(pRight, polar(0.12, 22));
arrow(pRightTail, pRightHead, { stroke: "#1f2937", width: 0.6, headSize: 0.13 });
label("$1$", pRightTail, { anchor: "above-right", dx: 0.04, dy: 0.02 });

label("$1$", pt(0, 1), { anchor: "above-right", dx: 0.08, dy: 0.05 });
label("$-1$", pt(0, -1), { anchor: "below-right", dx: 0.08, dy: -0.05 });

// Richiami alpha e beta sugli archi
const xArc = 0.55;
const pBetaOn = pt(xArc, 1 - xArc * xArc);
const pBetaOut = vadd(pBetaOn, polar(0.75, 18));
line(pBetaOn, pBetaOut, { stroke: "#1f2937", width: 0.55 });
label("$beta$", pBetaOut, { anchor: "right", dx: 0.06 });

const pAlphaOn = pt(xArc, xArc * xArc - 1);
const pAlphaOut = vadd(pAlphaOn, polar(0.75, -18));
line(pAlphaOn, pAlphaOut, { stroke: "#1f2937", width: 0.55 });
label("$alpha$", pAlphaOut, { anchor: "right", dx: 0.06 });

// Equazioni delle due parabole
const xLbl = 1.48;
label("$y = x^2 - 1$", pt(xLbl, xLbl * xLbl - 1), { anchor: "right", dx: 0.12 });
label("$y = 1 - x^2$", pt(xLbl, 1 - xLbl * xLbl), { anchor: "right", dx: 0.12 });
```)

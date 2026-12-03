// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// sistema di riferimento e proiezione 3D
const xDir = polar(0.65, -140);
const proj = (x, y, z) => [y + x * xDir[0], z + x * xDir[1]];

// parametri dominio e funzione f(x, y)
const xMin = 0.4, xMax = 2.1, x0 = 1.4;
const yMin = 1.4, yMax = 4.6;
const f = (x, y) => {
  const t = (y - yMin) / (yMax - yMin);
  return 1.80
    + 0.72 * t * t * t
    + 0.24 * Math.sin(2.05 * Math.PI * t)
    + 0.10 * Math.sin(2.3 * (x - xMin))
    - 0.08 * (x - 1.25) * (1 - 0.4 * t);
};

// assi cartesiani
const O = proj(0, 0, 0);
const xTip = proj(2.9, 0, 0);
const yTip = proj(0, 4.2, 0);
const zTip = proj(0, 0, 2.85);
style({ stroke: "#1f2937", width: 0.75 });
arrow(O, xTip, { headSize: 0.14 });
arrow(O, yTip, { headSize: 0.14 });
arrow(O, zTip, { headSize: 0.14 });

// retta x = x0 nel piano xy
const pX0 = proj(x0, 0, 0);
const pLineLeft = proj(x0, -0.8, 0);
const pLineRight = proj(x0, 5.1, 0);
line(pLineLeft, pX0, { stroke: "#334155", width: 0.6, dash: "dash-dotted" });
line(pX0, pLineRight, { stroke: "#1e3a8a", width: 0.7 });

// proiezioni verticali sul piano x = x0
const ySamples = [2.65, 3.00, 3.35];
for (let i = 0; i < ySamples.length; i++) {
  const yk = ySamples[i];
  const isMain = i === ySamples.length - 1;
  line(proj(x0, yk, 0), proj(x0, yk, f(x0, yk)), {
    stroke: isMain ? "#1d4ed8" : "#475569",
    width: isMain ? 0.7 : 0.5,
  });
}

// superficie z = f(x, y)
const nY = 60, nX = 30;
const surfPts = [];
for (const y of linspace(yMin, yMax, nY)) surfPts.push(proj(xMin, y, f(xMin, y)));
for (const x of linspace(xMin, xMax, nX)) surfPts.push(proj(x, yMax, f(x, yMax)));
for (const y of linspace(yMax, yMin, nY)) surfPts.push(proj(xMax, y, f(xMax, y)));
for (const x of linspace(xMax, xMin, nX)) surfPts.push(proj(x, yMin, f(x, yMin)));

polygon(surfPts, {
  fill: linearGradient(["#dbeafe", "#eff6ff"], { angle: 110 }),
  fillOpacity: 0.45,
  stroke: "#1e3a8a",
  width: 0.85,
  join: "round",
});

// curva restrizione (x0, y, f(x0, y))
parametric(y => proj(x0, y, f(x0, y)), yMin, yMax, {
  samples: 80,
  stroke: "#1d4ed8",
  width: 1.5,
  cap: "round",
});

// punti notevoli
const yMain = ySamples[ySamples.length - 1];
const pFoot = proj(x0, yMain, 0);
const pCurve = proj(x0, yMain, f(x0, yMain));
circle(pX0, 0.045, { fill: "#1e3a8a", stroke: null });
circle(pFoot, 0.045, { fill: "#1d4ed8", stroke: null });
circle(pCurve, 0.05, { fill: "#1d4ed8", stroke: null });

// linee guida per annotazioni
const pSurfCallout = proj(0.60, 4.35, f(0.60, 4.35));
const lbl1 = [4.90, 2.55];
bezier(pSurfCallout[0], pSurfCallout[1], 4.45, 2.48, lbl1[0], lbl1[1], {
  stroke: "#334155",
  width: 0.5,
});

const pSliceCallout = proj(x0, 4.20, f(x0, 4.20));
const lbl2 = [4.90, 0.85];
bezier(pSliceCallout[0], pSliceCallout[1], 4.05, 0.95, lbl2[0], lbl2[1], {
  stroke: "#334155",
  width: 0.5,
});

// etichette
label("$z$", zTip, { anchor: "left", dx: -0.1, dy: -0.04 });
label("$y$", yTip, { anchor: "right", dx: 0.08 });
label("$x$", xTip, { anchor: "below-left", dx: -0.05, dy: -0.04 });
label("$x_0$", pX0, { anchor: "below-right", dx: 0.06, dy: -0.08 });
label("$(x_0, y)$", pFoot, { anchor: "below", dy: -0.10 });
label("$x = x_0$", proj(x0, 4.80, 0), { anchor: "below", dy: -0.10 });

label("$(x, y, f(x, y))$", lbl1, { anchor: "above-right", dx: 0.08, dy: 0.02, size: 9 });
label("grafico di $f$", lbl1, { anchor: "below-right", dx: 0.08, dy: -0.02, size: 9 });

label("$(x_0, y, f(x_0, y))$", lbl2, { anchor: "above-right", dx: 0.08, dy: 0.02, size: 9 });
label("grafico di $f$ ristretta", lbl2, { anchor: "below-right", dx: 0.08, dy: -0.02, size: 9 });
```)

// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// sistema di riferimento e proiezione 3D
const xDir = polar(0.65, -140);
const proj = (x, y, z) => [y + x * xDir[0], z + x * xDir[1]];

// parametri dominio, piani secanti e superficie
const xMin = 0.35, xMax = 2.05, x0 = 1.35;
const yMin = 1.35, yMax = 4.80, y0 = 2.55;
const f = (x, y) => {
  const t = (y - yMin) / (yMax - yMin);
  const s = (x - xMin) / (xMax - xMin);
  return 1.92
    + 0.35 * t * t
    - 0.25 * Math.exp(-18 * (t - 0.35) * (t - 0.35))
    + 0.12 * Math.sin(Math.PI * s);
};

// dimensioni dei due piani verticali
const yP1Min = -0.35, yP1Max = 4.85, zP1Bot = -0.65, zP1Top = 2.95;
const xP2Min = -0.15, xP2Max = 2.95, zP2Bot = 0, zP2Top = 3.75;

// assi cartesiani
const O = proj(0, 0, 0);
style({ stroke: "#334155", width: 0.7 });
arrow(O, proj(3.4, 0, 0), { headSize: 0.13 });
arrow(O, proj(0, 3.6, 0), { headSize: 0.13 });
arrow(O, proj(0, 0, 3.1), { headSize: 0.13 });

// rette x = x0 e y = y0 nel piano xy
const pX0 = proj(x0, 0, 0);
line(proj(x0, yP1Min, 0), proj(x0, yP1Max, 0), { stroke: "#1e3a8a", width: 0.7 });
const pY0LineEnd = proj(3.45, y0, 0);
line(proj(xP2Min, y0, 0), pY0LineEnd, { stroke: "#991b1b", width: 0.7 });

// piano y = y0 (parte posteriore)
polygon([
  proj(xP2Min, y0, zP2Bot),
  proj(xP2Max, y0, zP2Bot),
  proj(xP2Max, y0, zP2Top),
  proj(xP2Min, y0, zP2Top),
], {
  fill: "#fee2e2",
  fillOpacity: 0.16,
  stroke: "#b91c1c",
  width: 0.65,
});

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

// piano x = x0
polygon([
  proj(x0, yP1Min, zP1Bot),
  proj(x0, yP1Max, zP1Bot),
  proj(x0, yP1Max, zP1Top),
  proj(x0, yP1Min, zP1Top),
], {
  fill: "#bfdbfe",
  fillOpacity: 0.16,
  stroke: "#2563eb",
  width: 0.65,
});

// curve intersezione della superficie con i piani x = x0 e y = y0
parametric(y => proj(x0, y, f(x0, y)), yMin, yMax, {
  samples: 80,
  stroke: "#1d4ed8",
  width: 1.5,
  cap: "round",
});

parametric(x => proj(x, y0, f(x, y0)), xMin, xMax, {
  samples: 60,
  stroke: "#b91c1c",
  width: 1.5,
  cap: "round",
});

// punti notevoli
circle(pX0, 0.045, { fill: "#1e3a8a", stroke: null });
circle(proj(x0, y0, f(x0, y0)), 0.05, { fill: "#1f2937", stroke: null });

// linee guida per etichette
const pCurveCallout = proj(x0, 4.65, f(x0, 4.65));
const lblCurve = [4.65, 1.60];
bezier(pCurveCallout[0], pCurveCallout[1], 4.30, 1.54, lblCurve[0], lblCurve[1], {
  stroke: "#334155",
  width: 0.5,
});

const pPlaneTick = proj(x0, yP1Max, -0.35);
const lblPlane = [4.65, pPlaneTick[1]];
line([pPlaneTick[0] - 0.10, pPlaneTick[1]], lblPlane, { stroke: "#334155", width: 0.5 });

// etichette
label("$x_0$", pX0, { anchor: "below-right", dx: 0.06, dy: -0.08, size: 9 });
label("$(x_0, y)$", proj(x0, 3.65, 0), { anchor: "below", dy: -0.10, size: 9 });
label("$x = x_0$", lblPlane, { anchor: "right", dx: 0.08, size: 9 });
label("$y = y_0$", pY0LineEnd, { anchor: "right", dx: 0.10, dy: -0.02, size: 9 });
label("$(x_0, y, f(x_0, y))$", lblCurve, { anchor: "right", dx: 0.08, size: 9 });
```)

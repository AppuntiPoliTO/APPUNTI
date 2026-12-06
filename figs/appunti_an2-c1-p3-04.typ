// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const vx = polar(0.75, -140);
const proj = (x, y, z = 0) => [y + x * vx[0], z + x * vx[1]];

const cAxis  = "#334155";
const cSurf  = "#1d4ed8";
const cSecX  = "#b91c1c";
const cSecY  = "#1d4ed8";
const cTang  = "#15803d";
const cParam = "#475569";

const xMin = 0.4, xMax = 2.2, yMin = 1.8, yMax = 4.6;
const x0 = 1.3, y0 = 3.0;
const xPeak = 0.2, yPeak = 3.25;
const a = 0.14, b = 0.18;

const f = (x, y) => 3.1 - a * (x - xPeak) ** 2 - b * (y - yPeak) ** 2;
const fx0 = -2 * a * (x0 - xPeak);
const fy0 = -2 * b * (y0 - yPeak);
const z0 = f(x0, y0);

// assi coordinati (grafite)
const origin = proj(0, 0, 0);
const xTip = proj(2.6, 0, 0);
const yTip = proj(0, 4.7, 0);
const zTip = proj(0, 0, 3.2);

style({ stroke: cAxis, width: 0.8 });
arrow(origin, xTip, { headSize: 0.14 });
arrow(origin, yTip, { headSize: 0.14 });
arrow(origin, zTip, { headSize: 0.14 });

// superficie grafico di f (blu)
const nEdge = 40;
const surfPts = [
  ...linspace(yMin, yMax, nEdge).map(y => proj(xMax, y, f(xMax, y))),
  ...linspace(xMax, xMin, nEdge).map(x => proj(x, yMax, f(x, yMax))),
  ...linspace(yMax, yMin, nEdge).map(y => proj(xMin, y, f(xMin, y))),
  ...linspace(xMin, xMax, nEdge).map(x => proj(x, yMin, f(x, yMin))),
];
polygon(surfPts, {
  fill: "#dbeafe",
  fillOpacity: 0.55,
  stroke: cSurf,
  width: 0.8,
  join: "round",
});

// curve sezione f(x, y0) (bordeaux) e f(x0, y) (viola)
parametric(x => proj(x, y0, f(x, y0)), xMin, xMax, {
  stroke: cSecX,
  width: 1.25,
  samples: 80,
});
parametric(y => proj(x0, y, f(x0, y)), yMin, yMax, {
  stroke: cSecY,
  width: 1.25,
  samples: 80,
});

// rette tangenti in (x0, y0) (verde)
const tangX0 = proj(x0 - 1.05, y0, z0 - 1.05 * fx0);
const tangX1 = proj(x0 + 1.2, y0, z0 + 1.2 * fx0);
line(tangX0, tangX1, { stroke: cTang, width: 1.05 });

const tangY0 = proj(x0, y0 - 1.5, z0 - 1.5 * fy0);
const tangY1 = proj(x0, y0 + 1.9, z0 + 1.9 * fy0);
line(tangY0, tangY1, { stroke: cTang, width: 1.05 });

// punto sulla superficie e proiezione su P0 (ambra)
const Q0 = proj(x0, y0, z0);
const P0 = proj(x0, y0, 0);
line(Q0, P0, { stroke: cParam, width: 0.7, dash: "dash-dotted" });
circle(Q0, 0.055, { fill: cParam, stroke: "white", width: 0.6 });
circle(P0, 0.05, { fill: cParam, stroke: null });

// linee guida per le etichette
const lCurveX = [3.4, 3.22];
line(lCurveX, proj(0.65, y0, f(0.65, y0)), { stroke: cSecX, width: 0.55 });

const lSurf = [4.7, 2.92];
line(lSurf, proj(0.55, 4.2, f(0.55, 4.2)), { stroke: cSurf, width: 0.55 });

const lTangY = [4.7, 2.38];
line(lTangY, proj(x0, y0 + 1.75, z0 + 1.75 * fy0), { stroke: cTang, width: 0.55 });

const lCurveY = [4.7, 1.78];
line(lCurveY, proj(x0, 4.3, f(x0, 4.3)), { stroke: cSecY, width: 0.55 });

// etichette abbinate ai colori
label("$x$", xTip, { anchor: "below-left", dx: -0.05, dy: -0.05, size: 9.5, color: cAxis });
label("$y$", yTip, { anchor: "right", dx: 0.08, size: 9.5, color: cAxis });
label("$P_0$", P0, { anchor: "below", dy: -0.08, size: 9.5, color: cParam });

label("grafico di $f(x, y_0)$", lCurveX, { anchor: "above-right", dx: 0.04, dy: 0.03, size: 8.5, color: cSecX });
label("grafico di $f$", lSurf, { anchor: "right", dx: 0.06, size: 8.5, color: cSurf });
label("retta tang. al \\ grafico di $f(x_0, y)$", lTangY, { anchor: "right", dx: 0.06, size: 8.5, color: cTang });
label("grafico di $f(x_0, y)$", lCurveY, { anchor: "right", dx: 0.06, size: 8.5, color: cSecY });
```)
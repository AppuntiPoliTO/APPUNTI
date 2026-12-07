// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const vx = [-0.55, -0.55];
const vy = [1.0, 0.0];
const vz = [0.0, 1.0];

function project(origin, X, Y, Z) {
  return [
    origin[0] + X * vx[0] + Y * vy[0] + Z * vz[0],
    origin[1] + X * vx[1] + Y * vy[1] + Z * vz[1]
  ];
}

function surfacePolygon(origin, xMin, xMax, yMin, yMax, fn, nx = 24, ny = 40) {
  const pts = [];
  for (const y of linspace(yMin, yMax, ny)) pts.push(project(origin, xMax, y, fn(xMax, y)));
  for (const x of linspace(xMax, xMin, nx).slice(1)) pts.push(project(origin, x, yMax, fn(x, yMax)));
  for (const y of linspace(yMax, yMin, ny).slice(1)) pts.push(project(origin, xMin, y, fn(xMin, y)));
  for (const x of linspace(xMin, xMax, nx).slice(1, -1)) pts.push(project(origin, x, yMin, fn(x, yMin)));
  return pts;
}

// Assi cartesiani (sinistra)
const O1 = [1.5, 1.35];
const axZ = arrow(O1, project(O1, 0, 0, 2.75), { stroke: "#222", width: 0.85, headSize: 0.14 });
const axY = arrow(O1, project(O1, 0, 3.3, 0), { stroke: "#222", width: 0.85, headSize: 0.14 });
const axX = arrow(O1, project(O1, 2.2, 0, 0), { stroke: "#222", width: 0.85, headSize: 0.14 });
circle(O1, 0.035, { fill: "#222", stroke: null });

label("$z$", axZ.north, { anchor: "left", dx: -0.08, dy: -0.06 });
label("$y$", axY.east, { anchor: "right", dx: 0.06 });
label("$x$", axX.sw, { anchor: "below-left", dx: -0.04, dy: -0.04 });

const x1Min = 0.35, x1Max = 1.7;
const y1Min = 1.0, y1Max = 3.05;

function f1(X, Y) {
  const u = (Y - y1Min) / (y1Max - y1Min);
  const v = (X - x1Min) / (x1Max - x1Min);
  return 1.85 + 0.16 * Math.sin(2 * Math.PI * u) + 0.12 * (1 - v) - 0.08 * Math.sin(Math.PI * v);
}

// Dominio D (sinistra)
const bl1 = project(O1, x1Min, y1Min, 0);
const br1 = project(O1, x1Min, y1Max, 0);
const fr1 = project(O1, x1Max, y1Max, 0);
const fl1 = project(O1, x1Max, y1Min, 0);
polygon([fl1, fr1, br1, bl1], {
  fill: "#d9e8f6",
  fillOpacity: 0.45,
  stroke: "#1f4e79",
  width: 0.8
});
label("$D$", mid(fr1, br1, 0.45), { anchor: "below-right", dx: 0.1, dy: -0.04 });

// Punti in D
const dots1 = [
  [0.75, 1.3], [0.95, 1.45], [1.2, 1.25], [1.45, 1.4],
  [0.75, 1.85], [0.9, 2.15], [1.4, 1.15]
];
for (const [dx, dy] of dots1) {
  circle(project(O1, dx, dy, 0), 0.024, { fill: "#4a86c8", stroke: null });
}

const x0 = 1.05, y0 = 1.65;
const z0 = f1(x0, y0);
const pXY = project(O1, x0, y0, 0);
const pSurf = project(O1, x0, y0, z0);
const pZ = [O1[0], pSurf[1]];

circle(pXY, 0.04, { fill: "#1b5e9e", stroke: null });
label("$(x, y)$", pXY, { anchor: "below-right", dx: 0.05, dy: -0.03, size: 8.5 });

// Proiezioni verticali ai bordi anteriori
line(fl1, project(O1, x1Max, y1Min, f1(x1Max, y1Min)), { stroke: "#555", width: 0.55, dash: "dashed" });
line(fr1, project(O1, x1Max, y1Max, f1(x1Max, y1Max)), { stroke: "#555", width: 0.55, dash: "dashed" });

// Superficie grafico di f (sinistra)
const surf1 = surfacePolygon(O1, x1Min, x1Max, y1Min, y1Max, f1);
polygon(surf1, {
  fill: linearGradient(["#dcebf7", "#f2f7fc"], { angle: 65 }),
  fillOpacity: 0.78,
  stroke: "#1b5e9e",
  width: 0.9
});

// Proiezioni del punto (x, y, f(x, y))
line(pXY, pSurf, { stroke: "#555", width: 0.55, dash: "dashed" });
line(pSurf, pZ, { stroke: "#555", width: 0.55, dash: "dashed" });
circle(pZ, 0.025, { fill: "#222", stroke: null });
circle(pSurf, 0.042, { fill: "#1b5e9e", stroke: null });

label("$z$", pZ, { anchor: "left", dx: -0.08 });
label("$(x, y, f(x, y))$", pSurf, { anchor: "right", dx: 0.07, size: 8.5 });

// Schema grafico di f (destra)
const O2 = [6.55, 1.25];
const x2Min = 0.0, x2Max = 1.45;
const y2Min = 0.0, y2Max = 2.15;

function f2(X, Y) {
  const u = (Y - y2Min) / (y2Max - y2Min);
  const v = (X - x2Min) / (x2Max - x2Min);
  return 1.95 + 0.24 * Math.sin(2 * Math.PI * u + 0.35) + 0.12 * (1 - v);
}

// Dominio D (destra)
const bl2 = project(O2, x2Min, y2Min, 0);
const br2 = project(O2, x2Min, y2Max, 0);
const fr2 = project(O2, x2Max, y2Max, 0);
const fl2 = project(O2, x2Max, y2Min, 0);
polygon([fl2, fr2, br2, bl2], {
  fill: "#d9e8f6",
  fillOpacity: 0.45,
  stroke: "#1f4e79",
  width: 0.8
});
label("$D$", project(O2, 0.725, 1.075, 0), { anchor: "center" });

// Spigoli verticali posteriori
line(bl2, project(O2, x2Min, y2Min, f2(x2Min, y2Min)), { stroke: "#666", width: 0.55 });
line(br2, project(O2, x2Min, y2Max, f2(x2Min, y2Max)), { stroke: "#666", width: 0.55 });

// Superficie grafico di f (destra)
const surf2 = surfacePolygon(O2, x2Min, x2Max, y2Min, y2Max, f2);
polygon(surf2, {
  fill: linearGradient(["#dcebf7", "#f2f7fc"], { angle: 65 }),
  fillOpacity: 0.85,
  stroke: "#1b5e9e",
  width: 0.9
});

// Tratteggio sulla superficie
for (const y of linspace(y2Min + 0.22, y2Max - 0.22, 8)) {
  const curve = linspace(x2Min, x2Max, 20).map(x => project(O2, x, y, f2(x, y)));
  polyline(curve, { stroke: "#4a86c8", width: 0.5 });
}

// Spigoli verticali anteriori
line(fl2, project(O2, x2Max, y2Min, f2(x2Max, y2Min)), { stroke: "#555", width: 0.65 });
line(fr2, project(O2, x2Max, y2Max, f2(x2Max, y2Max)), { stroke: "#555", width: 0.65 });

// Richiamo punto sulla superficie
const pSurf2 = project(O2, 0.55, 1.35, f2(0.55, 1.35));
const pLabel2 = [8.15, 3.62];
circle(pSurf2, 0.035, { fill: "#1b5e9e", stroke: null });
line(pSurf2, pLabel2, { stroke: "#444", width: 0.55 });
label("$(x, y, f(x, y))$", pLabel2, { anchor: "above", dy: 0.05, size: 9 });

// Richiamo "Grafico di f"
const pSurfG = project(O2, 1.05, 0.55, f2(1.05, 0.55));
const pGraphLabel = [6.3, -0.15];
circle(pSurfG, 0.035, { fill: "#1b5e9e", stroke: null });
bezier(pSurfG[0], pSurfG[1], 5.3, 2.35, 5.15, 0.1, pGraphLabel[0], pGraphLabel[1], {
  stroke: "#444",
  width: 0.55
});
label("Grafico di $f$", pGraphLabel, { anchor: "right", dx: 0.08, size: 9.5 });
```)

// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const vx0 = -0.55;
const vx1 = -0.45;
const R = 1.8;
const O = [2.6, 2.0];

const cAxis = "#334155";
const cDom  = "#1d4ed8";
const cSurf = "#15803d";
const cParam = "#475569";

function project(X, Y, Z) {
  return [
    O[0] + R * (X * vx0 + Y),
    O[1] + R * (X * vx1 + Z)
  ];
}

function norm3(v) {
  const len = Math.hypot(v[0], v[1], v[2]);
  return [v[0] / len, v[1] / len, v[2] / len];
}

const e1 = norm3([vx0, 1, 0]);
const e2 = norm3([vx1, -vx0 * vx1, 1 + vx0 * vx0]);

const phiRight = Math.atan2(1, vx0);
const phiLeft = Math.atan2(-1, -vx0);

const basePts = linspace(0, 2 * Math.PI, 100).map(phi =>
  project(Math.cos(phi), Math.sin(phi), 0)
);
const frontArc = linspace(phiLeft, phiRight, 50).map(phi =>
  project(Math.cos(phi), Math.sin(phi), 0)
);
const backArc = linspace(phiRight, phiLeft + 2 * Math.PI, 50).map(phi =>
  project(Math.cos(phi), Math.sin(phi), 0)
);
const silhouette = linspace(0, Math.PI, 60).map(t => {
  const ct = Math.cos(t), st = Math.sin(t);
  return project(ct * e1[0] + st * e2[0], ct * e1[1] + st * e2[1], ct * e1[2] + st * e2[2]);
});

const pX1 = project(1, 0, 0);
const pY1 = project(0, 1, 0);
const pZ1 = project(0, 0, 1);

// Dominio D sul piano xy (blu)
polygon(basePts, { fill: "#dbeafe", fillOpacity: 0.55, stroke: null });

// Tratti interni degli assi
line(O, pX1, { stroke: cAxis, width: 0.7, dash: "dashed" });
line(O, pY1, { stroke: cAxis, width: 0.7, dash: "dashed" });
line(O, pZ1, { stroke: cAxis, width: 0.7, dash: "dashed" });
circle(O, 0.035, { fill: cAxis, stroke: null });

// Bordo posteriore del disco D
polyline(backArc, { stroke: cDom, width: 0.75, dash: "dashed" });

// Calotta semisferica (verde-teal)
const domePoly = [...silhouette, ...frontArc];
polygon(domePoly, {
  fill: radialGradient(["#dcfce7", "#dcfce7", "#15803d"], { center: [0.38, 0.7], radius: 0.65 }),
  fillOpacity: 0.42,
  stroke: null
});
polyline(silhouette, { stroke: cSurf, width: 1.0 });
polyline(frontArc, { stroke: cDom, width: 1.0 });

// Tratti esterni degli assi
const axX = arrow(pX1, project(2.2, 0, 0), { stroke: cAxis, width: 0.85, headSize: 0.14 });
const axY = arrow(pY1, project(0, 2.35, 0), { stroke: cAxis, width: 0.85, headSize: 0.14 });
const axZ = arrow(pZ1, project(0, 0, 2.05), { stroke: cAxis, width: 0.85, headSize: 0.14 });

circle(pX1, 0.04, { fill: cParam, stroke: null });
circle(pY1, 0.04, { fill: cParam, stroke: null });
circle(pZ1, 0.04, { fill: cParam, stroke: null });

// Etichette assi e intercette unitarie
label("$x$", axX.sw, { anchor: "below-left", dx: -0.04, dy: -0.04, color: cAxis });
label("$y$", axY.east, { anchor: "right", dx: 0.07, color: cAxis });
label("$z$", axZ.north, { anchor: "above-right", dx: 0.08, dy: -0.06, color: cAxis });
label("$1$", pX1, { anchor: "below-right", dx: 0.06, dy: -0.05, size: 8.5, color: cParam });
label("$1$", pY1, { anchor: "below-right", dx: 0.06, dy: -0.05, size: 8.5, color: cParam });

// Richiamo "grafico" (verde-teal)
const pDome = project(0.25, 0.55, Math.sqrt(1 - 0.25 * 0.25 - 0.55 * 0.55));
const pGraf = [4.85, 3.7];
circle(pDome, 0.038, { fill: cSurf, stroke: null });
line(pDome, pGraf, { stroke: cSurf, width: 0.65 });
label("grafico", pGraf, { anchor: "right", dx: 0.08, size: 9.5, color: cSurf });

// Richiamo dominio D (blu)
const pDisk = project(0.55, 0.45, 0);
const pDom = [4.25, 0.85];
circle(pDisk, 0.038, { fill: cDom, stroke: null });
bezier(pDisk[0], pDisk[1], 3.4, 1.15, 3.75, 0.85, pDom[0], pDom[1], {
  stroke: cDom,
  width: 0.65
});
label("$D$", pDom, { anchor: "right", dx: 0.08, size: 9.5, color: cDom });
```)
// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const cAxis = "#334155";
const cDom  = "#1d4ed8";
const cLvl  = "#15803d";
const cParam = "#475569";
const cVal  = "#b91c1c";

// --- Figura sinistra: curve di livello nel piano xy ---
const C1 = [1.35, 3.15];
const rInner = 0.32;
const rOne = 0.65;
const rTwo = 1.30;

arrow([C1[0] - 1.45, C1[1]], [C1[0] + 1.65, C1[1]], { stroke: cAxis, width: 0.65, headSize: 0.11 });
arrow([C1[0], C1[1] - 1.45], [C1[0], C1[1] + 1.55], { stroke: cAxis, width: 0.65, headSize: 0.11 });

circle(C1, rTwo, { stroke: cLvl, width: 0.9, fill: "#dcfce7", fillOpacity: 0.32 });
circle(C1, rOne, { stroke: cLvl, width: 0.9 });
circle(C1, rInner, { stroke: cLvl, width: 0.75 });
circle(C1, 0.048, { fill: cVal, stroke: null });

const pArr1Start = vadd(C1, polar(1.62, 62));
const pArr1End = vadd(C1, polar(rOne + 0.05, 58));
arrow(pArr1Start, pArr1End, { stroke: cLvl, width: 0.65, headSize: 0.10 });
label("$c = 1$", pArr1Start, { anchor: "above-right", dx: 0.04, dy: 0.02, size: 8.5, color: cLvl });

const pArr4Start = vadd(C1, polar(1.85, 43));
const pArr4End = vadd(C1, polar(rTwo + 0.05, 42));
arrow(pArr4Start, pArr4End, { stroke: cLvl, width: 0.65, headSize: 0.10 });
label("$c = 4$", pArr4Start, { anchor: "above-right", dx: 0.04, dy: 0.02, size: 8.5, color: cLvl });

label("$1$", vadd(C1, polar(rOne, 30)), { anchor: "above-right", dx: 0.04, dy: 0.02, size: 8, color: cParam });
label("$2$", vadd(C1, polar(rTwo, 18)), { anchor: "above-right", dx: 0.06, dy: 0.02, size: 8, color: cParam });
label("$sqrt(c)$", [C1[0] + rTwo, C1[1]], { anchor: "below-right", dx: 0.05, dy: -0.06, size: 8.5, color: cParam });

// --- Figura destra: paraboloide z = x^2 + y^2 e piano z = c ---
const O2 = [6.35, 1.30];
const vx0 = -0.50;
const vx1 = -0.38;
const a = 1.60;
const k = -vx1 / (2 * a);

const rC = 1.00;
const zC = a * rC * rC;
const rMax = 1.32;
const zMax = a * rMax * rMax;

function proj(X, Y, Z) {
  return [
    O2[0] + X * vx0 + Y,
    O2[1] + X * vx1 + Z
  ];
}

function silRoots(r) {
  const A = vx0 * vx0 + 1;
  const B = 2 * vx0 * k;
  const C = k * k - r * r;
  const disc = Math.sqrt(B * B - 4 * A * C);
  return [(-B - disc) / (2 * A), (-B + disc) / (2 * A)];
}

function silPoint(Y) {
  const X = vx0 * Y + k;
  const Z = a * (X * X + Y * Y);
  return proj(X, Y, Z);
}

function circleArc(r, z, a0, a1, n = 40) {
  return linspace(a0, a1, n).map(t => proj(r * Math.cos(t), r * Math.sin(t), z));
}

const phiLeft = Math.atan2(-1, -vx0);
const phiRight = Math.atan2(1, vx0);

const [yCLeft, yCRight] = silRoots(rC);
const phiCLeft = Math.atan2(yCLeft, vx0 * yCLeft + k);
const phiCRight = Math.atan2(yCRight, vx0 * yCRight + k);

const [yMaxLeft, yMaxRight] = silRoots(rMax);
const phiMaxLeft = Math.atan2(yMaxLeft, vx0 * yMaxLeft + k);
const phiMaxRight = Math.atan2(yMaxRight, vx0 * yMaxRight + k);

// Circonferenze proiettate sul piano xy (curva di livello c in verde)
polygon(circleArc(rC, 0, 0, 2 * Math.PI, 60), { fill: "#dcfce7", fillOpacity: 0.42, stroke: null });
polyline(circleArc(1.30, 0, 0, 2 * Math.PI, 70), { stroke: "#dcfce7", width: 0.65 });
polyline(circleArc(rC, 0, 0, 2 * Math.PI, 70), { stroke: cLvl, width: 0.95 });
polyline(circleArc(0.55, 0, 0, 2 * Math.PI, 50), { stroke: "#dcfce7", width: 0.65 });

// Assi x e y sul piano di base
line(O2, proj(2.2, 0, 0), { stroke: cAxis, width: 0.7 });
line(O2, proj(0, 2.2, 0), { stroke: cAxis, width: 0.7 });
circle(O2, 0.032, { fill: cAxis, stroke: null });

// Cilindro verticale di proiezione da z = c a z = 0 (ambra)
const pCylLTop = proj(rC * Math.cos(phiLeft), rC * Math.sin(phiLeft), zC);
const pCylLBot = proj(rC * Math.cos(phiLeft), rC * Math.sin(phiLeft), 0);
const pCylRTop = proj(rC * Math.cos(phiRight), rC * Math.sin(phiRight), zC);
const pCylRBot = proj(rC * Math.cos(phiRight), rC * Math.sin(phiRight), 0);
line(pCylLTop, pCylLBot, { stroke: cParam, width: 0.65, dash: "dashed" });
line(pCylRTop, pCylRBot, { stroke: cParam, width: 0.65, dash: "dashed" });

const phiP = rad(32);
const Xp = rC * Math.cos(phiP), Yp = rC * Math.sin(phiP);
const pC = proj(Xp, Yp, zC);
const p0 = proj(Xp, Yp, 0);
line(pC, p0, { stroke: cParam, width: 0.8 });

// Parte inferiore del paraboloide (z <= c)
const lowerSil = linspace(yCLeft, yCRight, 40).map(silPoint);
const frontArcCRev = circleArc(rC, zC, phiCRight, phiCLeft, 40);
polygon([...lowerSil, ...frontArcCRev], {
  fill: linearGradient(["#dbeafe", "#dbeafe"], { angle: 15 }),
  fillOpacity: 0.55,
  stroke: null
});

for (const rLvl of [0.55, 0.80]) {
  const zLvl = a * rLvl * rLvl;
  polyline(circleArc(rLvl, zLvl, phiRight, phiLeft + 2 * Math.PI, 35), {
    stroke: "#dbeafe",
    width: 0.5,
    dash: "dashed"
  });
  polyline(circleArc(rLvl, zLvl, phiLeft, phiRight, 35), {
    stroke: cDom,
    width: 0.65
  });
}

// Tratto inferiore asse z
const pCenterC = proj(0, 0, zC);
line(O2, pCenterC, { stroke: cAxis, width: 0.65 });

// Piano secante z = c
const pPlane = [
  proj(1.35, -1.95, zC),
  proj(1.35, 1.95, zC),
  proj(-1.35, 1.95, zC),
  proj(-1.35, -1.95, zC)
];
polygon(pPlane, {
  fill: "#f1f5f9",
  fillOpacity: 0.32,
  stroke: cVal,
  width: 0.75
});

// Parte superiore del paraboloide (z >= c)
const frontArcC = circleArc(rC, zC, phiCLeft, phiCRight, 40);
const rightSilUp = linspace(yCRight, yMaxRight, 25).map(silPoint);
const backArcMax = circleArc(rMax, zMax, phiMaxRight, phiMaxLeft + 2 * Math.PI, 45);
const leftSilDown = linspace(yMaxLeft, yCLeft, 25).map(silPoint);
polygon([...frontArcC, ...rightSilUp, ...backArcMax, ...leftSilDown], {
  fill: linearGradient(["#dbeafe", "#dbeafe"], { angle: 15 }),
  fillOpacity: 0.55,
  stroke: null
});

// Sezione a quota z = c (evidenziata verde)
polyline(circleArc(rC, zC, phiRight, phiLeft + 2 * Math.PI, 40), {
  stroke: cLvl,
  width: 0.6,
  dash: "dashed"
});
polyline(circleArc(rC, zC, phiLeft, phiRight, 40), {
  stroke: cLvl,
  width: 1.05
});

// Anello superiore e bordo del paraboloide
const rUp = 1.18;
const zUp = a * rUp * rUp;
polyline(circleArc(rUp, zUp, phiRight, phiLeft + 2 * Math.PI, 40), {
  stroke: "#dbeafe",
  width: 0.5,
  dash: "dashed"
});
polyline(circleArc(rUp, zUp, phiLeft, phiRight, 40), {
  stroke: cDom,
  width: 0.65
});

polyline(circleArc(rMax, zMax, 0, 2 * Math.PI, 70), { stroke: cDom, width: 0.9 });
polyline(linspace(yMaxLeft, yMaxRight, 60).map(silPoint), { stroke: cDom, width: 0.95 });

// Tratto superiore asse z
const axZ2 = arrow(pCenterC, proj(0, 0, 3.55), { stroke: cAxis, width: 0.85, headSize: 0.14 });
circle(pCenterC, 0.04, { fill: cVal, stroke: null });
circle(pC, 0.042, { fill: cLvl, stroke: null });
circle(p0, 0.042, { fill: cLvl, stroke: null });

// Etichette figura destra
label("$z$", axZ2.north, { anchor: "right", dx: 0.08, dy: -0.05, color: cAxis });
label("$c$", pCenterC, { anchor: "above-right", dx: 0.06, dy: 0.04, size: 8.5, color: cVal });
label("$sqrt(c)$", [5.75, 0.66], { anchor: "below", dy: -0.04, size: 8.5, color: cParam });

bezier(p0[0], p0[1], 6.65, 0.55, 7.05, 0.48, 7.45, 0.48, { stroke: cLvl, width: 0.6 });
label("Su questa circonf.", [7.52, 0.55], { anchor: "right", dx: 0.05, size: 8.5, color: cLvl });
label("$f$ vale $c$", [7.52, 0.22], { anchor: "right", dx: 0.05, size: 8.5, color: cLvl });
```)
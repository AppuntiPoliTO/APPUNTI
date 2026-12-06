// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const cx = 3.2;
const yc = 1.45;
const yz = 3.15;
const yd = 4.65;
const yw = 2.95;
const y0 = -0.8;

const r0 = 0.98;
const alpha = 0.35;
const k = 0.32;

const radius = y => r0 * Math.sqrt(1 + alpha * (y - yw) ** 2);
const ryOf = r => k * r;

const rBot = radius(yc);
const ryBot = ryOf(rBot);
const rSlice = radius(yz);
const rySlice = ryOf(rSlice);
const rTop = radius(yd);
const ryTop = ryOf(rTop);

const colMain = "#1d4ed8";
const colSlice = "#15803d";
const colPlane = "#475569";
const colGuide = "#475569";
const colAxis = "#334155";

// Assi cartesiani 3D
const O = [0, 0];
const xEnd = polar(1.75, -135, O);
const yEnd = [5.6, 0];
const zEnd = [0, 5.45];

style({ stroke: colAxis, width: 0.75 });
arrow(O, xEnd, { headSize: 0.14 });
arrow(O, yEnd, { headSize: 0.14 });
arrow(O, zEnd, { headSize: 0.14 });

// Proiezione Dz sul piano xy
ellipse(cx, y0, rSlice, rySlice, {
  fill: "#dcfce7",
  fillOpacity: 0.5,
  stroke: colSlice,
  width: 0.95
});

const px = cx + 0.08;
const pySlice = yz + 0.04;
const pyProj = y0 + 0.04;

const dzLeaderEnd = [cx + 1.02, y0 - 0.44];
bezier(cx + 0.32, y0 - 0.1, cx + 0.52, y0 - 0.4, dzLeaderEnd[0], dzLeaderEnd[1], {
  stroke: colSlice,
  width: 0.65
});

// Tacche e linee di livello su z
for (const [yVal, rVal] of [[yc, rBot], [yd, rTop]]) {
  line(-0.07, yVal, 0.07, yVal, { stroke: colGuide, width: 0.75 });
  line(0, yVal, cx - rVal, yVal, { stroke: colGuide, width: 0.55, dash: "dashed" });
}
line(-0.07, yz, 0.07, yz, { stroke: colSlice, width: 0.85 });

// Parte inferiore del dominio Omega
const lowerPts = [
  ...linspace(yc, yz, 30).map(y => [cx - radius(y), y]),
  ...linspace(180, 0, 40).map(a => [cx + rSlice * Math.cos(rad(a)), yz + rySlice * Math.sin(rad(a))]),
  ...linspace(yz, yc, 30).map(y => [cx + radius(y), y]),
  ...linspace(360, 180, 40).map(a => [cx + rBot * Math.cos(rad(a)), yc + ryBot * Math.sin(rad(a))])
];
polygon(lowerPts, { fill: "#dbeafe", fillOpacity: 0.35, stroke: null });

parametric(
  a => [cx + rBot * Math.cos(rad(a)), yc + ryBot * Math.sin(rad(a))],
  0, 180,
  { samples: 50, stroke: colMain, width: 0.65, dash: "dashed", strokeOpacity: 0.55 }
);
parametric(
  a => [cx + rBot * Math.cos(rad(a)), yc + ryBot * Math.sin(rad(a))],
  180, 360,
  { samples: 50, stroke: colMain, width: 1.0 }
);
parametric(y => [cx - radius(y), y], yc, yz, { samples: 40, stroke: colMain, width: 1.0 });
parametric(y => [cx + radius(y), y], yc, yz, { samples: 40, stroke: colMain, width: 1.0 });

// Proiezioni verticali dalla sezione a Dz
line(cx - rSlice, yz, cx - rSlice, y0, { stroke: colSlice, width: 0.6, dash: "dashed" });
line(cx + rSlice, yz, cx + rSlice, y0, { stroke: colSlice, width: 0.6, dash: "dashed" });
line(px, pySlice, px, pyProj, { stroke: colGuide, width: 0.65, dash: "densely-dashed" });
circle(px, pyProj, 0.048, { fill: colSlice, stroke: null });

// Piano orizzontale a quota z
const uX = polar(1, -135);
const planeOff = vmul(uX, 0.72);
const xL = -0.95;
const xR = 5.35;

const pBL = [xL - planeOff[0], yz - planeOff[1]];
const pBR = [xR - planeOff[0], yz - planeOff[1]];
const pFR = [xR + planeOff[0], yz + planeOff[1]];
const pFL = [xL + planeOff[0], yz + planeOff[1]];

polygon([pBL, pBR, pFR, pFL], { fill: "#e2e8f0", fillOpacity: 0.35, stroke: null });

const yBack = pBL[1];
const rBack = radius(yBack);
line(pBL, [cx - rBack, yBack], { stroke: colPlane, width: 0.7 });
line([cx - rBack, yBack], [cx + rBack, yBack], {
  stroke: colPlane,
  width: 0.55,
  dash: "dashed",
  strokeOpacity: 0.45
});
line([cx + rBack, yBack], pBR, { stroke: colPlane, width: 0.7 });
polyline([pBL, pFL, pFR, pBR], { stroke: colPlane, width: 0.7 });

// Sezione tratteggiata a quota z
ellipse(cx, yz, rSlice, rySlice, {
  fill: "#dcfce7",
  fillOpacity: 0.48,
  stroke: colSlice,
  width: 1.1
});

const mHatch = 0.5;
const cMax = Math.sqrt(rySlice ** 2 + (mHatch * rSlice) ** 2);
const A = 1 / rSlice ** 2 + mHatch ** 2 / rySlice ** 2;
for (let cLine = -0.5; cLine <= 0.501; cLine += 0.1) {
  if (Math.abs(cLine) >= cMax) continue;
  const B = (2 * mHatch * cLine) / rySlice ** 2;
  const C = cLine ** 2 / rySlice ** 2 - 1;
  const disc = B ** 2 - 4 * A * C;
  if (disc > 0) {
    const dx1 = (-B - Math.sqrt(disc)) / (2 * A);
    const dx2 = (-B + Math.sqrt(disc)) / (2 * A);
    line(cx + dx1, yz + mHatch * dx1 + cLine, cx + dx2, yz + mHatch * dx2 + cLine, {
      stroke: colSlice,
      width: 0.5,
      strokeOpacity: 0.75
    });
  }
}

circle(px, pySlice, 0.048, { fill: colSlice, stroke: null });

// Parte superiore del dominio Omega
const upperPts = [
  ...linspace(yz, yd, 30).map(y => [cx - radius(y), y]),
  ...linspace(180, 0, 40).map(a => [cx + rTop * Math.cos(rad(a)), yd + ryTop * Math.sin(rad(a))]),
  ...linspace(yd, yz, 30).map(y => [cx + radius(y), y]),
  ...linspace(360, 180, 40).map(a => [cx + rSlice * Math.cos(rad(a)), yz + rySlice * Math.sin(rad(a))])
];
polygon(upperPts, { fill: "#dbeafe", fillOpacity: 0.35, stroke: null });

parametric(y => [cx - radius(y), y], yz, yd, { samples: 40, stroke: colMain, width: 1.0 });
parametric(y => [cx + radius(y), y], yz, yd, { samples: 40, stroke: colMain, width: 1.0 });

ellipse(cx, yd, rTop, ryTop, {
  fill: "#dbeafe",
  fillOpacity: 0.42,
  stroke: colMain,
  width: 1.0
});

// Etichette
label("$d$", [0, yd], { anchor: "left", dx: -0.1, color: colGuide });
label("$z$", [0, yz], { anchor: "left", dx: -0.1, color: colSlice });
label("$c$", [0, yc], { anchor: "left", dx: -0.1, color: colGuide });
label("$Omega$", [cx + rTop + 0.15, yd + 0.15], { anchor: "above-right", dx: 0.05, dy: 0.05, color: colMain });
label("$D_z$", dzLeaderEnd, { anchor: "right", dx: 0.08, color: colSlice });
```)
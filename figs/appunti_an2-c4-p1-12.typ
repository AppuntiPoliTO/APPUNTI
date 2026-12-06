// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const R = 2.15;
const z0 = 0.56;
const sinT = 0.28;
const cosT = Math.sqrt(1 - sinT ** 2);

const ryEq = R * sinT;
const rZ = R * Math.sqrt(1 - z0 ** 2);
const ryZ = rZ * sinT;
const yZ = z0 * R * cosT;

const colMain = "#1d4ed8";
const colSlice = "#15803d";
const colPlane = "#475569";
const colAxis = "#334155";
const colTick = "#475569";

// Sfondo della sfera
circle(0, 0, R, { fill: "#dbeafe", fillOpacity: 0.22, stroke: null });

// Equatore sul piano xy
parametric(
  a => [R * Math.cos(rad(a)), ryEq * Math.sin(rad(a))],
  0, 180,
  { samples: 60, stroke: colMain, width: 0.65, dash: "dashed", strokeOpacity: 0.6 }
);
parametric(
  a => [R * Math.cos(rad(a)), ryEq * Math.sin(rad(a))],
  180, 360,
  { samples: 60, stroke: colMain, width: 0.85 }
);

// Proiezione Dz tratteggiata nel piano xy
ellipse(0, 0, rZ, ryZ, {
  fill: "#dcfce7",
  fillOpacity: 0.55,
  stroke: colSlice,
  width: 0.9
});

const mHatch = 0.55;
const cMax = Math.sqrt(ryZ ** 2 + (mHatch * rZ) ** 2);
const A = 1 / rZ ** 2 + mHatch ** 2 / ryZ ** 2;
for (let cLine = -cMax + 0.08; cLine <= cMax - 0.08; cLine += 0.12) {
  const B = (2 * mHatch * cLine) / ryZ ** 2;
  const C = cLine ** 2 / ryZ ** 2 - 1;
  const disc = B ** 2 - 4 * A * C;
  if (disc > 0) {
    const dx1 = (-B - Math.sqrt(disc)) / (2 * A);
    const dx2 = (-B + Math.sqrt(disc)) / (2 * A);
    line(dx1, mHatch * dx1 + cLine, dx2, mHatch * dx2 + cLine, {
      stroke: colSlice,
      width: 0.5,
      strokeOpacity: 0.72
    });
  }
}

// Assi cartesiani
const uX = polar(1, -145);
arrow(vmul(uX, -1.95), vmul(uX, 2.85), { stroke: colAxis, width: 0.7, headSize: 0.13 });
arrow([-2.35, 0], [3.2, 0], { stroke: colAxis, width: 0.7, headSize: 0.13 });
arrow([0, -2.75], [0, 2.75], { stroke: colAxis, width: 0.7, headSize: 0.13 });

// Linee di proiezione verticali dalla sezione a Dz
line(-rZ, yZ, -rZ, 0, { stroke: colSlice, width: 0.65, dash: "dashed" });
line(rZ, yZ, rZ, 0, { stroke: colSlice, width: 0.65, dash: "dashed" });

// Piano orizzontale a quota z
const planeOff = vmul(uX, 0.72);
const xHalf = 3.25;
const pBL = [-xHalf - planeOff[0], yZ - planeOff[1]];
const pBR = [xHalf - planeOff[0], yZ - planeOff[1]];
const pFR = [xHalf + planeOff[0], yZ + planeOff[1]];
const pFL = [-xHalf + planeOff[0], yZ + planeOff[1]];

polygon([pBL, pBR, pFR, pFL], { fill: "#e2e8f0", fillOpacity: 0.34, stroke: null });

const yBack = pBL[1];
const xSphere = Math.sqrt(R ** 2 - yBack ** 2);
line(pBL, [-xSphere, yBack], { stroke: colPlane, width: 0.7 });
line([-xSphere, yBack], [xSphere, yBack], {
  stroke: colPlane,
  width: 0.55,
  dash: "dashed",
  strokeOpacity: 0.45
});
line([xSphere, yBack], pBR, { stroke: colPlane, width: 0.7 });
polyline([pBL, pFL, pFR, pBR], { stroke: colPlane, width: 0.7 });

// Sezione circolare a quota z
ellipse(0, yZ, rZ, ryZ, {
  fill: "#dcfce7",
  fillOpacity: 0.5,
  stroke: colSlice,
  width: 1.05
});

// Contorno esterno della sfera
circle(0, 0, R, { stroke: colMain, width: 1.05 });

// Punti notevoli sull'asse z
circle(0, R, 0.055, { fill: colTick, stroke: null });
circle(0, -R, 0.055, { fill: colTick, stroke: null });
circle(0, yZ, 0.055, { fill: colSlice, stroke: null });

// Richiamo per Dz
const dzEnd = [2.45, -1.45];
bezier(0.55, -0.25, 0.95, -1.15, dzEnd[0], dzEnd[1], {
  stroke: colSlice,
  width: 0.7
});

// Etichette
label("$1$", [0, R], { anchor: "above-right", dx: 0.08, dy: 0.06, color: colTick });
label("$-1$", [0, -R], { anchor: "below-right", dx: 0.08, dy: -0.06, color: colTick });
label("$z$", [0, yZ], { anchor: "left", dx: -0.08, color: colSlice });
label("$D_z$", dzEnd, { anchor: "right", dx: 0.07, color: colSlice });
```)
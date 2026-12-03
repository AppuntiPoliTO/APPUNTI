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

const colMain = "#1e40af";
const colSlice = "#1d4ed8";
const colPlane = "#475569";
const colAxis = "#334155";

// Sfondo della sfera
circle(0, 0, R, { fill: "#93c5fd", fillOpacity: 0.08, stroke: null });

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
  fill: "#60a5fa",
  fillOpacity: 0.25,
  stroke: colSlice,
  width: 0.85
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
      strokeOpacity: 0.7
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

polygon([pBL, pBR, pFR, pFL], { fill: "#bae6fd", fillOpacity: 0.28, stroke: null });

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
  fill: "#93c5fd",
  fillOpacity: 0.22,
  stroke: colSlice,
  width: 0.95
});

// Contorno esterno della sfera
circle(0, 0, R, { stroke: colMain, width: 1.0 });

// Punti notevoli sull'asse z
circle(0, R, 0.05, { fill: colMain, stroke: null });
circle(0, -R, 0.05, { fill: colMain, stroke: null });
circle(0, yZ, 0.05, { fill: colSlice, stroke: null });

// Richiamo per Dz
const dzEnd = [2.45, -1.45];
bezier(0.55, -0.25, 0.95, -1.15, dzEnd[0], dzEnd[1], {
  stroke: colSlice,
  width: 0.65
});

// Etichette
label("$1$", [0, R], { anchor: "above-right", dx: 0.08, dy: 0.06 });
label("$-1$", [0, -R], { anchor: "below-right", dx: 0.08, dy: -0.06 });
label("$z$", [0, yZ], { anchor: "left", dx: -0.08 });
label("$D_z$", dzEnd, { anchor: "right", dx: 0.07 });
```)

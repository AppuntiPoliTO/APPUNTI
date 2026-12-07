// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const axisCol = "#334155";
const volCol = "#1d4ed8";
const baseCol = "#475569";
const alphaCol = "#b91c1c";
const betaCol = "#15803d";

// assi cartesiani 3D
const O = [0.95, 1.30];
const cx = 2.40, rx = 0.65;
const xL = cx - rx, xR = cx + rx;
const yD = 0.65, ryD = 0.20;
const yA = 1.85, ryA = 0.20;
const yB = 3.05, ryB = 0.18;

arrow(O, [O[0], 3.70], { width: 0.65, stroke: axisCol, headSize: 0.13 });
arrow(O, polar(1.25, 228, O), { width: 0.65, stroke: axisCol, headSize: 0.13 });
line(O[0], O[1], xL, O[1], { width: 0.65, stroke: axisCol });
line(xL, O[1], xR, O[1], { width: 0.55, stroke: "#64748b", dash: "dashed" });
arrow([xR, O[1]], [4.05, O[1]], { width: 0.65, stroke: axisCol, headSize: 0.13 });

// base D e proiezione cilindrica
ellipse(cx, yD, rx, ryD, { fill: "#f1f5f9", stroke: baseCol, width: 0.9 });
line(xL, yD, xL, yA, { width: 0.7, stroke: baseCol, dash: "dashed" });
line(xR, yD, xR, yA, { width: 0.7, stroke: baseCol, dash: "dashed" });

// volume Omega
path({ fill: "#dbeafe", fillOpacity: 0.5, stroke: null })
  .moveTo(xL, yA)
  .curveTo(xL, yA - (4 / 3) * ryA, xR, yA - (4 / 3) * ryA, xR, yA)
  .lineTo(xR, yB)
  .curveTo(xR, yB + 0.85, xL, yB + 0.85, xL, yB)
  .close();

for (const ix of range(4)) {
  for (const iy of range(4)) {
    const px = lerp(xL + 0.16, xR - 0.16, ix / 3) + random(-0.04, 0.04);
    const py = lerp(yA + 0.28, yB - 0.08, iy / 3) + random(-0.04, 0.04);
    circle(px, py, 0.017, { fill: volCol, stroke: null });
  }
}

// superficie inferiore alpha(x,y)
ellipse(cx, yA, rx, ryA, {
  fill: linearGradient(["#fee2e2", "#fee2e2"], { angle: 90 }),
  fillOpacity: 0.8,
  stroke: alphaCol,
  width: 0.9
});

// superficie superiore beta(x,y) e bordi laterali
parametric(
  t => [cx + rx * Math.cos(t), yB + ryB * Math.sin(t)],
  0,
  Math.PI,
  { stroke: betaCol, width: 0.6, dash: "dashed" }
);

path({
  fill: linearGradient(["#dcfce7", "#dcfce7"], { angle: 90 }),
  fillOpacity: 0.72,
  stroke: betaCol,
  width: 0.9,
  join: "round"
})
  .moveTo(xL, yB)
  .curveTo(xL, yB - (4 / 3) * ryB, xR, yB - (4 / 3) * ryB, xR, yB)
  .curveTo(xR, yB + 0.85, xL, yB + 0.85, xL, yB)
  .close();

line(xL, yA, xL, yB, { width: 0.9, stroke: volCol });
line(xR, yA, xR, yB, { width: 0.9, stroke: volCol });

// etichette figura sinistra
const leadersLeft = [
  { p1: [cx + 0.28, yB + 0.42], c: [3.02, yB + 0.54], p2: [3.35, yB + 0.55], txt: "$beta(x,y)$", col: betaCol },
  { p1: [cx + 0.22, 2.50], c: [3.00, 2.58], p2: [3.35, 2.60], txt: "$Omega$", col: volCol },
  { p1: [cx + 0.15, yA], c: [2.98, yA + 0.08], p2: [3.35, yA + 0.06], txt: "$alpha(x,y)$", col: alphaCol },
  { p1: [cx + 0.05, yD], c: [2.95, yD - 0.10], p2: [3.35, yD - 0.10], txt: "$D$", col: baseCol }
];
for (const item of leadersLeft) {
  circle(item.p1, 0.025, { fill: item.col, stroke: null });
  bezier(item.p1[0], item.p1[1], item.c[0], item.c[1], item.p2[0], item.p2[1], { width: 0.6, stroke: item.col });
  label(item.txt, item.p2, { anchor: "right", dx: 0.06, color: item.col });
}

// schema prismatico destro
const aFL = [4.90, 1.35], aFR = [6.95, 1.05], aBR = [7.85, 1.65], aBL = [5.80, 1.95];
const bFL = [4.90, 2.45], bFR = [6.95, 2.85], bBR = [7.85, 3.45], bBL = [5.80, 3.05];

path({ fill: "#dbeafe", fillOpacity: 0.42, stroke: null })
  .moveTo(aFL[0], aFL[1])
  .quadTo(5.925, 1.34, aFR[0], aFR[1])
  .lineTo(aBR[0], aBR[1])
  .lineTo(bBR[0], bBR[1])
  .quadTo(6.825, 3.39, bBL[0], bBL[1])
  .lineTo(bFL[0], bFL[1])
  .close();

for (const u of [0.22, 0.42, 0.62, 0.80]) {
  for (const v of [0.25, 0.52, 0.78]) {
    const px = lerp(aFL[0], aFR[0], u) + 0.35 + random(-0.05, 0.05);
    const yBot = lerp(aFL[1], aFR[1], u) + 0.24;
    const yTop = lerp(bFL[1], bFR[1], u) + 0.14;
    const py = lerp(yBot, yTop, v) + random(-0.04, 0.04);
    circle(px, py, 0.017, { fill: volCol, stroke: null });
  }
}

// spigoli nascosti
line(aFL[0], aFL[1], aBL[0], aBL[1], { stroke: "#64748b", width: 0.55, dash: "dashed" });
bezier(aBL[0], aBL[1], 6.825, 1.94, aBR[0], aBR[1], { stroke: "#64748b", width: 0.55, dash: "dashed" });
line(aBL[0], aBL[1], bBL[0], bBL[1], { stroke: "#64748b", width: 0.55, dash: "dashed" });

// superficie inferiore alpha
path({ fill: "#fee2e2", fillOpacity: 0.58, stroke: null })
  .moveTo(aFL[0], aFL[1])
  .quadTo(5.925, 1.34, aFR[0], aFR[1])
  .lineTo(aBR[0], aBR[1])
  .quadTo(6.825, 1.94, aBL[0], aBL[1])
  .close();
bezier(aFL[0], aFL[1], 5.925, 1.34, aFR[0], aFR[1], { stroke: alphaCol, width: 0.9 });
line(aFR[0], aFR[1], aBR[0], aBR[1], { stroke: alphaCol, width: 0.9 });

// spigoli verticali visibili
line(aFL[0], aFL[1], bFL[0], bFL[1], { stroke: volCol, width: 0.85 });
line(aFR[0], aFR[1], bFR[0], bFR[1], { stroke: volCol, width: 0.85 });
line(aBR[0], aBR[1], bBR[0], bBR[1], { stroke: volCol, width: 0.85 });

// superficie superiore beta
path({
  fill: linearGradient(["#dcfce7", "#dcfce7"], { angle: 90 }),
  fillOpacity: 0.68,
  stroke: betaCol,
  width: 0.9,
  join: "round"
})
  .moveTo(bFL[0], bFL[1])
  .quadTo(5.925, 2.79, bFR[0], bFR[1])
  .lineTo(bBR[0], bBR[1])
  .quadTo(6.825, 3.39, bBL[0], bBL[1])
  .close();

// etichette figura destra
const pB1 = [7.15, 3.12], pB2 = [7.95, 3.55];
circle(pB1, 0.025, { fill: betaCol, stroke: null });
bezier(pB1[0], pB1[1], 7.55, 3.42, pB2[0], pB2[1], { width: 0.6, stroke: betaCol });
label("$beta$", pB2, { anchor: "above-right", dx: 0.04, dy: 0.02, color: betaCol });

const pA1 = [7.05, 1.48], pA2 = [7.95, 1.40];
circle(pA1, 0.025, { fill: alphaCol, stroke: null });
bezier(pA1[0], pA1[1], 7.50, 1.48, pA2[0], pA2[1], { width: 0.6, stroke: alphaCol });
label("$alpha$", pA2, { anchor: "right", dx: 0.06, color: alphaCol });
```)
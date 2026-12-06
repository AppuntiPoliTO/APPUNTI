// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const outCol = "#1d4ed8";
const holeCol = "#b91c1c";
style({ cap: "round", join: "round" });

// contorno esterno del dominio D (orientato in senso antiorario)
const center = [2.95, 2.75];
const tilt = rad(12);
const cosT = Math.cos(tilt);
const sinT = Math.sin(tilt);

function outerPt(t) {
  const u = 2.65 * Math.cos(t) + 0.12 * Math.cos(2 * t);
  const v = 1.62 * Math.sin(t) + 0.08 * Math.sin(2 * t);
  return [
    center[0] + u * cosT - v * sinT,
    center[1] + u * sinT + v * cosT
  ];
}

parametric(outerPt, 0, 2 * Math.PI, {
  closed: true,
  samples: 240,
  fill: "#dbeafe",
  fillOpacity: 0.45,
  stroke: outCol,
  width: 1.05
});

for (const t of [1.45, 2.85, 4.6, 5.6]) {
  arrow(outerPt(t - 0.05), outerPt(t), { stroke: outCol, width: 1.05, headSize: 0.17 });
}

// buchi interni (orientati in senso orario) con tratteggio
function drawHole(c, r) {
  circle(c[0], c[1], r, { fill: "white", stroke: null });
  for (let k = 0; k < 4; k++) {
    const a0 = 180 - k * 90;
    arcArrow(c[0], c[1], r, a0, a0 - 90, { stroke: holeCol, width: 0.95, headSize: 0.13 });
  }
  const hatchDeg = 22;
  const halfLen = r * 0.45;
  for (const d of [-0.13, 0, 0.13]) {
    const m = polar(d, hatchDeg + 90, c);
    line(polar(halfLen, hatchDeg + 180, m), polar(halfLen, hatchDeg, m), { stroke: holeCol, width: 0.65 });
  }
}

const H1 = [1.85, 2.55];
const H2 = [3.65, 2.95];
drawHole(H1, 0.48);
drawHole(H2, 0.46);

// etichetta dominio D
label("$D$", [2.75, 2.25], { anchor: "center", color: outCol, size: 11 });

// etichetta e linee guida per l'orientamento orario dei buchi
const orarioAnchor = [6.15, 4.35];
label("orario", orarioAnchor, { anchor: "right", dx: 0.08, color: holeCol });
const L1 = polar(0.62, 48, H1);
bezier(L1[0], L1[1], 3.65, 3.88, 6.05, 4.38, { stroke: holeCol, width: 0.65 });
const L2 = polar(0.60, 42, H2);
bezier(L2[0], L2[1], 5.0, 4.02, 6.05, 4.24, { stroke: holeCol, width: 0.65 });

// etichetta e freccia per l'orientamento antiorario del bordo esterno
const antiPt = [3.2, 0.35];
label("antiorario", antiPt, { anchor: "below", dy: 0.06, color: outCol });
arrow([3.2, 0.42], [3.35, 1.06], { stroke: outCol, width: 0.75, headSize: 0.14 });
```)
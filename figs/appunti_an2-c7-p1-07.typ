// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const fieldAngle = 38;
const surfH = 1.15;
const depthVec = [0.50, 0.70];
const hd = vmul(depthVec, 0.5);
const hh = surfH / 2;

function drawSurface(c, nLen) {
  const bl = [c[0] - hd[0], c[1] - hd[1] - hh];
  const tl = [c[0] - hd[0], c[1] - hd[1] + hh];
  const tr = [c[0] + hd[0], c[1] + hd[1] + hh];
  const br = [c[0] + hd[0], c[1] + hd[1] - hh];
  polygon([bl, tl, tr, br], {
    fill: "#dbeafe",
    fillOpacity: 0.65,
    stroke: "#1d4ed8",
    width: 0.9,
  });
  circle(c, 0.03, { fill: "#1d4ed8", stroke: null });
  const nEnd = vadd(c, [nLen, 0]);
  arrow(c, nEnd, { stroke: "#1e40af", width: 0.9, headSize: 0.14 });
  return { bl, tl, tr, br, nEnd, center: c };
}

// superficie superiore e campo costante F
const s1 = drawSurface([1.30, 3.50], 0.95);
label("$A$", s1.bl, { anchor: "below", dy: -0.06 });
label("$bar(n)$", s1.nEnd, { anchor: "right", dx: 0.06 });

const leftOrigins = [
  [1.05, 3.60],
  [1.05, 3.15],
  [1.05, 2.70],
];
for (const p of leftOrigins) {
  arrow(vadd(p, polar(-0.85, fieldAngle)), vadd(p, polar(-0.12, fieldAngle)), {
    stroke: "#2563eb",
    width: 0.85,
    headSize: 0.14,
  });
}

const rightArrows = [
  { origin: [1.55, 4.20], d0: 0.15, d1: 0.85 },
  { origin: [1.55, 3.72], d0: 0.18, d1: 0.88 },
  { origin: [1.55, 2.72], d0: 0.12, d1: 0.75 },
];
for (const r of rightArrows) {
  arrow(vadd(r.origin, polar(r.d0, fieldAngle)), vadd(r.origin, polar(r.d1, fieldAngle)), {
    stroke: "#2563eb",
    width: 0.85,
    headSize: 0.14,
  });
}

label("$F$ costante", [2.75, 4.45], { anchor: "right" });

// superficie inferiore e scomposizione di F
const s2 = drawSurface([2.20, 1.10], 0.85);
label("$A$", s2.bl, { anchor: "below", dy: -0.06 });
label("$bar(n)$", mid(s2.center, s2.nEnd, 0.75), { anchor: "below", dy: -0.06 });

const O = [3.45, 1.25];
const Ftip = vadd(O, polar(1.25, fieldAngle));
const FnTip = [Ftip[0], O[1]];
const FtTip = [O[0], Ftip[1]];

line(Ftip, FnTip, { stroke: "#64748b", width: 0.55, dash: "dashed" });
line(Ftip, FtTip, { stroke: "#64748b", width: 0.55, dash: "dashed" });

const ra = 0.13;
polyline(
  [
    [FnTip[0] - ra, FnTip[1]],
    [FnTip[0] - ra, FnTip[1] + ra],
    [FnTip[0], FnTip[1] + ra],
  ],
  { stroke: "#64748b", width: 0.5 }
);

arrow(O, FtTip, { stroke: "#475569", width: 0.85, headSize: 0.14 });
arrow(O, FnTip, { stroke: "#dc2626", width: 1.05, headSize: 0.15 });
arrow(O, Ftip, { stroke: "#1d4ed8", width: 1.05, headSize: 0.15 });
circle(O, 0.035, { fill: "#1e293b", stroke: null });

label("$F$", Ftip, { anchor: "above-right", dx: 0.05, dy: 0.03 });
label("$(F dot bar(n)) bar(n)$", mid(O, FnTip), { anchor: "below", dy: -0.08 });

// formula del flusso e nota sulla componente normale
const fluxBox = box("$\"area\"(A) thin F dot bar(n)$", 5.80, 3.25, {
  w: 2.80,
  h: 0.72,
  fill: "#eff6ff",
  stroke: "#1d4ed8",
  width: 0.85,
});
label("*Flusso:*", fluxBox.west, { anchor: "left", dx: -0.15 });

const noteX = fluxBox.x + 2.05;
arrow([noteX, 2.80], [noteX, fluxBox.y - 0.04], {
  stroke: "#475569",
  width: 0.65,
  headSize: 0.11,
});
label("componente", [noteX, 2.62], { anchor: "center", size: 9, color: "#334155" });
label("parallela ad $bar(n)$", [noteX, 2.28], { anchor: "center", size: 9, color: "#334155" });
label("o $perp A$", [noteX, 1.94], { anchor: "center", size: 9, color: "#334155" });
```)

// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// sistema di riferimento 3D e dominio D
const Ox = 2.2, Oy = 2.4, k = 0.62;
const proj = (x, y, z) => [Ox + y - k * x, Oy + z - k * x];

const x1 = 0.65, x2 = 2.15;
const y1 = 1.75, y2 = 4.55;

const f = (u, v) =>
  2.55 - 0.35 * u + 0.15 * v * v + 0.75 * (1 - u) * Math.pow(v, 2.2) + 0.12 * u * Math.sin(Math.PI * v);

const topPt = (u, v) => proj(lerp(x1, x2, u), lerp(y1, y2, v), f(u, v));

const O = proj(0, 0, 0);
style({ stroke: "#334155", width: 0.7 });
arrow(O, proj(2.8, 0, 0), { headSize: 0.13 });
arrow(O, proj(0, 5.2, 0), { headSize: 0.13 });
arrow(O, proj(0, 0, 3.5), { headSize: 0.13 });

// vertici della base e della superficie superiore
const BL = proj(x1, y1, 0);
const FL = proj(x2, y1, 0);
const FR = proj(x2, y2, 0);
const BR = proj(x1, y2, 0);

const TBL = topPt(0, 0);
const TFL = topPt(1, 0);
const TFR = topPt(1, 1);
const TBR = topPt(0, 1);

const n = 40;
const backTop = linspace(0, 1, n).map((v) => topPt(0, v));
const rightTop = linspace(0, 1, n).map((u) => topPt(u, 1));
const frontTop = linspace(1, 0, n).map((v) => topPt(1, v));
const leftTop = linspace(1, 0, n).map((u) => topPt(u, 0));

// riempimenti traslucidi
polygon([BL, FL, FR, BR], { stroke: null, fill: "#3b82f620" });
polygon([FL, FR, ...frontTop], { stroke: null, fill: "#3b82f610" });
polygon([FR, BR, ...rightTop], { stroke: null, fill: "#3b82f618" });
polygon([...backTop, ...rightTop, ...frontTop, ...leftTop], {
  stroke: null,
  fill: linearGradient(["#93c5fd44", "#3b82f630"], { angle: 45 }),
});

// spigoli nascosti
style({ stroke: "#1d4ed8", width: 0.65, dash: "dashed" });
line(BL, BR);
line(BL, FL);
line(BL, TBL);

// spigoli visibili del cilindroide
style({ stroke: "#1d4ed8", width: 0.95, dash: "solid", join: "round" });
line(FL, FR);
line(FR, BR);
line(FL, TFL);
line(FR, TFR);
line(BR, TBR);

polyline(backTop);
polyline(rightTop);
polyline(frontTop);
polyline(leftTop);

// tratto curvo superiore destro
const s0 = topPt(0.28, 0.82);
const s1 = [TBR[0] - 0.02, TBR[1] + 0.34];
bezier(s0[0], s0[1], s0[0] + 0.12, TBR[1] + 0.16, s1[0], s1[1], {
  stroke: "#1d4ed8",
  width: 0.75,
});

// richiamo ed etichetta D
const d0 = proj(1.45, 3.15, 0);
const d1 = [d0[0] + 0.12, FL[1] - 0.38];
bezier(d0[0], d0[1], d0[0] - 0.14, d0[1] - 0.24, d0[0] - 0.16, d1[1], d1[0], d1[1], {
  stroke: "#1d4ed8",
  width: 0.75,
});
label("$D$", d1, { anchor: "below-right", dx: 0.04, dy: 0.02, color: "#1d4ed8" });
```)

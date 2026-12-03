// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const R = 2.15;
const h = R / Math.sqrt(3);
const r = R * Math.sqrt(2 / 3);
const k = 0.24;
const alpha = deg(Math.asin(h / R));

const slant = [-0.65, -0.5];
const xDir = vnorm(slant);
const tInt = R / Math.hypot(xDir[0], xDir[1] / k);
const xInt = vmul(xDir, tInt);
const xEnd = vmul(xDir, 3.2);
const yEnd = [2.95, 0];
const zEnd = [0, R + 1.2];

// Piano z = sqrt(2)
const W = 3.0;
const P_FL = [-W + slant[0], h + slant[1]];
const P_FR = [W + slant[0], h + slant[1]];
const P_BR = [W - slant[0], h - slant[1]];
const P_BL = [-W - slant[0], h - slant[1]];
const yBack = h - slant[1];
const xDome = Math.sqrt(R * R - yBack * yBack);

// Assi coordinati
style({ width: 0.65, stroke: "#334155" });
line([0, 0], zEnd);
line([0, 0], yEnd);
line([0, 0], xEnd);

// Piano retrostante e riempimento
polygon([P_FL, P_FR, P_BR, P_BL], { fill: "#cbd5e1", fillOpacity: 0.16, stroke: null });
line(P_BL, [-xDome, yBack], { width: 0.75, stroke: "#334155" });
line([xDome, yBack], P_BR, { width: 0.75, stroke: "#334155" });
line(P_BL, P_FL, { width: 0.75, stroke: "#334155" });
line(P_BR, P_FR, { width: 0.75, stroke: "#334155" });

// Emisfero di raggio sqrt(6)
const hemiPts = [
  ...linspace(0, 180, 64).map(t => polar(R, t)),
  ...linspace(180, 360, 64).map(t => [R * Math.cos(rad(t)), k * R * Math.sin(rad(t))])
];
polygon(hemiPts, { fill: "#93c5fd", fillOpacity: 0.1, stroke: null });

// Calotta sferica sopra z = sqrt(2)
const capPts = [
  ...linspace(alpha, 180 - alpha, 56).map(t => polar(R, t)),
  ...linspace(180, 360, 56).map(t => [r * Math.cos(rad(t)), h + k * r * Math.sin(rad(t))])
];
polygon(capPts, { fill: "#3b82f6", fillOpacity: 0.16, stroke: null });

// Circonferenza di base
parametric(t => [R * Math.cos(rad(t)), k * R * Math.sin(rad(t))], 0, 180, {
  width: 0.6,
  stroke: "#475569",
  dash: "dashed"
});
parametric(t => [R * Math.cos(rad(t)), k * R * Math.sin(rad(t))], 180, 360, {
  width: 0.85,
  stroke: "#0f172a"
});

// Profilo esterno dell'emisfero
arc(0, 0, R, 0, 180, { width: 0.95, stroke: "#0f172a" });

// Bordo anteriore del piano (davanti alla parte inferiore dell'emisfero)
line(P_FL, P_FR, { width: 0.75, stroke: "#334155" });

// Circonferenza di intersezione a quota z = sqrt(2)
ellipse(0, h, r, k * r, {
  fill: "#3b82f6",
  fillOpacity: 0.22,
  stroke: "#1d4ed8",
  width: 0.9
});

// Etichette e freccia
label("$sqrt(6)$", xInt, { anchor: "below-right", dx: 0.12, dy: -0.1, color: "#0f172a" });
label("$sqrt(6)$", [R, 0], { anchor: "below-right", dx: 0.06, dy: -0.08, color: "#0f172a" });
label("$z = sqrt(2)$", P_BR, { anchor: "right", dx: 0.12, color: "#0f172a" });
arrow([3.85, -1.35], [3.1, 0.45], { stroke: "#1d4ed8", width: 0.9, headSize: 0.2 });
```)

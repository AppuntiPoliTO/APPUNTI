// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const primary = "#1e40af";
const axisColor = "#334155";

const origin = [1.4, 2.15];
const cx = 4.3;
const cy = 1.25;
const rx = 1.9;
const ry = 0.55;
const H0 = 2.75;

const xL = cx - rx;
const xR = cx + rx;

function basePoint(deg) {
  return [cx + rx * Math.cos(rad(deg)), cy + ry * Math.sin(rad(deg))];
}

function topY(deg) {
  const u = Math.cos(rad(deg));
  const v = Math.sin(rad(deg));
  return cy + H0 + 0.55 * (1 - u * u) - 0.10 * u * (1 - u * u) + 0.10 * u + 0.45 * v;
}

function topPoint(deg) {
  return [cx + rx * Math.cos(rad(deg)), topY(deg)];
}

// assi cartesiani
style({ stroke: axisColor, width: 0.7 });
line(origin, [xL, origin[1]]);
line([xL, origin[1]], [xR, origin[1]], { dash: "dashed", stroke: "#64748b", width: 0.6 });
arrow([xR, origin[1]], [7.4, origin[1]], { headSize: 0.14 });
arrow(origin, [origin[0], 5.45], { headSize: 0.14 });
arrow(origin, polar(2.1, 222, origin), { headSize: 0.14 });

// dominio di base D
ellipse(cx, cy, rx, ry, { stroke: null, fill: "#dbeafe", fillOpacity: 0.55 });
parametric(basePoint, 0, 180, { stroke: primary, width: 0.65, dash: "dashed" });
parametric(basePoint, 180, 360, { stroke: primary, width: 0.9 });

// superficie laterale del cilindroide
const wallFront = linspace(180, 360, 80).map(basePoint);
const wallTop = linspace(360, 180, 80).map(topPoint);
polygon(wallFront.concat(wallTop), {
  stroke: null,
  fill: linearGradient(["#93c5fd", "#eff6ff", "#bfdbfe"], { angle: 0 }),
  fillOpacity: 0.38
});
line([xL, cy], [xL, topY(180)], { stroke: primary, width: 0.9 });
line([xR, cy], [xR, topY(0)], { stroke: primary, width: 0.9 });

// superficie superiore f
parametric(topPoint, 0, 360, {
  samples: 120,
  closed: true,
  fill: linearGradient(["#bfdbfe", "#eff6ff", "#93c5fd"], { angle: 25 }),
  fillOpacity: 0.72,
  stroke: primary,
  width: 0.95
});

// richiamo ed etichette
const pSurf = [5.35, 4.45];
const pLabelF = [6.65, 5.10];
bezier(pSurf[0], pSurf[1], 5.65, 4.95, 6.15, 5.12, pLabelF[0], pLabelF[1], {
  stroke: primary,
  width: 0.65
});
label("$f$", pLabelF, { anchor: "right", dx: 0.08, color: "#1e3a8a" });

const pD = basePoint(-38);
label("$D$", pD, { anchor: "below-right", dx: 0.08, dy: -0.06, color: "#1e3a8a" });
```)

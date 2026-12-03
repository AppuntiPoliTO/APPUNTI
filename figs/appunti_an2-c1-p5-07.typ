// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const surfStroke = "#1d4ed8";
const axisColor = "#1e3a8a";

const beta = 19;
const cosB = Math.cos(rad(beta));
const sinB = Math.sin(rad(beta));
const tanB = sinB / cosB;

const r0 = 1.30;
const hMax = 2.00;
const hCenter = 1.66;
const wOut = 0.88;
const rFoot = 2.30;
const rTail = 3.55;

function h(r) {
  if (r <= r0) {
    const u = r / r0;
    const t = 1 - u * u;
    return hMax - (hMax - hCenter) * t * t;
  }
  const d = (r - r0) / wOut;
  return hMax * Math.exp(-d * d);
}

function dh(r) {
  if (r <= r0) {
    const u = r / r0;
    return (4 * (hMax - hCenter) * u * (1 - u * u)) / r0;
  }
  const d = (r - r0) / wOut;
  return ((-2 * hMax * d) / wOut) * Math.exp(-d * d);
}

// punto di raggio minimo sul contorno apparente superiore
let lo = r0;
let hi = r0 + 0.4;
for (let i = 0; i < 32; i++) {
  const m = 0.5 * (lo + hi);
  if (-dh(m) < tanB) lo = m;
  else hi = m;
}
const rTopEnv = hi;

function envPoint(r, side) {
  const s = clamp(tanB / -dh(r), 0, 1);
  const c = Math.sqrt(1 - s * s);
  return [side * r * c, h(r) * cosB + r * s * sinB];
}

// intersezioni degli assi x e y con il bordo inferiore della superficie
const sY = clamp((h(rFoot) * cosB) / (rFoot * sinB), 0, 1);
const yExit = rFoot * Math.sqrt(1 - sY * sY);

let sLo = 0;
let sHi = rFoot;
for (let i = 0; i < 32; i++) {
  const m = 0.5 * (sLo + sHi);
  const [px, py] = polar(m, -135);
  const cx = clamp(px / rFoot, -1, 1);
  const yRing = h(rFoot) * cosB - rFoot * sinB * Math.sqrt(1 - cx * cx);
  if (py > yRing) sLo = m;
  else sHi = m;
}
const xExit = polar(sHi, -135);

// tratti nascosti degli assi
group(() => {
  style({ stroke: axisColor, width: 0.65, dash: "dashed", opacity: 0.45 });
  line([0, 0], [0, hCenter * cosB]);
  line([0, 0], [yExit, 0]);
  line([0, 0], xExit);
});

// riempimento della superficie
const silLeft = linspace(rFoot, rTopEnv, 60).map((r) => envPoint(r, -1));
const silRight = linspace(rTopEnv, rFoot, 60).map((r) => envPoint(r, 1));
const thFoot = Math.asin(clamp(tanB / -dh(rFoot), 0, 1));
const frontFoot = linspace(Math.PI - thFoot, 2 * Math.PI + thFoot, 80).map((th) => [
  rFoot * Math.cos(th),
  h(rFoot) * cosB + rFoot * Math.sin(th) * sinB,
]);

polygon([...silRight, ...frontFoot.slice().reverse(), ...silLeft], {
  stroke: null,
  fill: linearGradient(["#f0f7ff", "#dbeafe", "#bfdbfe"], { angle: 0 }),
  fillOpacity: 0.85,
});

// ombreggiatura concava del cratere interno
ellipse(0, hMax * cosB, r0, r0 * sinB, {
  stroke: null,
  fill: linearGradient(["#bfdbfe", "#eff6ff"], { angle: 0 }),
  fillOpacity: 0.55,
});

// contorno esterno superiore e code asintotiche
polyline([...silLeft, ...silRight.slice(1)], {
  stroke: surfStroke,
  width: 0.95,
  cap: "round",
  join: "round",
});
parametric((r) => [r, h(r) * cosB], rFoot, rTail, {
  samples: 60,
  stroke: surfStroke,
  width: 0.95,
  cap: "round",
});
parametric((r) => [-r, h(r) * cosB], rFoot, rTail, {
  samples: 60,
  stroke: surfStroke,
  width: 0.95,
  cap: "round",
});

// curve di livello sul versante esterno
const zLevels = [1.68, 1.24, 0.84, 0.55];
for (const zL of zLevels) {
  const rk = r0 + wOut * Math.sqrt(Math.log(hMax / zL));
  const thEnv = Math.asin(clamp(tanB / -dh(rk), 0, 1));
  parametric(
    (th) => [rk * Math.cos(th), h(rk) * cosB + rk * Math.sin(th) * sinB],
    Math.PI - thEnv,
    2 * Math.PI + thEnv,
    { samples: 120, stroke: surfStroke, width: 0.75, cap: "round" }
  );
}

// bordo del cratere, curva di livello interna e sezione radiale
parametric(
  (th) => [r0 * Math.cos(th), hMax * cosB + r0 * Math.sin(th) * sinB],
  rad(-205),
  rad(25),
  { samples: 100, stroke: surfStroke, width: 0.9, cap: "round" }
);

const rIn = 0.60 * r0;
ellipse(0, h(rIn) * cosB, rIn, rIn * sinB, {
  stroke: "#2563eb",
  width: 0.65,
});

parametric((y) => [y, h(Math.abs(y)) * cosB], -r0, r0, {
  samples: 80,
  stroke: surfStroke,
  width: 0.75,
});

// tratti visibili degli assi coordinati
const axisOpts = { stroke: axisColor, width: 0.85, headSize: 0.16, headAngle: 24 };
const zTip = [0, 3.15];
const yTip = [3.85, 0];
const xTip = polar(2.75, -135);
arrow([0, hCenter * cosB], zTip, axisOpts);
arrow([yExit, 0], yTip, axisOpts);
arrow(xExit, xTip, axisOpts);

// etichette
label("$y$", yTip, { anchor: "below", dy: -0.08, color: axisColor });
label("$h$", [1.55, 2.0], { anchor: "above-right", dx: 0.08, dy: 0.08, color: surfStroke });
```)

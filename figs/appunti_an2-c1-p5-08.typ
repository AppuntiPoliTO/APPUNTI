// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const surfStroke = "#1d4ed8";
const axisColor = "#1e3a8a";

const beta = 20;
const cosB = Math.cos(rad(beta));
const sinB = Math.sin(rad(beta));
const tanB = sinB / cosB;

const sR = 1.15;
const sZ = 0.95;
const rMin = 0.085;
const rOut = 2.55;
const rExt = 2.95;

function zToY(z) {
  return z * sZ * cosB;
}

function proj(r, th, z) {
  return [r * sR * Math.cos(th), zToY(z) + r * sR * Math.sin(th) * sinB];
}

const zOut = Math.log(rOut);
const yRimCenter = zToY(zOut);
const rxOut = rOut * sR;
const ryOut = rxOut * sinB;

// intersezione tra la circonferenza esterna (retro) e la parete dell'imbuto
let xOcc = 0.15;
for (let i = 0; i < 16; i++) {
  const yB = yRimCenter + ryOut * Math.sqrt(1 - (xOcc / rxOut) ** 2);
  xOcc = sR * Math.exp(-yB / (sZ * cosB));
}
const thOcc = Math.acos(clamp(xOcc / rxOut, 0, 1));

// uscita dell'asse x dal bordo anteriore della superficie
let sLo = 0;
let sHi = rOut * sR;
for (let i = 0; i < 32; i++) {
  const m = 0.5 * (sLo + sHi);
  const [px, py] = polar(m, -135);
  const cx = clamp(px / rxOut, -1, 1);
  const yRim = yRimCenter - ryOut * Math.sqrt(1 - cx * cx);
  if (py > yRim) sLo = m;
  else sHi = m;
}
const xExit = polar(sHi, -135);

// porzioni nascoste degli assi sotto/dentro la superficie
const yFunnelTop = zToY(-Math.log(rMin));
group(() => {
  style({ stroke: axisColor, width: 0.65, dash: "dashed", opacity: 0.45 });
  line([0, 0], [0, yFunnelTop]);
  line([0, 0], xExit);
});

// riempimento traslucido della coppa esterna (1 <= r <= rOut)
const outerRingPts = linspace(0, 2 * Math.PI, 140).map((th) => proj(rOut, th, zOut));
polygon(outerRingPts, {
  stroke: null,
  fill: linearGradient(["#eff6ff", "#dbeafe", "#bfdbfe"], { angle: 0 }),
  fillOpacity: 0.42,
});

// riempimento traslucido dell'imbuto centrale (rMin <= r <= 1)
const funnelLeft = linspace(1, rMin, 70).map((r) => [-r * sR, zToY(-Math.log(r))]);
const funnelRight = linspace(rMin, 1, 70).map((r) => [r * sR, zToY(-Math.log(r))]);
polygon([...funnelLeft, ...funnelRight], {
  stroke: null,
  fill: linearGradient(["#eff6ff", "#dbeafe", "#bfdbfe"], { angle: 0 }),
  fillOpacity: 0.58,
});

// asse y e tratto inferiore dell'asse z (visibili in trasparenza nel bacino)
line([0, -0.35], [0, 0], { stroke: axisColor, width: 0.8 });
arrow([-1.50, 0], [3.75, 0], { stroke: axisColor, width: 0.85, headSize: 0.15, headAngle: 24 });

// bordo esterno circolare (retro visibile a destra/sinistra dell'imbuto e fronte completo)
parametric((th) => proj(rOut, th, zOut), 0, thOcc, {
  samples: 60,
  stroke: surfStroke,
  width: 0.85,
  cap: "round",
});
parametric((th) => proj(rOut, th, zOut), Math.PI - thOcc, 2 * Math.PI, {
  samples: 140,
  stroke: surfStroke,
  width: 0.9,
  cap: "round",
});

// profili radiali z = |ln r| (imbuto interno e versante esterno)
parametric((r) => [r * sR, zToY(-Math.log(r))], rMin, 1, {
  samples: 80,
  stroke: surfStroke,
  width: 0.95,
  cap: "round",
});
parametric((r) => [-r * sR, zToY(-Math.log(r))], rMin, 1, {
  samples: 80,
  stroke: surfStroke,
  width: 0.95,
  cap: "round",
});
parametric((r) => [r * sR, zToY(Math.log(r))], 1, rExt, {
  samples: 70,
  stroke: surfStroke,
  width: 0.95,
  cap: "round",
});
parametric((r) => [-r * sR, zToY(Math.log(r))], 1, rExt, {
  samples: 70,
  stroke: surfStroke,
  width: 0.95,
  cap: "round",
});

// tre curve di livello sull'imbuto centrale
for (const zL of [0.65, 1.25, 1.85]) {
  const rk = Math.exp(-zL);
  const slopeAbs = sZ / (sR * rk);
  const thEnv = Math.asin(clamp(tanB / slopeAbs, 0, 1));
  parametric((th) => proj(rk, th, zL), Math.PI - thEnv, 2 * Math.PI + thEnv, {
    samples: 80,
    stroke: surfStroke,
    width: 0.75,
    cap: "round",
  });
}

// tratti esterni degli assi z e x
const axisOpts = { stroke: axisColor, width: 0.85, headSize: 0.15, headAngle: 24 };
arrow([0, yFunnelTop], [0, 2.75], axisOpts);
arrow(xExit, polar(2.55, -135), axisOpts);

// punto r = 1 ed etichetta
circle(sR, 0, 0.055, { fill: axisColor, stroke: null });
const yRimAtOne = yRimCenter - ryOut * Math.sqrt(1 - (sR / rxOut) ** 2);
label("$1$", [sR, yRimAtOne], { anchor: "below", dy: -0.08, color: axisColor });
```)

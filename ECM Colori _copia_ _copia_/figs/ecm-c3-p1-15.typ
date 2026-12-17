// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const m = 0.72;
const p = Math.PI * m;
const alphaDeg = 20;
const alphaRad = rad(alphaDeg);
const invAlpha = Math.tan(alphaRad) - alphaRad;
const B = 0.16;
const s = p / 2 - B / 2;
const ha = 0.92 * m;
const hf = 1.22 * m;

const z1 = 18;
const R1 = (m * z1) / 2;
const Rb1 = R1 * Math.cos(alphaRad);
const Ra1 = R1 + ha;
const Rf1 = R1 - hf;
const Rback1 = Rf1 - 0.88;

const z2 = 16;
const R2 = (m * z2) / 2;
const Rb2 = R2 * Math.cos(alphaRad);
const Ra2 = R2 + ha;
const Rf2 = R2 - hf;
const Rback2 = Rf2 - 0.88;

const tiltDeg = 13;
const O1 = [-R1 * Math.sin(rad(tiltDeg)), R1 * Math.cos(rad(tiltDeg))];
const O2 = [R2 * Math.sin(rad(tiltDeg)), -R2 * Math.cos(rad(tiltDeg))];
const phiP1 = -90 + tiltDeg;
const phiP2 = 90 + tiltDeg;

const dC1 = -0.06;
const dC2 = dC1 + p / 2 - B / 2;

const ST_MAIN = { stroke: "black", width: 1.0, join: "round", cap: "round" };
const ST_PITCH = { stroke: "#222222", width: 0.55, dash: [7.5, 2.2, 1.3, 2.2] };
const ST_HATCH = { stroke: "#444444", width: 0.36 };
const ST_DIM = { stroke: "black", width: 0.55 };
const ST_HALO = { stroke: "white", width: 1.5 };

// --- Helper geometrici ---
function invDeg(phi) {
  return deg(Math.tan(phi) - phi);
}

function quadPts(p0, p1, p2, n) {
  const out = [];
  for (let i = 0; i <= n; i++) {
    const t = i / n;
    const u = 1 - t;
    out.push([
      u * u * p0[0] + 2 * u * t * p1[0] + t * t * p2[0],
      u * u * p0[1] + 2 * u * t * p1[1] + t * t * p2[1],
    ]);
  }
  return out;
}

function buildGear(center, R, Rb, Ra, Rf, Rback, phiP, dCenter0, kList, dirSign) {
  const halfS = deg((s / 2) / R);
  const invA = deg(invAlpha);
  const pitchAng = deg(p / R);
  const filletH = 0.18;
  const filletAng = deg(filletH / Rf);

  const teethAngles = kList
    .map((k) => phiP + dirSign * deg((dCenter0 + k * p) / R))
    .sort((a, b) => a - b);

  const startAng = teethAngles[0] - 0.5 * pitchAng;
  const endAng = teethAngles[teethAngles.length - 1] + 0.5 * pitchAng;

  const profile = [];
  const pushArc = (r, a0, a1, n) => {
    for (let i = 0; i <= n; i++) {
      profile.push(polar(r, lerp(a0, a1, i / n), center));
    }
  };

  let curAng = startAng;
  for (const psi of teethAngles) {
    const angBaseM = psi - halfS - invA;
    const angBaseP = psi + halfS + invA;
    const angFilM = angBaseM - filletAng;
    const angFilP = angBaseP + filletAng;

    pushArc(Rf, curAng, angFilM, 4);

    const fm0 = polar(Rf, angFilM, center);
    const fm1 = polar(Rf, angBaseM, center);
    const fm2 = polar(Rf + filletH, angBaseM, center);
    for (const pt of quadPts(fm0, fm1, fm2, 4).slice(1)) profile.push(pt);

    const nInv = 12;
    for (let i = 0; i <= nInv; i++) {
      const r = lerp(Rb, Ra, i / nInv);
      const a = angBaseM + invDeg(Math.acos(clamp(Rb / r, -1, 1)));
      profile.push(polar(r, a, center));
    }

    const angTipM = angBaseM + invDeg(Math.acos(Rb / Ra));
    const angTipP = angBaseP - invDeg(Math.acos(Rb / Ra));
    for (let i = 1; i < 5; i++) {
      profile.push(polar(Ra, lerp(angTipM, angTipP, i / 5), center));
    }

    for (let i = 0; i <= nInv; i++) {
      const r = lerp(Ra, Rb, i / nInv);
      const a = angBaseP - invDeg(Math.acos(clamp(Rb / r, -1, 1)));
      profile.push(polar(r, a, center));
    }

    const fp0 = polar(Rf + filletH, angBaseP, center);
    const fp1 = polar(Rf, angBaseP, center);
    const fp2 = polar(Rf, angFilP, center);
    for (const pt of quadPts(fp0, fp1, fp2, 4)) profile.push(pt);

    curAng = angFilP;
  }

  pushArc(Rf, curAng, endAng, 4);

  const body = profile.slice();
  const nBack = 36;
  for (let i = 0; i <= nBack; i++) {
    body.push(polar(Rback, lerp(endAng, startAng, i / nBack), center));
  }

  return { profile, body, startAng, endAng };
}

function hatchPoly(poly, angleDeg, spacing, opts) {
  const c = Math.cos(rad(-angleDeg));
  const sA = Math.sin(rad(-angleDeg));
  const rot = poly.map(([x, y]) => [x * c - y * sA, x * sA + y * c]);

  let yMin = Infinity;
  let yMax = -Infinity;
  for (const [, y] of rot) {
    if (y < yMin) yMin = y;
    if (y > yMax) yMax = y;
  }

  const cInv = Math.cos(rad(angleDeg));
  const sInv = Math.sin(rad(angleDeg));
  const n = rot.length;

  for (let y = yMin + spacing * 0.5; y < yMax; y += spacing) {
    const xs = [];
    for (let i = 0; i < n; i++) {
      const [x1, y1] = rot[i];
      const [x2, y2] = rot[(i + 1) % n];
      if ((y1 <= y && y2 > y) || (y2 <= y && y1 > y)) {
        xs.push(x1 + ((y - y1) * (x2 - x1)) / (y2 - y1));
      }
    }
    xs.sort((a, b) => a - b);
    for (let j = 0; j + 1 < xs.length; j += 2) {
      if (xs[j + 1] - xs[j] < 0.02) continue;
      const p1 = [xs[j] * cInv - y * sInv, xs[j] * sInv + y * cInv];
      const p2 = [xs[j + 1] * cInv - y * sInv, xs[j + 1] * sInv + y * cInv];
      line(p1, p2, opts);
    }
  }
}

// --- Costruzione ruote ---
const upperGear = buildGear(O1, R1, Rb1, Ra1, Rf1, Rback1, phiP1, dC1, [-1, 0, 1], 1);
const lowerGear = buildGear(O2, R2, Rb2, Ra2, Rf2, Rback2, phiP2, dC2, [-1, 0, 1], -1);

// --- Livello 1: Riempimento e campiture ---
polygon(upperGear.body, { fill: "white", stroke: null });
polygon(lowerGear.body, { fill: "white", stroke: null });
hatchPoly(upperGear.body, -58, 0.135, ST_HATCH);
hatchPoly(lowerGear.body, 58, 0.135, ST_HATCH);

// --- Livello 3: Contorni principali dei denti ---
polyline(upperGear.profile, ST_MAIN);
polyline(lowerGear.profile, ST_MAIN);

// --- Livello 4: Circonferenze primitive di funzionamento ---
arc(O1[0], O1[1], R1, upperGear.startAng - 5, upperGear.endAng + 5, ST_PITCH);
arc(O2[0], O2[1], R2, lowerGear.startAng - 5, lowerGear.endAng + 5, ST_PITCH);

// --- Livello 5: Quota backlash e linea di richiamo ---
const dRight2Prev = dC2 - p + s / 2;
const dLeft1 = dC1 - s / 2;
const B1 = polar(R2, phiP2 - deg(dRight2Prev / R2), O2);
const B2 = polar(R1, phiP1 + deg(dLeft1 / R1), O1);
const midB = mid(B1, B2);
const vIn = vnorm(vsub(O2, midB));
const vPerp = [-vIn[1], vIn[0]];

const dot = (a, b) => a[0] * b[0] + a[1] * b[1];
const endRef = vadd(midB, vmul(vIn, 2.34));
const arrRef = vadd(midB, vmul(vIn, 2.12));

const E1 = vadd(B1, vmul(vIn, dot(vsub(endRef, B1), vIn)));
const E2 = vadd(B2, vmul(vIn, dot(vsub(endRef, B2), vIn)));
const A1 = vadd(B1, vmul(vIn, dot(vsub(arrRef, B1), vIn)));
const A2 = vadd(B2, vmul(vIn, dot(vsub(arrRef, B2), vIn)));

line(B1, E1, ST_HALO);
line(B2, E2, ST_HALO);
line(B1, E1, ST_DIM);
line(B2, E2, ST_DIM);

arrow(vsub(A1, vmul(vPerp, 0.56)), A1, { stroke: "black", width: 0.6, headSize: 0.14 });
arrow(vadd(A2, vmul(vPerp, 0.56)), A2, { stroke: "black", width: 0.6, headSize: 0.14 });

const pitchLeaderStart = [-0.55, 2.02];
const pitchLeaderEnd = [-0.03, 0.05];
line(pitchLeaderStart, pitchLeaderEnd, ST_HALO);
arrow(pitchLeaderStart, pitchLeaderEnd, { stroke: "black", width: 0.65, headSize: 0.14 });

// --- Livello 6: Etichette ---
label("Circonferenze primitive\ndi funzionamento", [-1.72, 2.08], { anchor: "above", dy: 0.06, size: 8.2 });
label("Gioco tra i fianchi", [E2[0] + 0.16, E2[1] + 0.08], { anchor: "right", size: 8.4 });
label("(backlash)", [E2[0] + 0.16, E2[1] - 0.26], { anchor: "right", size: 8.0 });
```)

// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Sezione trasversale di statore e rotore
const rShaft = 0.70;
const keyHalfW = 0.075;
const keyTop = rShaft + 0.06;

const rRotorSlotIn = 1.25;
const rRotorSlotOut = 1.60;
const rRotorOut = 1.67;

const rStatorIn = 1.76;
const rGap = (rRotorOut + rStatorIn) / 2;
const rStatorSlotOut = 2.58;
const rStatorOut = 3.40;

const rFrameOut = 3.60;
const rFinOut = 4.35;
const hwFin = 0.065;

const red = "#b82e24";
const blue = "#1f4e8c";

function annulusSectorPoints(rIn, rOut, aStart, aEnd, steps) {
  const pts = [];
  for (const a of linspace(aStart, aEnd, steps)) pts.push(polar(rIn, a));
  for (const a of linspace(aEnd, aStart, steps)) pts.push(polar(rOut, a));
  return pts;
}

function hatchPolygon(poly, angleDeg, spacing, opts) {
  const d = polar(1, angleDeg);
  const n = polar(1, angleDeg + 90);
  let cMin = Infinity, cMax = -Infinity;
  for (const p of poly) {
    const c = n[0] * p[0] + n[1] * p[1];
    if (c < cMin) cMin = c;
    if (c > cMax) cMax = c;
  }
  const m = poly.length;
  for (let c = cMin + spacing * 0.5; c < cMax; c += spacing) {
    const hits = [];
    for (let i = 0; i < m; i++) {
      const a = poly[i];
      const b = poly[(i + 1) % m];
      const sa = n[0] * a[0] + n[1] * a[1] - c;
      const sb = n[0] * b[0] + n[1] * b[1] - c;
      if ((sa <= 0 && sb > 0) || (sb <= 0 && sa > 0)) {
        const t = sa / (sa - sb);
        const q = mid(a, b, t);
        hits.push({ u: d[0] * q[0] + d[1] * q[1], p: q });
      }
    }
    hits.sort((x, y) => x.u - y.u);
    for (let k = 0; k + 1 < hits.length; k += 2) {
      line(hits[k].p, hits[k + 1].p, opts);
    }
  }
}

// Rotore
polygon(annulusSectorPoints(rShaft, rRotorOut, -90, 90, 90), { fill: "#e6e6e6", stroke: null });
arc(0, 0, rRotorOut, -90, 90, { stroke: "#000000", width: 1 });

for (let k = 0; k < 11; k++) {
  const ang = 90 - k * 18;
  group(() => {
    rotate(ang);
    const u0 = rRotorSlotIn, u1 = rRotorSlotOut, hw = 0.095, cr = 0.055;
    path({ fill: "white", stroke: "#000000", width: 0.9 })
      .moveTo(u0 + cr, -hw)
      .lineTo(u1 - cr, -hw)
      .quadTo(u1, -hw, u1, -hw + cr)
      .lineTo(u1, hw - cr)
      .quadTo(u1, hw, u1 - cr, hw)
      .lineTo(u0 + cr, hw)
      .quadTo(u0, hw, u0, hw - cr)
      .lineTo(u0, -hw + cr)
      .quadTo(u0, -hw, u0 + cr, -hw)
      .close();
  });
}

// Statore
polygon(annulusSectorPoints(rStatorIn, rStatorOut, -90, 90, 90), { fill: "#e6e6e6", stroke: null });
arc(0, 0, rStatorOut, -90, 90, { stroke: "#000000", width: 1 });
arc(0, 0, rStatorIn, -90, 90, { stroke: "#000000", width: 1 });

for (let k = 0; k < 8; k++) {
  const ang = 90 - k * (180 / 7);
  group(() => {
    rotate(ang);
    const wOpen = 0.055;
    const uOpen = Math.sqrt(rStatorIn * rStatorIn - wOpen * wOpen);
    const uNeck = rStatorIn + 0.05;
    const uSh = rStatorIn + 0.16;
    const uOut = rStatorSlotOut;
    path({ fill: "white", stroke: null })
      .moveTo(uOpen - 0.015, -wOpen)
      .lineTo(uNeck, -wOpen)
      .quadTo(rStatorIn + 0.08, -0.14, uSh, -0.165)
      .lineTo(uOut - 0.13, -0.265)
      .quadTo(uOut - 0.01, -0.275, uOut, -0.12)
      .quadTo(uOut + 0.01, 0, uOut, 0.12)
      .quadTo(uOut - 0.01, 0.275, uOut - 0.13, 0.265)
      .lineTo(uSh, 0.165)
      .quadTo(rStatorIn + 0.08, 0.14, uNeck, wOpen)
      .lineTo(uOpen - 0.015, wOpen)
      .close();
    path({ fill: null, stroke: "#000000", width: 0.9 })
      .moveTo(uOpen, -wOpen)
      .lineTo(uNeck, -wOpen)
      .quadTo(rStatorIn + 0.08, -0.14, uSh, -0.165)
      .lineTo(uOut - 0.13, -0.265)
      .quadTo(uOut - 0.01, -0.275, uOut, -0.12)
      .quadTo(uOut + 0.01, 0, uOut, 0.12)
      .quadTo(uOut - 0.01, 0.275, uOut - 0.13, 0.265)
      .lineTo(uSh, 0.165)
      .quadTo(rStatorIn + 0.08, 0.14, uNeck, wOpen)
      .lineTo(uOpen, wOpen);
  });
}

// Carcassa con alettatura
const finAngles = range(7).map(i => -8 + i * 9.5);
const thetaMin = -12.5;
const thetaMax = 52.5;
const dAngFin = deg(Math.asin(hwFin / rFrameOut));
const framePoly = [];

let curAng = thetaMin;
for (const ang of finAngles) {
  for (const a of linspace(curAng, ang - dAngFin, 6)) framePoly.push(polar(rFrameOut, a));
  const uDir = polar(1, ang);
  const nDir = polar(1, ang + 90);
  framePoly.push(vsub(vmul(uDir, rFinOut), vmul(nDir, hwFin)));
  framePoly.push(vadd(vmul(uDir, rFinOut), vmul(nDir, hwFin)));
  curAng = ang + dAngFin;
}
for (const a of linspace(curAng, thetaMax, 6)) framePoly.push(polar(rFrameOut, a));
for (const a of linspace(thetaMax, thetaMin, 60)) framePoly.push(polar(rStatorOut, a));

polygon(framePoly, { fill: "#d0e1f9", stroke: null });
hatchPolygon(framePoly, 45, 0.095, { stroke: blue, width: 0.4 });
hatchPolygon(framePoly, -45, 0.095, { stroke: blue, width: 0.4 });
polygon(framePoly, { fill: null, stroke: "#000000", width: 1 });

// Albero con linguetta
const yKeyBase = Math.sqrt(rShaft * rShaft - keyHalfW * keyHalfW);
const angKey = deg(Math.atan2(yKeyBase, keyHalfW));
path({ fill: "#bfbfbf", stroke: "#000000", width: 1 })
  .moveTo(keyHalfW, yKeyBase)
  .lineTo(keyHalfW, keyTop)
  .lineTo(-keyHalfW, keyTop)
  .lineTo(-keyHalfW, yKeyBase)
  .arc(0, 0, rShaft, 180 - angKey, 360 + angKey)
  .close();

// Assi di simmetria e prolungamento traferro
style({ stroke: "#000000", width: 0.5, dash: "dash-dotted" });
line(0, -rStatorOut - 0.35, 0, rStatorOut + 0.35);
line(-rShaft - 0.35, 0, rFinOut + 0.30, 0);
arc(0, 0, rGap, -108, -90);
style({ stroke: "#000000", width: 1, dash: "solid" });

// Maschera per leggibilita' dell'etichetta Albero
rect(-0.50, 0.14, 1.00, 0.24, { fill: "#bfbfbf", stroke: null });
label("Albero", [0, 0.26], { anchor: "center", size: 9, color: "#000000" });

// Raggio traferro
arrow([0, 0], polar(rGap, -103), { stroke: red, width: 0.9, headSize: 0.14, headAngle: 22 });
label("Raggio \\ traferro", [-0.46, -1.15], { anchor: "left", size: 9, color: "#000000" });

// Corona statore e corona rotore
const pCoronaS = polar(2.98, 72);
line([-0.20, 3.00], pCoronaS, { stroke: "#000000", width: 0.5 });
circle(pCoronaS, 0.04, { fill: "#000000", stroke: null });
label("Corona statore", [-0.24, 3.00], { anchor: "left", size: 9, color: "#000000" });

const pCoronaR = polar(0.98, 62);
line([-0.20, 1.05], pCoronaR, { stroke: "#000000", width: 0.5 });
circle(pCoronaR, 0.04, { fill: "#000000", stroke: null });
label("Corona rotore", [-0.24, 1.05], { anchor: "left", size: 9, color: "#000000" });

// Carcassa con alettatura
label("Carcassa \\ con alettatura", [3.18, 3.38], { anchor: "above-right", size: 9, color: blue });

// Dente rotore
const pDenteR = polar(1.48, -81);
const pDenteRStart = [-0.80, -2.80];
arrow(pDenteRStart, pDenteR, { stroke: red, width: 0.9, headSize: 0.14, headAngle: 22 });
label("Dente \\ rotore", [-0.82, -2.84], { anchor: "below-left", size: 9, color: red });

// Cava rotore
const pCavaR = polar(1.42, -72);
const pCavaRStart = [0.95, -3.56];
arrow(pCavaRStart, pCavaR, { stroke: blue, width: 0.9, headSize: 0.14, headAngle: 22 });
label("Cava rotore", [0.95, -3.62], { anchor: "below", size: 9, color: blue });

// Cava statore
const pCavaS = polar(2.15, -90 + 2 * (180 / 7));
const pCavaSStart = [2.42, -2.56];
line(pCavaSStart, pCavaS, { stroke: blue, width: 0.9 });
circle(pCavaS, 0.05, { fill: blue, stroke: null });
label("Cava \\ statore", [2.44, -2.60], { anchor: "below-right", size: 9, color: blue });

// Dente statore
const pDenteS = polar(2.20, -90 + 2.5 * (180 / 7));
const pDenteSStart = [3.35, -1.66];
line(pDenteSStart, pDenteS, { stroke: red, width: 0.9 });
circle(pDenteS, 0.05, { fill: red, stroke: null });
label("Dente \\ statore", [3.40, -1.68], { anchor: "below-right", size: 9, color: red });
```)

// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 0.9cm, ```js
// Proiezione prospettica 3D -> 2D calibrata sulla figura (y rigorosamente verticale)
const O2 = [-0.04, 0.34];
const Lx = 1.20, Ly = 1.87, Lz = 3.20;
const px = [1.114 / Lx, -0.598 / Lx];
const pz = [-2.530 / Lz, -1.304 / Lz];
const wx = 0.033 / Lx;
const wz = -0.370 / Lz;

function proj(X, Y, Z) {
  const w = 1 + wx * X + wz * Z;
  return [
    (px[0] * X + pz[0] * Z + O2[0]) / w,
    (px[1] * X + Y + pz[1] * Z + O2[1]) / w
  ];
}

// Funzioni di utilità 2D
function sub(a, b) { return [a[0] - b[0], a[1] - b[1]]; }
function add(a, b) { return [a[0] + b[0], a[1] + b[1]]; }
function mul(v, s) { return [v[0] * s, v[1] * s]; }
function len(v) { return Math.hypot(v[0], v[1]); }
function norm(v) { const l = len(v); return l > 0 ? [v[0] / l, v[1] / l] : [1, 0]; }
function dot(a, b) { return a[0] * b[0] + a[1] * b[1]; }

function arrowHead(tip, dir, length, halfW, color) {
  const u = norm(dir);
  const n = [-u[1], u[0]];
  const base = sub(tip, mul(u, length));
  const p1 = add(base, mul(n, halfW));
  const p2 = add(base, mul(n, -halfW));
  polygon([tip, p1, p2], { fill: color, stroke: color, width: 0.3, join: "miter" });
}

function drawVector(p0, p1, opts) {
  const w = opts.width || 1.7;
  const col = opts.color || "black";
  const hl = opts.headLen || 0.24;
  const hw = opts.headW || 0.075;
  const d = sub(p1, p0);
  const u = norm(d);
  const endShaft = sub(p1, mul(u, hl * 0.85));
  line(p0[0], p0[1], endShaft[0], endShaft[1], { stroke: col, width: w, cap: "butt" });
  arrowHead(p1, d, hl, hw, col);
}

function drawLeader(from, to) {
  const d = sub(to, from);
  const u = norm(d);
  const endShaft = sub(to, mul(u, 0.12));
  line(from[0], from[1], endShaft[0], endShaft[1], { stroke: "#222", width: 0.55 });
  arrowHead(to, d, 0.15, 0.042, "#222");
}

// Arco angolare con doppie frecce e spazio opzionale per l'etichetta
function drawAngleArc(center, r, deg1, deg2, opts) {
  const col = (opts && opts.color) || "#222";
  const w = (opts && opts.width) || 0.55;
  const gapDeg = (opts && opts.gapDeg) || 0;
  const hl = (opts && opts.headLen) || 0.14;
  const hw = (opts && opts.headW) || 0.038;

  let a1 = deg1, a2 = deg2;
  if (a2 < a1) { const t = a1; a1 = a2; a2 = t; }
  const mid = 0.5 * (a1 + a2);

  if (gapDeg > 0 && (a2 - a1) > gapDeg + 4) {
    arc(center[0], center[1], r, a1, mid - gapDeg / 2, { stroke: col, width: w });
    arc(center[0], center[1], r, mid + gapDeg / 2, a2, { stroke: col, width: w });
  } else {
    arc(center[0], center[1], r, a1, a2, { stroke: col, width: w });
  }

  // Punte tangenti alle due estremità
  const pStart = [center[0] + r * Math.cos(rad(a1)), center[1] + r * Math.sin(rad(a1))];
  const tStart = [Math.sin(rad(a1)), -Math.cos(rad(a1))];
  arrowHead(pStart, tStart, hl, hw, col);

  const pEnd = [center[0] + r * Math.cos(rad(a2)), center[1] + r * Math.sin(rad(a2))];
  const tEnd = [-Math.sin(rad(a2)), Math.cos(rad(a2))];
  arrowHead(pEnd, tEnd, hl, hw, col);
}

// Cilindro 3D coassiale lungo Z con centro asse (0, yAxis, Z)
function drawCylinder3D(R, yAxis, zBack, zFront, opts) {
  const N = 120;
  const cBack = proj(0, yAxis, zBack);
  const cFront = proj(0, yAxis, zFront);
  const axisDir = norm(sub(cBack, cFront));
  const normalUp = [-axisDir[1], axisDir[0]]; // perpendicolare all'asse verso alto-sinistra
  const gradAngle = deg(Math.atan2(normalUp[1], normalUp[0]));

  function ringPoints(Z) {
    const pts = [];
    for (let i = 0; i < N; i++) {
      const th = (2 * Math.PI * i) / N;
      pts.push(proj(R * Math.sin(th), yAxis + R * Math.cos(th), Z));
    }
    return pts;
  }

  const backRing = ringPoints(zBack);
  const frontRing = ringPoints(zFront);

  // Trova gli indici di silhouette (estremi lungo normalUp)
  function findExtremes(ring, center) {
    let iMax = 0, iMin = 0;
    let vMax = -1e9, vMin = 1e9;
    for (let i = 0; i < N; i++) {
      const v = dot(sub(ring[i], center), normalUp);
      if (v > vMax) { vMax = v; iMax = i; }
      if (v < vMin) { vMin = v; iMin = i; }
    }
    return { iMax, iMin };
  }

  const eBack = findExtremes(backRing, cBack);
  const eFront = findExtremes(frontRing, cFront);

  // Costruisce l'arco posteriore esterno (lato rivolto verso axisDir, cioè dietro-destra)
  function pickArc(ring, iStart, iEnd, preferDir, center) {
    const a1 = [], a2 = [];
    for (let i = iStart; ; i = (i + 1) % N) {
      a1.push(ring[i]);
      if (i === iEnd) break;
    }
    for (let i = iStart; ; i = (i - 1 + N) % N) {
      a2.push(ring[i]);
      if (i === iEnd) break;
    }
    const m1 = a1[Math.floor(a1.length / 2)];
    const m2 = a2[Math.floor(a2.length / 2)];
    return dot(sub(m1, center), preferDir) > dot(sub(m2, center), preferDir) ? a1 : a2;
  }

  const backArc = pickArc(backRing, eBack.iMin, eBack.iMax, axisDir, cBack);
  const frontArc = pickArc(frontRing, eFront.iMax, eFront.iMin, mul(axisDir, -1), cFront);

  const bodyPoly = [...backArc, ...frontArc];
  const cylGrad = linearGradient(
    [
      ["#888888", 0.0],
      ["#b0b0b0", 0.16],
      ["#d4d4d4", 0.36],
      ["#efefef", 0.58],
      ["#fbfbfb", 0.74],
      ["#dcdcdc", 0.88],
      ["#9e9e9e", 1.0]
    ],
    { angle: gradAngle }
  );

  const sw = (opts && opts.strokeWidth) || 0.85;
  polygon(bodyPoly, { fill: cylGrad, stroke: "#333", width: sw, join: "round" });

  // Faccia anteriore
  if (!opts || opts.showFrontFace !== false) {
    const faceGrad = linearGradient(["#d0d0d0", "#e9e9e9", "#f4f4f4"], { angle: gradAngle });
    polygon(frontRing, { fill: faceGrad, stroke: "#333", width: sw, join: "round" });
  }

  return { cBack, cFront, frontRing, backRing, axisDir, normalUp };
}

// Parametri geometrici del cilindro primitivo e dell'albero
const R = 0.95;
const yAxis = -R;
const zCylBack = -2.55;
const zCylFront = 1.68;
const rShaftBack = 0.25;
const zShaftBackEnd = -4.30;
const rShaftFront = 0.30;
const zShaftFrontEnd = 2.40;

// 1. Raggi radiali dietro il perno posteriore
const cRearEnd = proj(0, yAxis, zShaftBackEnd);
const rearRayAngles = [90, 30, -30, -90, 150];
for (const a of rearRayAngles) {
  const r0 = 0.22, r1 = 0.62;
  line(
    cRearEnd[0] + r0 * Math.cos(rad(a)),
    cRearEnd[1] + r0 * Math.sin(rad(a)),
    cRearEnd[0] + r1 * Math.cos(rad(a)),
    cRearEnd[1] + r1 * Math.sin(rad(a)),
    { stroke: "#555", width: 0.65 }
  );
}

// 2. Perno posteriore
drawCylinder3D(rShaftBack, yAxis, zShaftBackEnd, zCylBack + 0.15, {
  strokeWidth: 0.75,
  showFrontFace: false
});

// 3. Cilindro primitivo
drawCylinder3D(R, yAxis, zCylBack, zCylFront, {
  strokeWidth: 0.9,
  showFrontFace: true
});

// 4. Perno anteriore e asse di rotazione
const frontShaft = drawCylinder3D(rShaftFront, yAxis, zCylFront - 0.05, zShaftFrontEnd, {
  strokeWidth: 0.8,
  showFrontFace: true
});

// Croce e prolungamento dell'asse sul perno anteriore
const cFrontEnd = frontShaft.cFront;
const axisBackPt = proj(0, yAxis, zShaftFrontEnd - 0.55);
const axisFwdPt = proj(0, yAxis, zShaftFrontEnd + 0.52);
line(axisFwdPt[0], axisFwdPt[1], axisBackPt[0], axisBackPt[1], {
  stroke: "#444",
  width: 0.55,
  dash: "dash-dotted"
});
line(cFrontEnd[0], cFrontEnd[1] - 0.52, cFrontEnd[0], cFrontEnd[1] + 0.52, {
  stroke: "#444",
  width: 0.55,
  dash: "dash-dotted"
});

// 5. Freccia curva di rotazione n_W attorno al perno anteriore
const rotPts = [];
const rotN = 32;
for (let i = 0; i <= rotN; i++) {
  const t = i / rotN;
  const ang = rad(lerp(-70, -215, t));
  const rx = 0.54, ry = 0.62;
  rotPts.push([
    cFrontEnd[0] + rx * Math.cos(ang),
    cFrontEnd[1] + ry * Math.sin(ang)
  ]);
}
polyline(rotPts, { stroke: "#222", width: 0.7 });
arrowHead(
  rotPts[rotPts.length - 1],
  sub(rotPts[rotPts.length - 1], rotPts[rotPts.length - 3]),
  0.16,
  0.048,
  "#222"
);

// 6. Elica primitiva sulla superficie del cilindro
const helixPts = [];
const tanLambdaHelix = Lx / Lz; // coerenza con il parallelepipedo delle forze
for (let i = 0; i <= 50; i++) {
  const th = rad(lerp(0, 108, i / 50));
  const X = R * Math.sin(th);
  const Y = yAxis + R * Math.cos(th);
  const Z = -R * tanLambdaHelix * th;
  helixPts.push(proj(X, Y, Z));
}
polyline(helixPts, { stroke: "#111", width: 1.5, cap: "round" });

// 7. Vertici del parallelepipedo delle forze
const pO   = proj(0, 0, 0);
const pX   = proj(Lx, 0, 0);
const pY   = proj(0, Ly, 0);
const pZ   = proj(0, 0, Lz);
const pXY  = proj(Lx, Ly, 0);
const pYZ  = proj(0, Ly, Lz);
const pXZ  = proj(Lx, 0, Lz);
const pXYZ = proj(Lx, Ly, Lz);

// Assi coordinati x, y, z
const axisYEnd = [pO[0], 2.86];
line(pY[0], pY[1], axisYEnd[0], axisYEnd[1], { stroke: "#444", width: 0.65 });

const dirX = norm(sub(pX, pO));
const axisXEnd = add(pX, mul(dirX, 1.32));
line(pX[0], pX[1], axisXEnd[0], axisXEnd[1], { stroke: "#444", width: 0.65 });

const dirZ = norm(sub(pZ, pO));
const axisZEnd = add(pZ, mul(dirZ, 0.72));
line(pZ[0], pZ[1], axisZEnd[0], axisZEnd[1], { stroke: "#444", width: 0.65 });

// Linea d'azione della forza d'attrito da O verso destra
const pF = [2.94, 0.02];
line(pO[0], pO[1], pF[0], pF[1], { stroke: "#444", width: 0.6, dash: "dash-dotted" });

// 8. Parallelepipedo tratteggiato e diagonali interne
const dashOpt = { stroke: "#555", width: 0.6, dash: [4.2, 2.4] };
// Spigoli verticali
line(pZ[0], pZ[1], pYZ[0], pYZ[1], dashOpt);
line(pXZ[0], pXZ[1], pXYZ[0], pXYZ[1], dashOpt);
line(pX[0], pX[1], pXY[0], pXY[1], dashOpt);
// Spigoli lungo Z
line(pY[0], pY[1], pYZ[0], pYZ[1], dashOpt);
line(pXY[0], pXY[1], pXYZ[0], pXYZ[1], dashOpt);
line(pX[0], pX[1], pXZ[0], pXZ[1], dashOpt);
// Spigoli lungo X
line(pY[0], pY[1], pXY[0], pXY[1], dashOpt);
line(pZ[0], pZ[1], pXZ[0], pXZ[1], dashOpt);
line(pYZ[0], pYZ[1], pXYZ[0], pXYZ[1], dashOpt);
// Diagonali delle facce yz e xz (per gli angoli phi_t, phi_n, lambda)
line(pO[0], pO[1], pYZ[0], pYZ[1], dashOpt);
line(pO[0], pO[1], pXZ[0], pXZ[1], dashOpt);

// 9. Archi angolari sul parallelepipedo (phi_t, phi_n, lambda)
function angleOf(from, to) {
  return deg(Math.atan2(to[1] - from[1], to[0] - from[0]));
}

const angYZ  = angleOf(pO, pYZ);   // ~ 164.8 deg
const angZ   = angleOf(pO, pZ);    // ~ -155.2 deg -> 204.8 deg
const angXYZ = angleOf(pO, pXYZ);  // ~ 176.7 deg
const angXZ  = angleOf(pO, pXZ);   // ~ -128.6 deg -> 231.4 deg

const aYZ  = angYZ < 0 ? angYZ + 360 : angYZ;
const aZ   = angZ < 0 ? angZ + 360 : angZ;
const aXYZ = angXYZ < 0 ? angXYZ + 360 : angXYZ;
const aXZ  = angXZ < 0 ? angXZ + 360 : angXZ;

// Arco phi_t (tra diagonale O->YZ e W^z)
const rPhiT = 3.34;
drawAngleArc(pO, rPhiT, aYZ, aZ, { gapDeg: 8 });
const midPhiT = rad(0.5 * (aYZ + aZ));
label("$phi_t$", pO[0] + rPhiT * Math.cos(midPhiT), pO[1] + rPhiT * Math.sin(midPhiT), {
  anchor: "center",
  size: 9
});

// Arco phi_n (tra W e diagonale di base O->XZ)
const rPhiN = 1.62;
drawAngleArc(pO, rPhiN, aXYZ, aXZ, { gapDeg: 14 });
const midPhiN = rad(0.5 * (aXYZ + aXZ));
label("$phi_n$", pO[0] + rPhiN * Math.cos(midPhiN), pO[1] + rPhiN * Math.sin(midPhiN), {
  anchor: "center",
  size: 9
});

// Arco lambda (tra W^z e diagonale di base O->XZ)
const rLam1 = 0.88;
drawAngleArc(pO, rLam1, aZ, aXZ, { gapDeg: 0, headLen: 0.12, headW: 0.034 });
const midLam1 = rad(0.5 * (aZ + aXZ));
label("$lambda$", pO[0] + (rLam1 + 0.16) * Math.cos(midLam1), pO[1] + (rLam1 + 0.16) * Math.sin(midLam1), {
  anchor: "left",
  size: 8.5
});

// 10. Vettori principali delle forze convergenti in O
drawVector(pY, pO, { width: 1.5, headLen: 0.25, headW: 0.08 });
drawVector(pZ, pO, { width: 1.5, headLen: 0.25, headW: 0.08, color: "rgba(255, 255, 255, 0.4)" });
drawVector(pX, pO, { width: 1.5, headLen: 0.24, headW: 0.075 });
drawVector(pXYZ, pO, { width: 1.5, headLen: 0.25, headW: 0.08 });

// 11. Diagramma della forza d'attrito W_f = f W a destra
const dirWf = norm(sub(pF, pO));
const pWfTail = add(pF, mul(dirWf, 1.58));

// Scomposizione esatta lungo le direzioni degli assi z (in alto-destra) e x (in basso-destra)
const uz = [1, 0.53];
const ux = [1, -0.62];
const vWf = sub(pWfTail, pF);
const det = uz[0] * ux[1] - uz[1] * ux[0];
const cZ = (vWf[0] * ux[1] - vWf[1] * ux[0]) / det;
const cX = (uz[0] * vWf[1] - uz[1] * vWf[0]) / det;

const pFsinTail = add(pF, mul(uz, cZ));
const pFcosTail = add(pF, mul(ux, cX));

// Chiusura tratteggiata del parallelogramma d'attrito
line(pFsinTail[0], pFsinTail[1], pWfTail[0], pWfTail[1], dashOpt);
line(pFcosTail[0], pFcosTail[1], pWfTail[0], pWfTail[1], dashOpt);

// Arco angolo lambda sul diagramma d'attrito
const angWf   = angleOf(pF, pWfTail);
const angFcos = angleOf(pF, pFcosTail);
const rLam2 = 1.02;
drawAngleArc(pF, rLam2, angFcos, angWf, { gapDeg: 0, headLen: 0.12, headW: 0.034 });
const midLam2 = rad(0.5 * (angFcos + angWf));
label("$lambda$", pF[0] + (rLam2 + 0.14) * Math.cos(midLam2), pF[1] + (rLam2 + 0.14) * Math.sin(midLam2), {
  anchor: "below-right",
  size: 8.5
});

// Tre vettori della forza d'attrito convergenti in pF
drawVector(pFsinTail, pF, { width: 1.5, headLen: 0.22, headW: 0.068 });
drawVector(pFcosTail, pF, { width: 1.5, headLen: 0.22, headW: 0.068 });
drawVector(pWfTail, pF, { width: 1.5, headLen: 0.23, headW: 0.072 });

// 12. Frecce di richiamo e annotazioni
const helixRefPt = helixPts[33];
drawLeader([0.92, -1.66], add(helixRefPt, [0.02, -0.02]));
drawLeader([0.05, -2.35], [-0.46, -1.96]);
drawLeader([3.34, 0.62], [3.36, 0.25]);
drawLeader([4.42, -0.66], [4.26, -0.15]);

// 13. Etichette
label("$y$", axisYEnd[0] + 0.08, axisYEnd[1] - 0.02, { anchor: "right", size: 9.5 });
label("$x$", axisXEnd[0] + 0.06, axisXEnd[1] - 0.02, { anchor: "right", size: 9.5 });
label("$z$", axisZEnd[0] - 0.06, axisZEnd[1] - 0.02, { anchor: "left", size: 9.5 });

label("$W^y$", pO[0] + 0.10, 1.66, { anchor: "right", size: 9.5 });
label("$W^z$", -3.5, -1.16, { anchor: "above-left", size: 9.5 });
label("$W^x$", 0.36, -0.12, { anchor: "below", size: 9.5 });
label("$W$", -1.98, 0.28, { anchor: "below", size: 9.5 });

label("$n_W$", cFrontEnd[0] - 0.5, cFrontEnd[1] + 0.44, { anchor: "above-left", size: 9.5 });

label("Elica primitiva", 0.52, -1.80, { anchor: "right", size: 9 });
label("Cilindro primitivo", 0.08, -2.36, { anchor: "right", size: 9 });

label("$f W sin lambda$", 3.30, 0.72, { anchor: "above", size: 9 });
label("$f W cos lambda$", 3.16, -0.48, { anchor: "below", size: 9 });
label("$W_f = f W$", 4.46, -0.74, { anchor: "below", size: 9 });
```)

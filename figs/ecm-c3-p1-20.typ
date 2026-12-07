// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
// figura jsdraw (niente @preview/cetz: qui)
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici ---
const beta = 30;
const pn = 1.00;
const pt = pn / Math.cos(rad(beta));
const px = pn / Math.sin(rad(beta));
const alphaN = 20;
const alphaT = deg(Math.atan(Math.tan(rad(alphaN)) / Math.cos(rad(beta))));

const a = 0.24;
const d = 0.28;
const hBase = 0.56;

// Dimensioni vista in pianta (dentatura elicoidale)
const W = 4.60;
const H = 2.80;
const tanBeta = Math.tan(rad(beta));
const yLeft0 = 0.60;
const c0 = yLeft0 * tanBeta; // intersezione asse dente k=0 con y=0

// --- Palette e stili condivisi ---
const COL_T = "#1d4ed8"; // piano trasversale t (Sezione A-A)
const COL_N = "#b91c1c"; // piano normale n (Sezione B-B)
const COL_MUTED = "#475569";

const ST_MAIN = { stroke: "#0f172a", width: 0.95, join: "round" };
const ST_CREST = { stroke: "#1e293b", width: 0.72 };
const ST_ROOT = { stroke: "#64748b", width: 0.45 };
const ST_AXIS = { stroke: "#64748b", width: 0.42, dash: [5.5, 2.0, 1.1, 2.0] };
const ST_PITCH = { stroke: "#0f172a", width: 0.62, dash: [6.5, 2.0, 1.2, 2.0] };
const ST_DIM = { stroke: "#334155", width: 0.50 };
const ST_DIM_T = { stroke: COL_T, width: 0.55 };
const ST_DIM_N = { stroke: COL_N, width: 0.55 };
const ST_CUT_LINE_T = { stroke: COL_T, width: 0.60, dash: [6.5, 2.0, 1.2, 2.0] };
const ST_CUT_END_T = { stroke: COL_T, width: 1.45, cap: "butt" };
const ST_CUT_LINE_N = { stroke: COL_N, width: 0.60, dash: [6.5, 2.0, 1.2, 2.0] };
const ST_CUT_END_N = { stroke: COL_N, width: 1.45, cap: "butt" };
const ST_HATCH = { stroke: "#64748b", width: 0.36 };

// --- Helper geometrici ---
function clipHatchPoly(pts, angDeg, step, opts) {
  const ar = rad(angDeg);
  const dx = Math.cos(ar);
  const dy = Math.sin(ar);
  const nx = -dy;
  const ny = dx;

  let sMin = Infinity;
  let sMax = -Infinity;
  for (const [x, y] of pts) {
    const s = nx * x + ny * y;
    if (s < sMin) sMin = s;
    if (s > sMax) sMax = s;
  }

  const n = pts.length;
  for (let s = sMin + step * 0.5; s < sMax; s += step) {
    const ts = [];
    for (let i = 0; i < n; i++) {
      const [x1, y1] = pts[i];
      const [x2, y2] = pts[(i + 1) % n];
      const s1 = nx * x1 + ny * y1;
      const s2 = nx * x2 + ny * y2;
      if ((s1 <= s && s2 > s) || (s2 <= s && s1 > s)) {
        const u = (s - s1) / (s2 - s1);
        const ix = x1 + u * (x2 - x1);
        const iy = y1 + u * (y2 - y1);
        ts.push(dx * ix + dy * iy);
      }
    }
    ts.sort((u1, u2) => u1 - u2);
    for (let k = 0; k + 1 < ts.length; k += 2) {
      const t1 = ts[k];
      const t2 = ts[k + 1];
      const p1 = [dx * t1 + nx * s, dy * t1 + ny * s];
      const p2 = [dx * t2 + nx * s, dy * t2 + ny * s];
      line(p1, p2, opts);
    }
  }
}

function clipSegmentToRect(x1, y1, x2, y2, xmin, ymin, xmax, ymax) {
  let t0 = 0;
  let t1 = 1;
  const dx = x2 - x1;
  const dy = y2 - y1;
  const checks = [
    [-dx, x1 - xmin],
    [dx, xmax - x1],
    [-dy, y1 - ymin],
    [dy, ymax - y1]
  ];
  for (const [p, q] of checks) {
    if (Math.abs(p) < 1e-9) {
      if (q < 0) return null;
    } else {
      const r = q / p;
      if (p < 0) {
        if (r > t1) return null;
        if (r > t0) t0 = r;
      } else {
        if (r < t0) return null;
        if (r < t1) t1 = r;
      }
    }
  }
  return [[x1 + t0 * dx, y1 + t0 * dy], [x1 + t1 * dx, y1 + t1 * dy]];
}

function clipPolyToRect(pts, xmin, ymin, xmax, ymax) {
  const clipEdge = (poly, inside, intersect) => {
    const out = [];
    const n = poly.length;
    if (n === 0) return out;
    for (let i = 0; i < n; i++) {
      const curr = poly[i];
      const prev = poly[(i + n - 1) % n];
      const currIn = inside(curr);
      const prevIn = inside(prev);
      if (currIn) {
        if (!prevIn) out.push(intersect(prev, curr));
        out.push(curr);
      } else if (prevIn) {
        out.push(intersect(prev, curr));
      }
    }
    return out;
  };
  let p = pts;
  p = clipEdge(p, q => q[0] >= xmin, (u, v) => [xmin, u[1] + (v[1] - u[1]) * (xmin - u[0]) / (v[0] - u[0])]);
  p = clipEdge(p, q => q[0] <= xmax, (u, v) => [xmax, u[1] + (v[1] - u[1]) * (xmax - u[0]) / (v[0] - u[0])]);
  p = clipEdge(p, q => q[1] >= ymin, (u, v) => [u[0] + (v[0] - u[0]) * (ymin - u[1]) / (v[1] - u[1]), ymin]);
  p = clipEdge(p, q => q[1] <= ymax, (u, v) => [u[0] + (v[0] - u[0]) * (ymax - u[1]) / (v[1] - u[1]), ymax]);
  return p;
}

function rackSectionPoly(pitch, alphaDeg, add, ded, baseH) {
  const tanA = Math.tan(rad(alphaDeg));
  const hwTip = pitch * 0.25 - add * tanA;
  const hwRoot = pitch * 0.25 + ded * tanA;
  const yTip = add;
  const yRoot = -ded;
  const yBack = -(ded + baseH);

  const pts = [];
  const xStart = -1.5 * pitch - 0.14;
  const xEnd = 1.5 * pitch + 0.14;

  pts.push([xStart, yBack]);
  pts.push([xStart, yRoot]);
  for (let k = -1; k <= 1; k++) {
    const xc = k * pitch;
    pts.push([xc - hwRoot, yRoot]);
    pts.push([xc - hwTip, yTip]);
    pts.push([xc + hwTip, yTip]);
    pts.push([xc + hwRoot, yRoot]);
  }
  pts.push([xEnd, yRoot]);
  pts.push([xEnd, yBack]);
  return pts;
}

// --- Vista in pianta (dentatura elicoidale con rilievo ombreggiato) ---
// Fondo vani tra i denti
rect(0, 0, W, H, { stroke: null, fill: "#f1f5f9" });

const hwTipT = pt * 0.25 - a * Math.tan(rad(alphaT));
const hwRootT = pt * 0.25 + d * Math.tan(rad(alphaT));

const drawStrip = (ck, off1, off2, fillCol) => {
  const raw = [
    [ck + off1, 0],
    [ck + off2, 0],
    [ck + off2 - H * tanBeta, H],
    [ck + off1 - H * tanBeta, H]
  ];
  const clipped = clipPolyToRect(raw, 0, 0, W, H);
  if (clipped.length >= 3) {
    polygon(clipped, { fill: fillCol, stroke: null });
  }
};

const drawToothLine = (ck, offset, opts) => {
  const xBot = ck + offset;
  const xTop = xBot - H * tanBeta;
  const seg = clipSegmentToRect(xBot, 0, xTop, H, 0, 0, W, H);
  if (seg) line(seg[0], seg[1], opts);
};

// Prima riempimenti dei fianchi e delle creste (effetto rilievo)
for (let k = -1; k <= 6; k++) {
  const ck = c0 + k * pt;
  drawStrip(ck, -hwRootT, -hwTipT, "#cbd5e1"); // fianco sinistro in ombra
  drawStrip(ck, hwTipT, hwRootT, "#e2e8f0");   // fianco destro
  drawStrip(ck, -hwTipT, hwTipT, "#ffffff");   // cresta del dente
}

// Poi spigoli e assi dei denti
for (let k = -1; k <= 6; k++) {
  const ck = c0 + k * pt;
  drawToothLine(ck, -hwRootT, ST_ROOT);
  drawToothLine(ck, hwRootT, ST_ROOT);
  drawToothLine(ck, -hwTipT, ST_CREST);
  drawToothLine(ck, hwTipT, ST_CREST);
  drawToothLine(ck, 0, ST_AXIS);
}

// Contorno esterno della vista in pianta
rect(0, 0, W, H, { stroke: "#0f172a", width: 1.0, fill: null });

// --- Piano di taglio A-A (trasversale t, blu) ---
const yCutA = 0.28;
line([-0.36, yCutA], [W + 0.36, yCutA], ST_CUT_LINE_T);
line([-0.36, yCutA], [-0.02, yCutA], ST_CUT_END_T);
line([W + 0.02, yCutA], [W + 0.36, yCutA], ST_CUT_END_T);
arrow([-0.26, yCutA], [-0.26, yCutA - 0.44], { stroke: COL_T, width: 0.85, headSize: 0.13 });
arrow([W + 0.26, yCutA], [W + 0.26, yCutA - 0.44], { stroke: COL_T, width: 0.85, headSize: 0.13 });
label("$A$", [-0.36, yCutA - 0.22], { anchor: "right", size: 8.8, color: COL_T });
label("$A$", [W + 0.36, yCutA - 0.22], { anchor: "left", size: 8.8, color: COL_T });

// --- Piano di taglio B-B (normale n, inclinato di +beta, rosso) ---
const uB = [Math.cos(rad(beta)), Math.sin(rad(beta))];
const vLookB = [Math.sin(rad(beta)), -Math.cos(rad(beta))]; // vista verso basso-destra
const bEnter = [0.85, 0];
const bExit = [W, (W - 0.85) * tanBeta];
const bStart = vsub(bEnter, vmul(uB, 0.38));
const bEnd = vadd(bExit, vmul(uB, 0.38));

line(bStart, bEnd, ST_CUT_LINE_N);
line(bStart, vadd(bStart, vmul(uB, 0.32)), ST_CUT_END_N);
line(vsub(bEnd, vmul(uB, 0.32)), bEnd, ST_CUT_END_N);

const bArr1 = vadd(bStart, vmul(uB, 0.08));
const bArr2 = vsub(bEnd, vmul(uB, 0.08));
arrow(bArr1, vadd(bArr1, vmul(vLookB, 0.42)), { stroke: COL_N, width: 0.85, headSize: 0.13 });
arrow(bArr2, vadd(bArr2, vmul(vLookB, 0.42)), { stroke: COL_N, width: 0.85, headSize: 0.13 });
label("$B$", vsub(bArr1, vmul(uB, 0.14)), { anchor: "below-left", dx: -0.02, dy: -0.06, size: 8.8, color: COL_N });
label("$B$", vadd(bArr2, vmul(uB, 0.12)), { anchor: "above-right", dx: 0.02, dy: 0.02, size: 8.8, color: COL_N });

// --- Angolo d'elica beta e direzione assiale (in alto sul dente k=2) ---
const xTop2 = c0 + 2 * pt - H * tanBeta;
const pBeta = [xTop2, H];
line(pBeta, [xTop2, H + 1.06], ST_AXIS);
line(pBeta, polar(1.10, 90 + beta, pBeta), ST_DIM);
arcArrow(pBeta[0], pBeta[1], 0.74, 90, 90 + beta, { ...ST_DIM, head: "both", headSize: 0.095 });
label("$beta$", polar(0.95, 90 + beta / 2, pBeta), { anchor: "center", size: 8.8 });

// --- Quota passo trasversale pt (in alto tra k=3 e k=4, blu) ---
const xTop3 = c0 + 3 * pt - H * tanBeta;
const xTop4 = c0 + 4 * pt - H * tanBeta;
dimension([xTop3, H], [xTop4, H], "$p_t$", {
  offset: 0.50, extension: 0.10, gap: 0.06, headSize: 0.11,
  ...ST_DIM_T, labelOpts: { size: 8.6, dy: 0.04, color: COL_T }
});

// --- Quota passo assiale px (a sinistra FUORI dalla figura, tra k=0 e k=1) ---
const yLeft1 = yLeft0 + px;
dimension([0, yLeft0], [0, yLeft1], "$p_x$", {
  offset: 0.56, extension: 0.10, gap: 0.06, headSize: 0.11,
  ...ST_DIM, labelOpts: { size: 8.6, dx: -0.06 }
});

// --- Quota passo normale pn (tra gli assi k=2 e k=3, perpendicolare ai denti, rosso) ---
const yPnRef = 1.95;
const pPn1 = [c0 + 2 * pt - yPnRef * tanBeta, yPnRef];
const pPn2 = vadd(pPn1, vmul(uB, pn));
const nTooth = [-Math.sin(rad(beta)), Math.cos(rad(beta))];
line(vsub(pPn1, vmul(nTooth, 0.10)), vadd(pPn1, vmul(nTooth, 0.10)), ST_DIM_N);
line(vsub(pPn2, vmul(nTooth, 0.10)), vadd(pPn2, vmul(nTooth, 0.10)), ST_DIM_N);
arrow(mid(pPn1, pPn2, 0.28), pPn1, { ...ST_DIM_N, headSize: 0.10 });
arrow(mid(pPn1, pPn2, 0.72), pPn2, { ...ST_DIM_N, headSize: 0.10 });
const pnLabelPt = mid(pPn1, pPn2, 0.5);
rect(pnLabelPt[0] - 0.19, pnLabelPt[1] - 0.14, 0.38, 0.28, { fill: "white", stroke: null });
label("$p_n$", pnLabelPt, { anchor: "center", size: 8.4, color: COL_N });

// --- Sezione A-A (piano trasversale t, in basso) ---
const xCenterA = W * 0.5;
const yPitchA = -1.70;

push();
translate(xCenterA, yPitchA);
const polyA = rackSectionPoly(pt, alphaT, a, d, hBase);
polygon(polyA, { fill: "#f8fafc", stroke: null });
clipHatchPoly(polyA, 45, 0.18, ST_HATCH);
polygon(polyA, ST_MAIN);
line([-1.5 * pt - 0.34, 0], [1.5 * pt + 0.34, 0], ST_PITCH);

// Passo trasversale pt sulla sezione A-A
dimension([-pt, a], [0, a], "$p_t$", {
  offset: 0.40, extension: 0.08, gap: 0.06, headSize: 0.10,
  ...ST_DIM_T, labelOpts: { size: 8.2, dy: 0.04, color: COL_T }
});

// Angolo di pressione trasversale alpha_t sul fianco destro del dente k=1
const xFlankA = pt + pt * 0.25;
const pFlankA = [xFlankA, 0];
line(pFlankA, [xFlankA, 1.00], ST_DIM_T);
line(pFlankA, polar(1.06, 90 + alphaT, pFlankA), ST_DIM_T);
arcArrow(xFlankA, 0, 0.76, 90 - 20, 90, { ...ST_DIM_T, headSize: 0.095 });
arcArrow(xFlankA, 0, 0.76, 90 + alphaT + 20, 90 + alphaT, { ...ST_DIM_T, headSize: 0.095 });
label("$alpha_t$", polar(0.98, 90 + alphaT / 2, pFlankA), { anchor: "center", size: 8.6, color: COL_T });
pop();

label("#align(center)[#text(fill: rgb(\"#1d4ed8\"), weight: \"bold\")[Sezione _A-A_] \\ (piano trasversale $t$)]", [xCenterA, yPitchA - d - hBase - 0.14], {
  anchor: "below", size: 7.8
});

// --- Sezione B-B (piano normale n, a destra, inclinata di +beta, denti verso l'alto) ---
const bSecOrigin = [7.40, 1.35];

push();
translate(bSecOrigin[0], bSecOrigin[1]);
rotate(beta);
const polyB = rackSectionPoly(pn, alphaN, a, d, hBase);
polygon(polyB, { fill: "#f8fafc", stroke: null });
clipHatchPoly(polyB, 45, 0.17, ST_HATCH);
polygon(polyB, ST_MAIN);
line([-1.5 * pn - 0.34, 0], [1.5 * pn + 0.34, 0], ST_PITCH);

// Passo normale pn sulla sezione B-B
dimension([-pn, a], [0, a], "$p_n$", {
  offset: 0.40, extension: 0.08, gap: 0.06, headSize: 0.10,
  ...ST_DIM_N, labelOpts: { size: 8.2, dy: 0.04, color: COL_N }
});

// Angolo di pressione normale alpha_n sul fianco destro del dente k=1
const xFlankB = pn + pn * 0.25;
const pFlankB = [xFlankB, 0];
line(pFlankB, [xFlankB, 1.00], ST_DIM_N);
line(pFlankB, polar(1.06, 90 + alphaN, pFlankB), ST_DIM_N);
arcArrow(xFlankB, 0, 0.76, 90 - 20, 90, { ...ST_DIM_N, headSize: 0.095 });
arcArrow(xFlankB, 0, 0.76, 90 + alphaN + 20, 90 + alphaN, { ...ST_DIM_N, headSize: 0.095 });
label("$alpha_n$", polar(0.98, 90 + alphaN / 2, pFlankB), { anchor: "center", size: 8.6, color: COL_N });
pop();

label("#align(center)[#text(fill: rgb(\"#b91c1c\"), weight: \"bold\")[Sezione _B-B_] \\ (piano normale $n$)]", [7.60, -0.42], {
  anchor: "below", size: 7.8
});
```)

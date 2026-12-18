// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const xMin = -1.6;
const xMax = 5.5;
const yMin = -1.1;
const yMax = 4.7;

const w0 = 2.9;
const cSp = 3.6;
const iSp = 2.3;

const mC = -cSp / w0;
const mI = -iSp / w0;

const pC0 = [0, cSp];
const pI0 = [0, iSp];
const pW0 = [w0, 0];

const COL_AXIS = "#000000";
const COL_C = "#8c3824";
const COL_I = "#1f4e8c";
const COL_LEADER = "#444444";

const HEAD = 0.14;
const R_PT = 0.075;
const GAP_PT = 0.13;

// --- Helper geometrico ---
function stopBefore(from, to, gap) {
  const d = vsub(to, from);
  const len = vlen(d);
  return vadd(from, vmul(d, (len - gap) / len));
}

function leader(textAnchor, elbow, target) {
  line(textAnchor, elbow, { width: 0.5, stroke: COL_LEADER });
  arrow(elbow, stopBefore(elbow, target, GAP_PT), {
    width: 0.5,
    stroke: COL_LEADER,
    headSize: HEAD
  });
}

// --- Assi ---
axes(xMin, xMax, yMin, yMax, {
  xStep: false,
  yStep: false,
  width: 0.5,
  stroke: COL_AXIS,
  headSize: HEAD
});

// --- Caratteristiche lineari ---
const xCStart = -0.65;
const xCEnd = 3.7;
line([xCStart, cSp + mC * xCStart], [xCEnd, cSp + mC * xCEnd], {
  width: 0.9,
  stroke: COL_C
});

const xIStart = -1.25;
const xIEnd = 4.15;
line([xIStart, iSp + mI * xIStart], [xIEnd, iSp + mI * xIEnd], {
  width: 0.9,
  stroke: COL_I
});

// --- Linee di richiamo per le intercette ---
const pLblC = [1.55, 3.85];
const pLblI = [1.75, 2.55];
const pLblW = [3.85, 0.85];

leader(pLblC, [0.75, 3.85], pC0);
leader(pLblI, [0.75, 2.55], pI0);
leader(pLblW, [3.45, 0.85], pW0);

// --- Punti di intercetta ---
for (const p of [pC0, pI0, pW0]) {
  circle(p, R_PT, { fill: "white", stroke: COL_AXIS, width: 0.75 });
}

// --- Etichette ---
label("$I_a$", [0, 4.6], { anchor: "left", dx: -0.16, size: 9, color: COL_I });
label("$C$", [0, 4.6], { anchor: "right", dx: 0.16, size: 9, color: COL_C });
label("$omega$", [xMax, 0], { anchor: "right", dx: 0.15, size: 9, color: COL_AXIS });
label("$0$", [0, 0], { anchor: "below-left", dx: -0.15, dy: -0.15, size: 9, color: COL_AXIS });

label("$C(omega)$", perp(pC0, pW0, 0.2, 0.6), {
  anchor: "above-right",
  size: 9,
  color: COL_C
});
label("$I_a (omega)$", perp(pI0, pW0, -0.22, 0.52), {
  anchor: "below-left",
  size: 9,
  color: COL_I
});

label('$C_("sp") = (K Phi_u V_a) / R_a$', pLblC, {
  anchor: "right",
  dx: 0.15,
  size: 9,
  color: COL_C
});
label('$I_(a,"sp") = V_a / R_a$', pLblI, {
  anchor: "right",
  dx: 0.15,
  size: 9,
  color: COL_I
});
label('$omega_0 = V_a / (K Phi_u)$', pLblW, {
  anchor: "right",
  dx: 0.15,
  size: 9,
  color: COL_AXIS
});
```)

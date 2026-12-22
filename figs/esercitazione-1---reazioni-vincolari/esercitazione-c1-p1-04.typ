// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L = 7.4;
const a = 4.2;
const A = [0, 0];
const P = [a, 0];
const B = [L, 0];

const colLoad = "#8c3824";

const ST_BEAM = { stroke: "#000000", width: 1.2, cap: "butt" };
const ST_SUP = { stroke: "#000000", width: 0.80, fill: "white", join: "miter" };
const ST_WHEEL = { stroke: "#000000", width: 0.75, fill: "white" };
const ST_GROUND = { stroke: "#000000", width: 0.85 };
const ST_HATCH = { stroke: "#444444", width: 0.40 };
const ST_MOMENT = { stroke: colLoad, width: 1.0, headSize: 0.14 };
const ST_DIM = {
  extension: 0.12,
  gap: 0.06,
  headSize: 0.12,
  stroke: "#000000",
  width: 0.55,
  labelOpts: { size: 8.5, color: "#000000" }
};

// --- Helper suolo ---
function groundHatch(cx, y, halfW, depth) {
  const x0 = cx - halfW;
  const x1 = cx + halfW;
  line(x0, y, x1, y, ST_GROUND);
  for (let hx = x0 + depth; hx <= x1 + 0.001; hx += 0.095) {
    line(hx, y, hx - depth, y - depth, ST_HATCH);
  }
}

// --- Quote ---
dimension(A, P, "$a$", { ...ST_DIM, offset: -0.64 });
dimension(P, B, "$b$", { ...ST_DIM, offset: -0.64 });
dimension(A, B, "$l$", { ...ST_DIM, offset: -1.24 });

// --- Trave ---
line(A, B, ST_BEAM);

// --- Vincoli a terra ---
const hHinge = 0.34;
const wHinge = 0.22;
polygon([[0, 0], [-wHinge, -hHinge], [wHinge, -hHinge]], ST_SUP);
groundHatch(0, -hHinge, 0.30, 0.12);
circle(A, 0.075, ST_SUP);

const hRoller = 0.26;
const wRoller = 0.20;
const rWheel = 0.04;
const yGroundB = -hRoller - 2 * rWheel;
polygon([[L, 0], [L - wRoller, -hRoller], [L + wRoller, -hRoller]], ST_SUP);
circle(L - 0.105, -hRoller - rWheel, rWheel, ST_WHEEL);
circle(L + 0.105, -hRoller - rWheel, rWheel, ST_WHEEL);
groundHatch(L, yGroundB, 0.30, 0.12);
circle(B, 0.075, ST_SUP);

// --- Coppia concentrata ---
arcArrow(a, 0, 0.28, -125, 125, ST_MOMENT);

// --- Etichette ---
label("$A$", A, { anchor: "above", dy: 0.14, size: 8.5, color: "#000000" });
label("$B$", B, { anchor: "above", dy: 0.14, size: 8.5, color: "#000000" });
label("$C$", [a + 0.02, 0.28], { anchor: "above", dy: 0.08, size: 8.5, color: colLoad });
```)

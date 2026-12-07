// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1.5cm, ```js
// --- Parametri geometrici (vista in pianta di due ruote elicoidali ingrananti) ---
const betaDeg = 24;
const tanB = Math.tan(rad(betaDeg));
const b = 2.60;     // larghezza di fascia lungo x
const H1 = 1.35;    // altezza visibile in pianta ruota 1 (superiore)
const H2 = 1.65;    // altezza visibile in pianta ruota 2 (inferiore)
const gapMesh = 0.08; // sottile fascia di ingranamento lungo y = 0

const xL = -b / 2;
const xR = b / 2;
const y1Bot = gapMesh / 2;
const y1Top = y1Bot + H1;
const y2Top = -gapMesh / 2;
const y2Bot = y2Top - H2;

const ST_BODY = { stroke: "black", width: 0.9, fill: "#f4f4f4", join: "round" };
const ST_GEAR2 = { stroke: "black", width: 0.9, fill: "#eaeaea", join: "round" };
const ST_TOOTH = { stroke: "#333333", width: 0.65 };
const ST_DASH = { stroke: "#444444", width: 0.45, dash: "dashed" };
const ST_AXIS = { stroke: "#333333", width: 0.48, dash: [8, 2.5, 1.5, 2.5] };
const ST_FORCE = { stroke: "black", width: 1.45, headSize: 0.18, headAngle: 22 };
const ST_THIN = { stroke: "#222222", width: 0.48 };
const ST_DIM = { stroke: "#222222", width: 0.48, headSize: 0.12, headAngle: 22 };

// --- Helper clipping segmento su rettangolo ---
function clipSeg(x1, y1, x2, y2, xmin, ymin, xmax, ymax) {
  let t0 = 0, t1 = 1;
  const dx = x2 - x1, dy = y2 - y1;
  for (const [p, q] of [[-dx, x1 - xmin], [dx, xmax - x1], [-dy, y1 - ymin], [dy, ymax - y1]]) {
    if (Math.abs(p) < 1e-9) { if (q < 0) return null; }
    else {
      const r = q / p;
      if (p < 0) { if (r > t1) return null; if (r > t0) t0 = r; }
      else { if (r < t0) return null; if (r < t1) t1 = r; }
    }
  }
  return [[x1 + t0 * dx, y1 + t0 * dy], [x1 + t1 * dx, y1 + t1 * dy]];
}

// --- Alberi di supporto (assi paralleli orizzontali) ---
const yAx1 = y1Bot + H1 / 2;
const yAx2 = y2Top - H2 / 2;
rect(xL - 1.15, yAx1 - 0.16, b + 2.30, 0.32, { fill: "#d6d6d6", stroke: "black", width: 0.7 });
rect(xL - 1.15, yAx2 - 0.16, b + 2.30, 0.32, { fill: "#d6d6d6", stroke: "black", width: 0.7 });

// --- Corpi ruote cilindriche (vista in pianta) ---
rect(xL, y1Bot, b, H1, ST_BODY);
rect(xL, y2Bot, b, H2, ST_GEAR2);

// --- Linee dei denti elicoidali (elica destra DX su 1: \, elica sinistra SX su 2: /) ---
const pxSpacing = 0.56;
for (let i = -3; i <= 4; i++) {
  const xMid = i * pxSpacing;
  // Ruota 1 (DX: top-left -> bottom-right, dy < 0 per dx > 0)
  const s1 = clipSeg(xMid - (H1 / 2) * tanB, y1Top, xMid + (H1 / 2) * tanB, y1Bot, xL, y1Bot, xR, y1Top);
  if (s1) line(s1[0], s1[1], ST_TOOTH);

  // Ruota 2 (SX: bottom-left -> top-right, dy > 0 per dx > 0)
  const s2 = clipSeg(xMid - (H2 / 2) * tanB, y2Bot, xMid + (H2 / 2) * tanB, y2Top, xL, y2Bot, xR, y2Top);
  if (s2) line(s2[0], s2[1], ST_TOOTH);
}

// Ricalca bordi netti delle due ruote
rect(xL, y1Bot, b, H1, { stroke: "black", width: 0.95, fill: null });
rect(xL, y2Bot, b, H2, { stroke: "black", width: 0.95, fill: null });

// Assi delle ruote
line(xL - 1.38, yAx1, xR + 1.38, yAx1, ST_AXIS);
line(xL - 1.38, yAx2, xR + 1.38, yAx2, ST_AXIS);

// Linea di ingranamento e fascia di contatto
line(xL - 0.35, 0, xR + 0.35, 0, { stroke: "#555555", width: 0.45, dash: "dotted" });

// --- Angolo d'elica beta sul pignone (in alto al centro) ---
const xBeta = 0.0;
const yBeta = y1Bot + H1 * 0.25;
line(xBeta, yBeta - 0.15, xBeta, y1Top + 0.45, ST_DASH);
const pBetaEnd = [xBeta - (y1Top + 0.45 - yBeta) * tanB, y1Top + 0.45];
line([xBeta, yBeta], pBetaEnd, ST_THIN);
arcArrow(xBeta, yBeta, 0.85, 90, 90 + betaDeg, { ...ST_DIM, head: "both", headSize: 0.10 });
label("$beta$", polar(1.06, 90 + betaDeg / 2, [xBeta, yBeta]), { anchor: "center", size: 8.5 });

// --- Angolo d'elica beta sulla ruota 2 (in basso) ---
const yBeta2 = y2Top - H2 * 0.25;
line(xBeta, yBeta2 + 0.15, xBeta, y2Bot - 0.45, ST_DASH);
const pBeta2End = [xBeta - (y2Top - y2Bot + 0.20) * tanB, y2Bot - 0.45];
line([xBeta, yBeta2], pBeta2End, ST_THIN);
arcArrow(xBeta, yBeta2, 0.95, -90 - betaDeg, -90, { ...ST_DIM, head: "both", headSize: 0.10 });
label("$beta$", polar(1.16, -90 - betaDeg / 2, [xBeta, yBeta2]), { anchor: "center", size: 8.5 });

// --- Frecce di rotazione sugli alberi ---
const xRot = xL - 0.65;
arcArrow(xRot, yAx1, 0.24, 120, 260, { stroke: "black", width: 0.6, headSize: 0.11 });
arcArrow(xRot, yAx2, 0.24, 240, 100, { stroke: "black", width: 0.6, headSize: 0.11 });

// --- Spinte assiali opposte Fa1 e Fa2 ---
arrow([xR + 0.20, yAx1], [xR + 1.18, yAx1], ST_FORCE);
arrow([xR + 1.18, yAx2], [xR + 0.20, yAx2], ST_FORCE);

// --- Quota larghezza di fascia b ---
dimension([xL, y1Top], [xR, y1Top], "$b$", {
  offset: 0.65, extension: 0.10, gap: 0.06, headSize: 0.12,
  ...ST_DIM, labelOpts: { size: 8.5, dy: 0.04 }
});

// --- Etichette ---
label("*Pignone 1* (elica destra, DX)", [xL - 0.12, y1Top + 0.22], { anchor: "left", size: 8.2 });
label("*Ruota 2* (elica sinistra, SX)", [xL - 0.12, y2Bot - 0.24], { anchor: "left", size: 8.2 });

label("$omega_1$", [xRot - 0.28, yAx1 + 0.34], { anchor: "center", size: 8.5 });
label("$omega_2$", [xRot - 0.28, yAx2 - 0.36], { anchor: "center", size: 8.5 });

label("$F_(a 1)$", [xR + 0.72, yAx1 + 0.32], { anchor: "center", size: 9.0 });
label("$F_(a 2)$", [xR + 0.72, yAx2 - 0.34], { anchor: "center", size: 9.0 });

label("Contatto graduale lungo i fianchi", [xR + 0.25, 0], { anchor: "right", dx: 0.05, size: 7.8 });
```)
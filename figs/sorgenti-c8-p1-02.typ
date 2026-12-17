// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const C_BLACK = "#000000";
const C_U = "#1f4e8c";
const C_V = "#8c3824";
const C_W = "#2e6b3e";
const C_COPPER = "#f4b183";

const W = 6.6;
const H = 4.4;
const R_BOX = 0.65;
const INSET = 0.14;

const X_COLS = [-1.95, 0, 1.95];
const ROW_DY = 0.90;
const R_TERM = 0.28;
const R_JUMP = 0.43;
const R_JUMP_CORNER = 0.24;

const TOP_SPECS = [
  { label: "$U_1$", color: C_U },
  { label: "$V_1$", color: C_V },
  { label: "$W_1$", color: C_W }
];

const BOT_SPECS = [
  { label: "$W_2$", color: C_W },
  { label: "$U_2$", color: C_U },
  { label: "$V_2$", color: C_V }
];

// --- Helper geometrici ---
function roundedRect(x, y, w, h, r, opts) {
  const p = path(opts);
  p.moveTo(x + r, y);
  p.lineTo(x + w - r, y);
  p.arc(x + w - r, y + r, r, -90, 0);
  p.lineTo(x + w, y + h - r);
  p.arc(x + w - r, y + h - r, r, 0, 90);
  p.lineTo(x + r, y + h);
  p.arc(x + r, y + h - r, r, 90, 180);
  p.lineTo(x, y + r);
  p.arc(x + r, y + r, r, 180, 270);
  p.close();
  return p;
}

function drawTerminalBox(cy, mode, title) {
  const x0 = -W / 2;
  const y0 = cy - H / 2;
  const yTop = cy + ROW_DY;
  const yBot = cy - ROW_DY;

  // Involucro morsettiera
  roundedRect(x0, y0, W, H, R_BOX, { fill: "white", stroke: C_BLACK, width: 1.0 });
  roundedRect(x0 + INSET, y0 + INSET, W - 2 * INSET, H - 2 * INSET, R_BOX - INSET, {
    fill: null,
    stroke: C_BLACK,
    width: 0.7
  });

  // Ponticelli
  if (mode === "star") {
    roundedRect(
      X_COLS[0] - R_JUMP,
      yBot - R_JUMP,
      X_COLS[2] - X_COLS[0] + 2 * R_JUMP,
      2 * R_JUMP,
      R_JUMP_CORNER,
      { fill: C_COPPER, stroke: C_BLACK, width: 0.9 }
    );
  } else {
    for (const xc of X_COLS) {
      roundedRect(
        xc - R_JUMP,
        yBot - R_JUMP,
        2 * R_JUMP,
        yTop - yBot + 2 * R_JUMP,
        R_JUMP_CORNER,
        { fill: C_COPPER, stroke: C_BLACK, width: 0.9 }
      );
    }
  }

  // Morsetti ed etichette
  for (let i = 0; i < 3; i++) {
    const xc = X_COLS[i];
    circle(xc, yTop, R_TERM, { fill: TOP_SPECS[i].color, stroke: C_BLACK, width: 0.95 });
    circle(xc, yBot, R_TERM, { fill: BOT_SPECS[i].color, stroke: C_BLACK, width: 0.95 });

    label(TOP_SPECS[i].label, [xc, yTop + 0.58], {
      anchor: "above",
      size: 9,
      color: TOP_SPECS[i].color
    });
    label(BOT_SPECS[i].label, [xc, yBot - 0.58], {
      anchor: "below",
      size: 9,
      color: BOT_SPECS[i].color
    });
  }

  label(title, [0, cy + H / 2 + 0.18], {
    anchor: "above",
    size: 9.5,
    color: C_BLACK
  });
}

// --- Disegno delle due configurazioni ---
drawTerminalBox(5.4, "star", "Stella (Y)");
drawTerminalBox(0.0, "delta", "Triangolo ($Delta$)");
```)

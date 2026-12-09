// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1.2cm, ```js
// --- Parametri e stili ---
const COL_MAIN = "#000000";

const ST_WIRE = { stroke: COL_MAIN, width: 1.0 };
const ST_COMP = { stroke: COL_MAIN, width: 1.0, fill: "white" };
const ST_NODE = { fill: COL_MAIN, stroke: COL_MAIN, width: 0.5 };

const rTerm = 0.065;
const rNode = 0.055;
const wZh = 0.86;
const hZh = 0.36;
const wZv = 0.36;
const hZv = 0.80;

const dy = 1.55;
const y1 = 2 * dy;
const y2 = dy;
const y3 = 0.0;
const ys = [y1, y2, y3];
const yTitle = y1 + 0.95;

// --- Pannello sinistro: carico a stella (Y) ---
const x1Term = 0.0;
const x1Z = 1.45;
const x1Bus = 2.85;

line(x1Bus, y3, x1Bus, y1, ST_WIRE);

for (let i = 0; i < 3; i++) {
  const y = ys[i];
  const idx = i + 1;

  line(x1Term, y, x1Bus, y, ST_WIRE);
  rect(x1Z - wZh / 2, y - hZh / 2, wZh, hZh, ST_COMP);
  label(`$overline(Z)_${idx}$`, [x1Z, y + hZh / 2], { anchor: "above", dy: 0.15, size: 9, color: COL_MAIN });

  circle(x1Term, y, rTerm, ST_COMP);
  label(`$${idx}$`, [x1Term, y + rTerm], { anchor: "above", dy: 0.15, size: 9, color: COL_MAIN });
}

circle(x1Bus, y2, rNode, ST_NODE);
label("a stella (Y)", [(x1Term + x1Bus) / 2, yTitle], { anchor: "above", size: 9.5, color: COL_MAIN });

// --- Pannello destro: carico a triangolo (Delta) ---
const x2Term = 4.70;
const x2R1 = 6.15;
const x2R2 = 7.85;

line(x2Term, y1, x2R2, y1, ST_WIRE);
line(x2Term, y2, x2R1, y2, ST_WIRE);
line(x2Term, y3, x2R2, y3, ST_WIRE);
line(x2R1, y3, x2R1, y1, ST_WIRE);
line(x2R2, y3, x2R2, y1, ST_WIRE);

for (let i = 0; i < 3; i++) {
  const y = ys[i];
  const idx = i + 1;
  circle(x2Term, y, rTerm, ST_COMP);
  label(`$${idx}$`, [x2Term, y + rTerm], { anchor: "above", dy: 0.15, size: 9, color: COL_MAIN });
}

const yZ1 = (y1 + y2) / 2;
const yZ2 = (y2 + y3) / 2;

rect(x2R1 - wZv / 2, yZ1 - hZv / 2, wZv, hZv, ST_COMP);
label("$overline(Z)_1$", [x2R1 + wZv / 2, yZ1], { anchor: "right", dx: 0.15, size: 9, color: COL_MAIN });

rect(x2R1 - wZv / 2, yZ2 - hZv / 2, wZv, hZv, ST_COMP);
label("$overline(Z)_2$", [x2R1 + wZv / 2, yZ2], { anchor: "right", dx: 0.15, size: 9, color: COL_MAIN });

rect(x2R2 - wZv / 2, y2 - hZv / 2, wZv, hZv, ST_COMP);
label("$overline(Z)_3$", [x2R2 + wZv / 2, y2], { anchor: "right", dx: 0.15, size: 9, color: COL_MAIN });

circle(x2R1, y1, rNode, ST_NODE);
circle(x2R1, y2, rNode, ST_NODE);
circle(x2R1, y3, rNode, ST_NODE);

label("a triangolo ($Delta$)", [(x2Term + x2R2) / 2, yTitle], { anchor: "above", size: 9.5, color: COL_MAIN });
```)

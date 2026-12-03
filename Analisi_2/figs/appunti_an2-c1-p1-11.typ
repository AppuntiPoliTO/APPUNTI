// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
function contourLoop(cx, cy, rx, ry, rotDeg, a2, b3, opts) {
  const th = rad(rotDeg);
  const ct = Math.cos(th), st = Math.sin(th);
  return parametric(t => {
    const rMod = 1 + a2 * Math.cos(2 * t) + b3 * Math.sin(3 * t - 0.5);
    const lx = rx * rMod * Math.cos(t);
    const ly = ry * rMod * Math.sin(t);
    return [cx + lx * ct - ly * st, cy + lx * st + ly * ct];
  }, 0, 2 * Math.PI, { samples: 100, closed: true, ...opts });
}

function contourPoint(cx, cy, rx, ry, rotDeg, a2, b3, t) {
  const th = rad(rotDeg);
  const ct = Math.cos(th), st = Math.sin(th);
  const rMod = 1 + a2 * Math.cos(2 * t) + b3 * Math.sin(3 * t - 0.5);
  const lx = rx * rMod * Math.cos(t);
  const ly = ry * rMod * Math.sin(t);
  return [cx + lx * ct - ly * st, cy + lx * st + ly * ct];
}

// --- Pannello sinistro: carta topografica (isoipse) ---
const mapRect = rect(0.15, 0.85, 3.45, 2.55, {
  fill: "#f7fafc",
  stroke: "#222",
  width: 0.85
});

// Collina in alto a sinistra
contourLoop(1.05, 2.55, 0.48, 0.36, 35, 0.08, 0.07, {
  fill: "#e3eef8",
  fillOpacity: 0.45,
  stroke: "#1b5e9e",
  width: 0.75
});
contourLoop(1.08, 2.58, 0.22, 0.16, 35, 0.06, 0.04, {
  fill: "#cfe2f3",
  fillOpacity: 0.55,
  stroke: "#1b5e9e",
  width: 0.7
});

// Rilievo principale in alto a destra (1500, 1700, cima)
contourLoop(2.55, 2.55, 0.65, 0.46, -15, 0.09, 0.06, {
  fill: "#e3eef8",
  fillOpacity: 0.45,
  stroke: "#1b5e9e",
  width: 0.75
});
contourLoop(2.57, 2.57, 0.38, 0.25, -10, 0.07, 0.05, {
  fill: "#cfe2f3",
  fillOpacity: 0.55,
  stroke: "#1b5e9e",
  width: 0.75
});
contourLoop(2.58, 2.58, 0.12, 0.09, 0, 0.04, 0.02, {
  fill: "#b4d2ec",
  fillOpacity: 0.65,
  stroke: "#1b5e9e",
  width: 0.65
});

// Richiami 1700 e 1500
const p1700 = contourPoint(2.57, 2.57, 0.38, 0.25, -10, 0.07, 0.05, 0.55);
const p1500 = contourPoint(2.55, 2.55, 0.65, 0.46, -15, 0.09, 0.06, 0.30);
const pLab1700 = [3.85, 3.35];
const pLab1500 = [3.85, 2.90];

line(p1700, pLab1700, { stroke: "#444", width: 0.55 });
line(p1500, pLab1500, { stroke: "#444", width: 0.55 });
label("$1700$", pLab1700, { anchor: "right", dx: 0.05, size: 8.5 });
label("$1500$", pLab1500, { anchor: "right", dx: 0.05, size: 8.5 });

// Collina inferiore
contourLoop(1.85, 1.48, 0.82, 0.34, 4, 0.06, 0.05, {
  fill: "#e3eef8",
  fillOpacity: 0.45,
  stroke: "#1b5e9e",
  width: 0.75
});
contourLoop(1.85, 1.49, 0.30, 0.16, 4, 0.04, 0.03, {
  fill: "#cfe2f3",
  fillOpacity: 0.55,
  stroke: "#1b5e9e",
  width: 0.7
});

// Etichette pannello sinistro
label("quota", [3.82, 2.24], { anchor: "right", dx: 0.04, size: 8.5 });
label("del", [3.82, 1.90], { anchor: "right", dx: 0.04, size: 8.5 });
label("terreno", [3.82, 1.56], { anchor: "right", dx: 0.04, size: 8.5 });
label("carta geogr.", [mapRect.center[0], 0.54], { anchor: "center", size: 9 });

// Linea separatrice verticale
line(5.08, 0.25, 5.08, 3.85, { stroke: "#555", width: 0.75 });

// --- Pannello destro: carta del tempo (isobare) ---
label("$f$ pressione", [7.15, 3.68], { anchor: "above", dy: 0.04, size: 9.5 });

// Sistema isobarico sinistro (a fagiolo)
function beanLoop(cx, cy, r0, opts) {
  const th = rad(145);
  const ct = Math.cos(th), st = Math.sin(th);
  return parametric(t => {
    const r = r0 * (1 + 0.24 * Math.cos(2 * t) - 0.16 * Math.sin(t));
    const lx = r * Math.cos(t);
    const ly = r * Math.sin(t);
    return [cx + lx * ct - ly * st, cy + lx * st + ly * ct];
  }, 0, 2 * Math.PI, { samples: 120, closed: true, ...opts });
}

beanLoop(6.42, 2.42, 0.84, {
  fill: "#eef4fa",
  fillOpacity: 0.45,
  stroke: "#1b5e9e",
  width: 0.8
});
beanLoop(6.42, 2.42, 0.46, {
  fill: "#dceaf7",
  fillOpacity: 0.5,
  stroke: "#1b5e9e",
  width: 0.75
});

// Sistema isobarico destro (bassa pressione: 1010, 1000, 950)
const cxR = 8.32, cyR = 1.72;
contourLoop(cxR, cyR, 0.90, 0.64, 18, 0.05, 0.02, {
  fill: "#eef4fa",
  fillOpacity: 0.45,
  stroke: "#1b5e9e",
  width: 0.8
});
contourLoop(cxR, cyR, 0.46, 0.28, 18, 0.04, 0.02, {
  fill: "#dceaf7",
  fillOpacity: 0.55,
  stroke: "#1b5e9e",
  width: 0.75
});
contourLoop(cxR, cyR, 0.17, 0.10, 18, 0.02, 0.01, {
  fill: "#c3ddf3",
  fillOpacity: 0.65,
  stroke: "#1b5e9e",
  width: 0.7
});
circle([cxR, cyR], 0.04, { fill: "#1b5e9e", stroke: null });

// Etichette isobare
label("$1010$", [8.76, 2.34], { anchor: "above-right", dx: 0.04, dy: 0.04, size: 8 });
label("$1000$", [cxR, cyR + 0.46], { anchor: "center", size: 7.5 });

const p950 = [8.96, 1.02];
bezier(cxR + 0.03, cyR - 0.02, 8.65, 1.52, 8.75, 1.15, p950[0], p950[1], {
  stroke: "#444",
  width: 0.55
});
label("$950$", p950, { anchor: "below-right", dx: 0.04, dy: -0.02, size: 8 });

// Etichette inferiori pannello destro
label("isobare", [6.25, 1.08], { anchor: "center", size: 9 });
label("carte del tempo", [7.15, 0.54], { anchor: "center", size: 9.5 });
```)

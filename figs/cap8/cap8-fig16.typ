// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Colori principali
const COL_LAM = "#1f4e8c";
const COL_TURB = "#8c3824";
const COL_SEP = "#2e6b3e";
const COL_CYL = "#dfe4ea";
const COL_CYL_HI = "#f2f5f9";

// Helper: punta di freccia piena
function arrowHead(x, y, angleDeg, len, color) {
  const a = rad(angleDeg);
  const w = len * 0.4;
  const bx = x - len * Math.cos(a);
  const by = y - len * Math.sin(a);
  const nx = -Math.sin(a) * w;
  const ny = Math.cos(a) * w;
  polygon(
    [
      [x, y],
      [bx + nx, by + ny],
      [bx - nx, by - ny],
    ],
    { fill: color, stroke: null }
  );
}

// Helper: segmento con freccia in punta
function arrow(x1, y1, x2, y2, opts = {}) {
  const color = opts.stroke || "black";
  const width = opts.width || 0.7;
  const headLen = opts.headLen || 0.16;
  const ang = deg(Math.atan2(y2 - y1, x2 - x1));
  const dx = x2 - x1;
  const dy = y2 - y1;
  const dist = Math.hypot(dx, dy);
  if (dist > headLen) {
    const ux = dx / dist;
    const uy = dy / dist;
    line(x1, y1, x2 - ux * headLen * 0.7, y2 - uy * headLen * 0.7, {
      stroke: color,
      width,
    });
  }
  arrowHead(x2, y2, ang, headLen, color);
}

// ============================================================
// PANNELLO SINISTRO: profili di velocità nello strato limite
// ============================================================
const ox = 0.85;
const oy = 1.15;
const Wu = 3.15;
const Hbl = 5.05;
const xUe = ox + Wu;

// Parete piana orizzontale e tratteggio inferiore
const wallX1 = 0.2;
const wallX2 = 5.05;
const hatchH = 0.34;
for (let hx = wallX1 + 0.15; hx <= wallX2; hx += 0.22) {
  line(hx, oy, hx - hatchH * 0.85, oy - hatchH, {
    stroke: "#444444",
    width: 0.45,
  });
}
line(wallX1, oy, wallX2, oy, { stroke: "black", width: 1.1 });

// Assi n e u(n)
arrow(ox, oy, ox, oy + Hbl + 0.65, { stroke: "black", width: 0.8, headLen: 0.18 });
arrow(ox, oy, wallX2 + 0.22, oy, { stroke: "black", width: 0.8, headLen: 0.18 });
label("$n$", ox - 0.16, oy + Hbl + 0.58, { anchor: "east", size: 9.5 });
label("$u(n)$", wallX2 + 0.18, oy + 0.14, { anchor: "south-east", size: 9.5 });

// Asintoto verticale U_e
line(xUe, oy, xUe, oy + Hbl + 0.32, {
  stroke: "#666666",
  width: 0.6,
  dash: "dashed",
});
label("$U_e$", xUe, oy + Hbl + 0.4, { anchor: "south", size: 9.5 });

// Funzioni dei profili (u / U_e in funzione di eta = n / delta)
function uLam(eta) {
  if (eta <= 0) return 0;
  if (eta >= 1) return 1;
  return Math.sin((Math.PI / 2) * eta);
}

function uTurb(eta) {
  if (eta <= 0) return 0;
  if (eta >= 1) return 1;
  return Math.pow(eta, 1 / 7);
}

// Frecce orizzontali di velocità (quote sfalsate per leggibilità)
const lamEtas = [0.28, 0.48, 0.68, 0.86];
for (const eta of lamEtas) {
  const y = oy + eta * Hbl;
  const x = ox + Wu * uLam(eta);
  arrow(ox, y, x - 0.02, y, { stroke: COL_LAM, width: 0.55, headLen: 0.13 });
}

const turbEtas = [0.08, 0.38, 0.58, 0.78, 0.95];
for (const eta of turbEtas) {
  const y = oy + eta * Hbl;
  const x = ox + Wu * uTurb(eta);
  arrow(ox, y, x - 0.02, y, { stroke: COL_TURB, width: 0.55, headLen: 0.13 });
}

// Curve dei profili (campionamento fitto vicino alla parete)
const lamPts = [];
const turbPts = [];
const nSamples = 80;
for (let i = 0; i <= nSamples; i++) {
  const t = i / nSamples;
  const eta = t * t * t;
  lamPts.push([ox + Wu * uLam(eta), oy + eta * Hbl]);
  turbPts.push([ox + Wu * uTurb(eta), oy + eta * Hbl]);
}
lamPts.push([xUe, oy + Hbl + 0.25]);
turbPts.push([xUe, oy + Hbl + 0.25]);

polyline(lamPts, { stroke: COL_LAM, width: 1.4, join: "round" });
polyline(turbPts, { stroke: COL_TURB, width: 1.4, join: "round" });

// Etichette dei profili
label("laminare", ox + Wu * uLam(0.18) + 0.14, oy + 0.18 * Hbl, {
  anchor: "west",
  size: 8.8,
  color: COL_LAM,
});

const yTurbLbl = oy + 0.34 * Hbl;
const xTurbCurve = ox + Wu * uTurb(0.34);
line(xTurbCurve + 0.05, yTurbLbl, xUe + 0.16, yTurbLbl, {
  stroke: COL_TURB,
  width: 0.5,
});
label("turbolento", xUe + 0.2, yTurbLbl, {
  anchor: "west",
  size: 8.8,
  color: COL_TURB,
});

// ============================================================
// PANNELLO DESTRO: simulazione flusso e scia su cilindro
// ============================================================

// Soluzione esatta flusso potenziale attorno a cilindro: y*(1 - R^2/(dx^2 + y^2)) = yInf
function potentialY(dx, yInf, R) {
  const yMin = dx * dx < R * R ? Math.sqrt(R * R - dx * dx) + 0.002 : 0.002;
  if (yInf <= 1e-6) {
    return dx * dx < R * R ? Math.sqrt(R * R - dx * dx) : 0;
  }
  let y = Math.max(yInf, yMin + 0.12);
  for (let i = 0; i < 16; i++) {
    const r2 = dx * dx + y * y;
    const f = y * (1 - (R * R) / r2) - yInf;
    const df = 1 - (R * R * (dx * dx - y * y)) / (r2 * r2);
    y = Math.max(yMin, y - f / df);
  }
  return y;
}

function potentialSlope(dx, y, R) {
  const r2 = dx * dx + y * y;
  const dpdx = (2 * R * R * y * dx) / (r2 * r2);
  const dpdy = 1 - (R * R * (dx * dx - y * y)) / (r2 * r2);
  return -dpdx / dpdy;
}

// Ellisse ruotata campionata (per nuclei di vorticità e anelli di ricircolazione)
function sampleEllipse(vx, vy, rx, ry, tiltDeg, steps) {
  const pts = [];
  const ct = Math.cos(rad(tiltDeg));
  const st = Math.sin(rad(tiltDeg));
  for (let i = 0; i <= steps; i++) {
    const a = (2 * Math.PI * i) / steps;
    const lx = rx * Math.cos(a);
    const ly = ry * Math.sin(a);
    pts.push([vx + lx * ct - ly * st, vy + lx * st + ly * ct]);
  }
  return pts;
}

// Nucleo vorticoso stile CFD (isocontorni di vorticità + linee di corrente chiuse/spirali)
function drawCfdEddy(v, palette) {
  const { x, y, rx, ry, dir, tilt, turns, isRecirc } = v;
  const ct = Math.cos(rad(tilt));
  const st = Math.sin(rad(tilt));

  // Isocontorni morbidi di vorticità (2 livelli concentrici)
  const coreOuter = sampleEllipse(x, y, rx * 1.06, ry * 1.06, tilt, 28);
  const coreInner = sampleEllipse(x, y, rx * 0.62, ry * 0.62, tilt, 24);
  polygon(coreOuter, {
    fill: dir < 0 ? palette.vortPosOuter : palette.vortNegOuter,
    stroke: null,
  });
  polygon(coreInner, {
    fill: dir < 0 ? palette.vortPosInner : palette.vortNegInner,
    stroke: null,
  });

  if (isRecirc) {
    // Bolla di ricircolazione subito dietro il cilindro: 2 anelli chiusi concentrici
    const scales = [0.95, 0.56];
    for (let k = 0; k < scales.length; k++) {
      const sc = scales[k];
      const pts = [];
      const steps = 32;
      for (let i = 0; i <= steps; i++) {
        const a = (2 * Math.PI * i) / steps;
        // Leggera deformazione a goccia che si adatta al dorso del cilindro
        const lx = rx * sc * Math.cos(a);
        const ly = ry * sc * Math.sin(a) * (1 - 0.14 * Math.cos(a));
        pts.push([x + lx * ct - ly * st, y + lx * st + ly * ct]);
      }
      polyline(pts, {
        stroke: k === 0 ? palette.eddyMain : palette.eddySoft,
        width: k === 0 ? 0.58 : 0.46,
        join: "round",
      });
      if (k === 0) {
        // Freccia sul lato verso l'asse (riflusso verso il cilindro)
        const idx = dir < 0 ? Math.floor(steps * 0.75) : Math.floor(steps * 0.25);
        const p1 = pts[idx];
        const p2 = pts[(idx + (dir > 0 ? 1 : steps - 1)) % steps];
        const ang = deg(Math.atan2(p2[1] - p1[1], p2[0] - p1[0]));
        arrowHead(p1[0], p1[1], ang, 0.085, palette.eddyMain);
      }
    }
  } else {
    // Vortice della scia di von Kármán: spirale organica ellittica multi-giro
    const pts = [];
    const steps = 54;
    const nTurns = turns || 1.85;
    const startAng = dir < 0 ? rad(35) : rad(-145);
    for (let i = 0; i <= steps; i++) {
      const t = i / steps;
      const rFrac = 0.16 + 0.84 * Math.pow(t, 0.88);
      const a = startAng + dir * 2 * Math.PI * nTurns * t;
      const lx = rx * rFrac * Math.cos(a);
      const ly = ry * rFrac * Math.sin(a);
      pts.push([x + lx * ct - ly * st, y + lx * st + ly * ct]);
    }
    polyline(pts, {
      stroke: palette.eddyMain,
      width: 0.58,
      cap: "round",
      join: "round",
    });

    // Freccia lungo il giro esterno
    const iArrow = steps - 5;
    const pa = pts[iArrow];
    const pb = pts[iArrow - 1];
    arrowHead(
      pa[0],
      pa[1],
      deg(Math.atan2(pa[1] - pb[1], pa[0] - pb[0])),
      0.09,
      palette.eddyMain
    );

    // Secondo filamento esterno di avvolgimento dello strato di taglio
    const outerArc = [];
    const arcSteps = 22;
    for (let i = 0; i <= arcSteps; i++) {
      const t = i / arcSteps;
      const a = startAng + dir * Math.PI * (0.25 + 1.05 * t);
      const rFrac = 1.04 + 0.14 * t;
      const lx = rx * rFrac * Math.cos(a);
      const ly = ry * rFrac * Math.sin(a);
      outerArc.push([x + lx * ct - ly * st, y + lx * st + ly * ct]);
    }
    polyline(outerArc, {
      stroke: palette.eddySoft,
      width: 0.45,
      cap: "round",
      join: "round",
    });
  }
}

// Disegno completo di una simulazione di flusso attorno a cilindro
function drawCylinderCase(cfg) {
  const {
    cx,
    cy,
    R,
    xStart,
    xEnd,
    thetaSep,
    h0,
    spread,
    Lh,
    Lw,
    waveAmp,
    waveK,
    wavePhi,
    varAmp,
    gapScale,
    Lg,
    kDecay,
    yInfs,
    color,
    palette,
    title,
    titleY,
    angleLabel,
    angleLabelPos,
    recirc,
    vortices,
  } = cfg;

  const th = rad(thetaSep);
  const xSep = cx - R * Math.cos(th);
  const ySep = R * Math.sin(th);
  const mSep = Math.cos(th) / Math.sin(th); // cot(thetaSep): tangente esatta al cilindro

  // Semi-larghezza media della scia h(u) con raccordo C1 esatto in u = 0
  const dh = h0 - ySep;
  function wakeHalfWidth(u) {
    if (u <= 0) return ySep;
    const expH = Math.exp(-u / Lh);
    return h0 + spread * u + (-dh + (mSep - spread - dh / Lh) * u) * expH;
  }

  // Inviluppo oscillazione di Kármán (E(0) = 0, E'(0) = 0)
  function waveEnv(u) {
    if (u <= 0) return 0;
    const z = u / Lw;
    return 1 - (1 + z) * Math.exp(-z);
  }

  function wakeCenterY(u) {
    return waveAmp * waveEnv(u) * Math.sin(waveK * u + wavePhi);
  }

  function wakeVar(u) {
    return varAmp * waveEnv(u) * Math.cos(2 * waveK * u + 2 * wavePhi);
  }

  function wakeTopY(u) {
    return cy + wakeHalfWidth(u) + wakeCenterY(u) + wakeVar(u);
  }

  function wakeBotY(u) {
    return cy - wakeHalfWidth(u) + wakeCenterY(u) - wakeVar(u);
  }

  // Campionamento curve di separazione (strati di taglio superiore e inferiore)
  const nWake = 72;
  const sepTop = [];
  const sepBot = [];
  const coreTop = [];
  const coreBot = [];
  for (let i = 0; i <= nWake; i++) {
    const x = lerp(xSep, xEnd, i / nWake);
    const u = x - xSep;
    const h = wakeHalfWidth(u);
    const yc = wakeCenterY(u);
    const dv = wakeVar(u);
    sepTop.push([x, cy + h + yc + dv]);
    sepBot.push([x, cy - h + yc - dv]);
    coreTop.push([x, cy + h * 0.68 + yc]);
    coreBot.push([x, cy - h * 0.68 + yc]);
  }

  // 1) Campo di scia a livelli (effetto isocontorni CFD di pressione/velocità)
  const wakePoly = [];
  for (const pt of sepTop) wakePoly.push(pt);
  for (let i = sepBot.length - 1; i >= 0; i--) wakePoly.push(sepBot[i]);
  const arcSteps = 28;
  for (let i = 1; i < arcSteps; i++) {
    const phi = lerp(-(180 - thetaSep), 180 - thetaSep, i / arcSteps);
    wakePoly.push([cx + R * Math.cos(rad(phi)), cy + R * Math.sin(rad(phi))]);
  }
  polygon(wakePoly, { fill: palette.wakeOuter, stroke: null });

  // Nucleo interno della scia (zona a velocità media più bassa)
  const corePoly = [];
  for (const pt of coreTop) corePoly.push(pt);
  for (let i = coreBot.length - 1; i >= 0; i--) corePoly.push(coreBot[i]);
  for (let i = 1; i < 16; i++) {
    const phi = lerp(-(180 - thetaSep) * 0.72, (180 - thetaSep) * 0.72, i / 16);
    corePoly.push([cx + R * Math.cos(rad(phi)), cy + R * Math.sin(rad(phi))]);
  }
  polygon(corePoly, { fill: palette.wakeInner, stroke: null });

  // 2) Filamenti interni serpeggianti (braid streamlines) tra i vortici della scia
  const xBraidStart = cx + R + 0.55;
  const nBraid = 68;
  for (const ampFactor of [-0.52, 0.0, 0.52]) {
    const bPts = [];
    for (let i = 0; i <= nBraid; i++) {
      const x = lerp(xBraidStart, xEnd, i / nBraid);
      const u = x - xSep;
      const h = wakeHalfWidth(u);
      const yc = wakeCenterY(u);
      const env = clamp((x - xBraidStart) / 0.8, 0, 1);
      // L'onda interna serpeggia in opposizione di fase attorno ai nuclei vorticosi
      const braidWave = -0.34 * h * env * Math.sin(waveK * u + wavePhi);
      const offset = ampFactor * h * 0.45;
      bPts.push([x, cy + yc + braidWave + offset]);
    }
    polyline(bPts, {
      stroke: palette.braid,
      width: ampFactor === 0 ? 0.5 : 0.4,
      dash: ampFactor === 0 ? null : "densely-dashed",
      join: "round",
    });
    if (ampFactor === 0) {
      const iMid = Math.floor(nBraid * 0.58);
      const pm = bPts[iMid];
      const pp = bPts[iMid - 1];
      arrowHead(
        pm[0],
        pm[1],
        deg(Math.atan2(pm[1] - pp[1], pm[0] - pp[0])),
        0.095,
        palette.braid
      );
    }
  }

  // 3) Bolle di ricircolazione dietro il cilindro e scia di vortici di von Kármán
  for (const rEddy of recirc) {
    drawCfdEddy(
      {
        x: cx + rEddy.dx,
        y: cy + rEddy.dy,
        rx: rEddy.rx,
        ry: rEddy.ry,
        dir: rEddy.dir,
        tilt: rEddy.tilt,
        isRecirc: true,
      },
      palette
    );
  }
  for (const v of vortices) {
    drawCfdEddy(
      {
        x: v.x,
        y: cy + v.dy,
        rx: v.rx,
        ry: v.ry,
        dir: v.dir,
        tilt: v.tilt,
        turns: v.turns,
        isRecirc: false,
      },
      palette
    );
  }

  // 4) Linea di ristagno anteriore (y = cy fino al naso del cilindro)
  line(xStart, cy, cx - R, cy, { stroke: color, width: 0.82 });
  arrowHead(xStart + 0.65, cy, 0, 0.125, color);

  // 5) Linee di separazione (aderenti al cilindro fino a thetaSep, poi strato di taglio)
  for (const s of [1, -1]) {
    const attached = [];
    const rAttach = R + 0.015;
    for (let i = 0; i <= 26; i++) {
      const a = rad(lerp(0, thetaSep, i / 26));
      attached.push([cx - rAttach * Math.cos(a), cy + s * rAttach * Math.sin(a)]);
    }
    const shear = s === 1 ? sepTop : sepBot;
    const fullSep = attached.concat(shear.slice(1));
    polyline(fullSep, { stroke: color, width: 1.0, join: "round" });

    // Frecce sullo strato di taglio separato
    for (const frac of [0.36, 0.78]) {
      const idx = Math.floor(shear.length * frac);
      const pm = shear[idx];
      const pp = shear[idx - 1];
      arrowHead(
        pm[0],
        pm[1],
        deg(Math.atan2(pm[1] - pp[1], pm[0] - pp[0])),
        0.12,
        color
      );
    }
  }

  // 6) Fascio fitto di linee di corrente esterne (raccordo C1 esatto, zero spigoli)
  for (let k = 0; k < yInfs.length; k++) {
    const yInf = yInfs[k];
    const dxSep = xSep - cx;
    const yAtSep = potentialY(dxSep, yInf, R);
    const mAtSep = potentialSlope(dxSep, yAtSep, R);
    const g0 = yAtSep - ySep;
    const mg0 = mAtSep - mSep;
    const gInf = yInf * gapScale;
    const dg = gInf - g0;
    const oscDecay = Math.exp(-kDecay * yInf);

    // Peso leggermente più fine per le linee più esterne
    const sw = k <= 1 ? 0.78 : k <= 3 ? 0.7 : 0.62;

    for (const s of [1, -1]) {
      const pts = [];
      const nPre = 44;
      for (let i = 0; i <= nPre; i++) {
        // Campionamento più fitto vicino al naso del cilindro per curvatura perfetta
        const t = i / nPre;
        const x = lerp(xStart, xSep, t);
        const y = potentialY(x - cx, yInf, R);
        pts.push([x, cy + s * y]);
      }
      const nPost = 56;
      for (let i = 1; i <= nPost; i++) {
        const x = lerp(xSep, xEnd, i / nPost);
        const u = x - xSep;
        const h = wakeHalfWidth(u);
        const g = gInf + (-dg + (mg0 - dg / Lg) * u) * Math.exp(-u / Lg);
        const osc = wakeCenterY(u) * oscDecay;
        const dv = wakeVar(u) * oscDecay * 0.7;
        pts.push([x, cy + s * (h + g + dv) + osc]);
      }

      polyline(pts, { stroke: color, width: sw, join: "round" });

      // Frecce in ingresso e a valle (su linee selezionate per pulizia visiva)
      if (k === 1 || k === 3 || k === 4) {
        const iIn = 7;
        arrowHead(
          pts[iIn][0],
          pts[iIn][1],
          deg(
            Math.atan2(
              pts[iIn][1] - pts[iIn - 1][1],
              pts[iIn][0] - pts[iIn - 1][0]
            )
          ),
          0.115,
          color
        );
        const iOut = pts.length - 10;
        arrowHead(
          pts[iOut][0],
          pts[iOut][1],
          deg(
            Math.atan2(
              pts[iOut][1] - pts[iOut - 1][1],
              pts[iOut][0] - pts[iOut - 1][0]
            )
          ),
          0.115,
          color
        );
      }
    }
  }

  // 7) Cilindro con leggero effetto tridimensionale e bordo nitido
  circle(cx, cy, R, { fill: COL_CYL, stroke: null });
  circle(cx - R * 0.14, cy + R * 0.14, R * 0.72, {
    fill: COL_CYL_HI,
    stroke: null,
  });
  circle(cx, cy, R, { fill: null, stroke: "#1a1a1a", width: 0.95 });

  // Sottile evidenziazione dello strato limite attaccato sulla superficie frontale
  for (const s of [1, -1]) {
    const blPts = [];
    const rBl = R + 0.025;
    for (let i = 0; i <= 24; i++) {
      const a = rad(lerp(0, thetaSep, i / 24));
      blPts.push([cx - rBl * Math.cos(a), cy + s * rBl * Math.sin(a)]);
    }
    polyline(blPts, { stroke: color, width: 1.35, cap: "round", join: "round" });
  }

  // 8) Punti di distacco (pallini verdi con bordo bianco)
  for (const s of [1, -1]) {
    circle(xSep, cy + s * ySep, 0.082, {
      fill: COL_SEP,
      stroke: "white",
      width: 0.55,
    });
  }

  // Richiamo angolo di distacco sul punto superiore (in area libera)
  line(xSep, cy + ySep + 0.09, angleLabelPos[0], angleLabelPos[1] - 0.05, {
    stroke: COL_SEP,
    width: 0.55,
    dash: "densely-dashed",
  });
  label(angleLabel, angleLabelPos[0], angleLabelPos[1], {
    anchor: "south",
    size: 8.2,
    color: COL_SEP,
  });

  // Flusso indisturbato U_infinity e titolo
  label("$U_infinity$", xStart - 0.14, cy, { anchor: "east", size: 9.2 });
  label(title, (xStart + xEnd) / 2, titleY, { anchor: "south", size: 9 });
}

// Palette CFD per i due regimi
const PALETTE_LAM = {
  wakeOuter: "#e4eef9",
  wakeInner: "#d0e1f5",
  vortPosOuter: "#bdd5f0",
  vortPosInner: "#a5c4e8",
  vortNegOuter: "#c4d8ef",
  vortNegInner: "#afc9e6",
  eddyMain: "#3a669c",
  eddySoft: "#6a8fbb",
  braid: "#5880b0",
};

const PALETTE_TURB = {
  wakeOuter: "#f4e6e2",
  wakeInner: "#ead3cc",
  vortPosOuter: "#dfbeb5",
  vortPosInner: "#d1a69a",
  vortNegOuter: "#e4c6bd",
  vortNegInner: "#d6afa3",
  eddyMain: "#9b4c39",
  eddySoft: "#ba7462",
  braid: "#ad6451",
};

// Schema superiore: Subcritico (strato limite laminare, scia ampia, vortici coerenti)
drawCylinderCase({
  cx: 9.05,
  cy: 5.75,
  R: 0.78,
  xStart: 6.55,
  xEnd: 14.8,
  thetaSep: 83,
  h0: 0.94,
  spread: 0.024,
  Lh: 1.15,
  Lw: 1.45,
  waveAmp: 0.11,
  waveK: 2.9,
  wavePhi: -0.35,
  varAmp: 0.032,
  gapScale: 0.88,
  Lg: 1.5,
  kDecay: 1.35,
  yInfs: [0.09, 0.24, 0.43, 0.65, 0.9],
  color: COL_LAM,
  palette: PALETTE_LAM,
  title: 'Subcritico, $"Re" < "Re"_c$, strato limite laminare',
  titleY: 7.72,
  angleLabel: "$theta approx 80degree$–$90degree$",
  angleLabelPos: [8.95, 7.26],
  recirc: [
    { dx: 1.14, dy: 0.39, rx: 0.34, ry: 0.23, dir: -1, tilt: -10 },
    { dx: 1.14, dy: -0.39, rx: 0.34, ry: 0.23, dir: 1, tilt: 10 },
  ],
  vortices: [
    { x: 11.15, dy: 0.35, rx: 0.36, ry: 0.27, dir: -1, tilt: -14, turns: 1.85 },
    { x: 12.18, dy: -0.38, rx: 0.4, ry: 0.3, dir: 1, tilt: 12, turns: 1.9 },
    { x: 13.22, dy: 0.39, rx: 0.43, ry: 0.32, dir: -1, tilt: -12, turns: 1.9 },
    { x: 14.22, dy: -0.38, rx: 0.44, ry: 0.33, dir: 1, tilt: 10, turns: 1.85 },
  ],
});

// Schema inferiore: Supercritico (strato limite turbolento, distacco ritardato, scia stretta)
drawCylinderCase({
  cx: 9.05,
  cy: 1.92,
  R: 0.78,
  xStart: 6.55,
  xEnd: 14.8,
  thetaSep: 125,
  h0: 0.42,
  spread: 0.018,
  Lh: 0.72,
  Lw: 1.2,
  waveAmp: 0.055,
  waveK: 3.7,
  wavePhi: 0.25,
  varAmp: 0.018,
  gapScale: 0.94,
  Lg: 1.25,
  kDecay: 1.7,
  yInfs: [0.09, 0.24, 0.43, 0.65, 0.9],
  color: COL_TURB,
  palette: PALETTE_TURB,
  title: 'Supercritico, $"Re" > "Re"_c$, strato limite turbolento',
  titleY: 3.54,
  angleLabel: "$theta approx 120degree$–$130degree$",
  angleLabelPos: [10.35, 3.3],
  recirc: [
    { dx: 1.04, dy: 0.17, rx: 0.23, ry: 0.125, dir: -1, tilt: -14 },
    { dx: 1.04, dy: -0.17, rx: 0.23, ry: 0.125, dir: 1, tilt: 14 },
  ],
  vortices: [
    { x: 10.85, dy: 0.15, rx: 0.23, ry: 0.145, dir: -1, tilt: -10, turns: 1.75 },
    { x: 11.68, dy: -0.16, rx: 0.25, ry: 0.155, dir: 1, tilt: 10, turns: 1.8 },
    { x: 12.52, dy: 0.17, rx: 0.27, ry: 0.165, dir: -1, tilt: -8, turns: 1.8 },
    { x: 13.38, dy: -0.17, rx: 0.28, ry: 0.17, dir: 1, tilt: 8, turns: 1.8 },
    { x: 14.22, dy: 0.18, rx: 0.29, ry: 0.175, dir: -1, tilt: -8, turns: 1.75 },
  ],
});
```)

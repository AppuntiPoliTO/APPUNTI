// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Tre pannelli affiancati: profili P(t) e theta(t) per i servizi S1, S2, S3
const C_AXIS = "#000000";
const C_POW = "#1f4e8c";
const C_TEMP = "#8c3824";
const C_DASH = "#666666";
const C_FILL = "#d0e1f9";

const W = 3.85;
const gap = 0.95;
const xOrigins = [0, W + gap, 2 * (W + gap)];

const yP0 = 2.45, hP = 1.25;
const yT0 = 0.00, hT = 1.65;
const yMaxT = yT0 + 1.28; // livello theta_max
const yAmbT = yT0 + 0.22; // livello theta_a

function drawPanelFrame(x0, title) {
  label(title, [x0 + W / 2, yP0 + hP + 0.46], { anchor: "center", size: 9, color: C_AXIS });
  // Assi P(t)
  arrow([x0 - 0.12, yP0], [x0 + W + 0.18, yP0], { stroke: C_AXIS, width: 0.55, headSize: 0.11 });
  arrow([x0, yP0 - 0.12], [x0, yP0 + hP + 0.16], { stroke: C_AXIS, width: 0.55, headSize: 0.11 });
  label("$P$", [x0 - 0.14, yP0 + hP + 0.08], { anchor: "left", size: 8, color: C_POW });
  label("$t$", [x0 + W + 0.15, yP0 - 0.16], { anchor: "center", size: 7.5, color: C_AXIS });

  // Assi theta(t)
  arrow([x0 - 0.12, yT0], [x0 + W + 0.18, yT0], { stroke: C_AXIS, width: 0.55, headSize: 0.11 });
  arrow([x0, yT0 - 0.12], [x0, yT0 + hT + 0.16], { stroke: C_AXIS, width: 0.55, headSize: 0.11 });
  label("$theta$", [x0 - 0.14, yT0 + hT + 0.08], { anchor: "left", size: 8, color: C_TEMP });
  label("$t$", [x0 + W + 0.15, yT0 - 0.16], { anchor: "center", size: 7.5, color: C_AXIS });

  // Linee di riferimento theta_a e theta_max
  line([x0, yAmbT], [x0 + W, yAmbT], { stroke: C_DASH, width: 0.45, dash: "dotted" });
  line([x0, yMaxT], [x0 + W, yMaxT], { stroke: C_TEMP, width: 0.5, dash: "dashed" });
  label("$theta_a$", [x0 - 0.08, yAmbT], { anchor: "left", size: 7.5, color: C_DASH });
  label('$theta_"max"$', [x0 - 0.08, yMaxT], { anchor: "left", size: 7.5, color: C_TEMP });
}

// --- Pannello 1: S1 (continuo) ---
{
  const x0 = xOrigins[0];
  drawPanelFrame(x0, "S1 — Continuo");
  const pH = 0.62;
  rect(x0, yP0, W - 0.20, pH, { fill: C_FILL, stroke: C_POW, width: 0.9 });
  label('$P_("S1")$', [x0 + (W - 0.20) / 2, yP0 + pH + 0.18], { anchor: "center", size: 8, color: C_POW });

  const tau = 0.72;
  const dT = yMaxT - yAmbT;
  plot(t => yAmbT + dT * (1 - Math.exp(-(t - x0) / tau)), x0, x0 + W - 0.18, {
    samples: 120, stroke: C_TEMP, width: 1.0
  });
  label('$t > 5 tau_"th"$', [x0 + 2.55, yAmbT + 0.34], { anchor: "center", size: 7.5, color: C_DASH });
}

// --- Pannello 2: S2 (durata limitata) ---
{
  const x0 = xOrigins[1];
  drawPanelFrame(x0, "S2 — Durata limitata");
  const tOn = 1.15;
  const pH = 1.02; // P_S2 > P_S1
  rect(x0, yP0, tOn, pH, { fill: C_FILL, stroke: C_POW, width: 0.9 });
  line([x0, yP0 + 0.62], [x0 + W - 0.20, yP0 + 0.62], { stroke: C_DASH, width: 0.45, dash: "dashed" });
  label('$P_("S2") > P_("S1")$', [x0 + tOn + 0.12, yP0 + pH - 0.04], { anchor: "right", size: 7.5, color: C_POW });

  line([x0 + tOn, yT0], [x0 + tOn, yP0], { stroke: C_DASH, width: 0.45, dash: "dashed" });

  const tau = 0.65;
  const dT = (yMaxT - yAmbT) / (1 - Math.exp(-tOn / tau));
  plot(t => yAmbT + dT * (1 - Math.exp(-(t - x0) / tau)), x0, x0 + tOn, {
    samples: 80, stroke: C_TEMP, width: 1.0
  });
  plot(t => yAmbT + (yMaxT - yAmbT) * Math.exp(-(t - x0 - tOn) / tau), x0 + tOn, x0 + W - 0.15, {
    samples: 100, stroke: C_TEMP, width: 1.0
  });
  label('$Delta t_"ON"$', [x0 + tOn / 2, yT0 - 0.22], { anchor: "center", size: 7.5, color: C_AXIS });
  label('$Delta t_"OFF" > 5 tau_"th"$', [x0 + tOn + (W - tOn) / 2, yT0 - 0.22], { anchor: "center", size: 7.5, color: C_AXIS });
  label("torna a $theta_a$", [x0 + 2.85, yAmbT + 0.34], { anchor: "center", size: 7.5, color: C_TEMP });
}

// --- Pannello 3: S3 (intermittente periodico) ---
{
  const x0 = xOrigins[2];
  drawPanelFrame(x0, "S3 — Intermittente periodico");
  const tP = 0.55, tR = 0.65, Tc = tP + tR;
  const pH = 0.92;
  for (let k = 0; k < 3; k++) {
    const xs = x0 + k * Tc;
    rect(xs, yP0, tP, pH, { fill: C_FILL, stroke: C_POW, width: 0.9 });
  }
  label('$P_("S3") > P_("S1")$', [x0 + 1.85, yP0 + pH + 0.18], { anchor: "center", size: 7.5, color: C_POW });

  // Simulazione termica a tratti: sale durante tP e scende durante tR senza mai tornare a theta_a
  const tau = 0.85;
  const dTinf = 1.65; // asintoto di riscaldamento > (yMaxT - yAmbT)
  let theta = 0; // sovratemperatura relativa a yAmbT
  const pts = [];
  for (let k = 0; k < 3; k++) {
    const xs = x0 + k * Tc;
    const n1 = 30;
    for (let i = 0; i <= n1; i++) {
      const dt = (i / n1) * tP;
      const val = theta * Math.exp(-dt / tau) + dTinf * (1 - Math.exp(-dt / tau));
      pts.push([xs + dt, yAmbT + Math.min(val, yMaxT - yAmbT)]);
    }
    theta = theta * Math.exp(-tP / tau) + dTinf * (1 - Math.exp(-tP / tau));
    theta = Math.min(theta, yMaxT - yAmbT);
    const n2 = 30;
    for (let i = 1; i <= n2; i++) {
      const dt = (i / n2) * tR;
      const val = theta * Math.exp(-dt / tau);
      pts.push([xs + tP + dt, yAmbT + val]);
    }
    theta = theta * Math.exp(-tR / tau);
  }
  polyline(pts, { stroke: C_TEMP, width: 1.0 });

  // Quote periodo T_C
  arrow([x0 + Tc, yT0 - 0.22], [x0 + 2 * Tc, yT0 - 0.22], { head: "both", stroke: C_AXIS, width: 0.55, headSize: 0.09 });
  label("$T_C$", [x0 + 1.5 * Tc, yT0 - 0.42], { anchor: "center", size: 7.5, color: C_AXIS });
  label("non torna a $theta_a$", [x0 + 2.45, yAmbT + 0.18], { anchor: "center", size: 7.2, color: C_TEMP });
}
```)

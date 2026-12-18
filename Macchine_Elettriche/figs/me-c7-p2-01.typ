// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
// figura jsdraw (niente @preview/cetz: qui)
#jsdraw(unit: 1cm, ```js
// parametri geometrici
const cx = 1.90, cy = 2.20;
const R_out = 1.40, R_s = 0.94, R_r = 0.76;
const R_c = 0.98, r_c = 0.11;

// statore, traferro e rotore
circle(cx, cy, R_out, { fill: "#ebebeb", stroke: "#000000", width: 1.0 });
circle(cx, cy, R_s, { fill: "#ffffff", stroke: "#000000", width: 1.0 });
circle(cx, cy, R_r, { fill: "#ebebeb", stroke: "#000000", width: 1.0 });

// assi di simmetria della macchina
const ax_ext = 0.14;
line([cx - R_out - ax_ext, cy], [cx + R_out + ax_ext, cy], { stroke: "#777777", width: 0.45, dash: "dash-dotted" });
line([cx, cy - R_out - ax_ext], [cx, cy + R_out + ax_ext], { stroke: "#777777", width: 0.45, dash: "dash-dotted" });

// linee di campo magnetiche tratteggiate (percorsi chiusi statore-traferro-rotore)
const R_f_out = 1.24, R_f_in = 0.56;
const r_m = (R_f_out + R_f_in) / 2;
const dr = (R_f_out - R_f_in) / 2;
const theta_span = 33;
const loopPts = [];
const n_pts = 80;
for (let i = 0; i <= n_pts; i++) {
  const t = (2 * Math.PI * i) / n_pts;
  const u = Math.cos(t), v = Math.sin(t);
  const su = (u >= 0 ? 1 : -1) * Math.pow(Math.abs(u), 0.45);
  const sv = (v >= 0 ? 1 : -1) * Math.pow(Math.abs(v), 0.45);
  loopPts.push(polar(r_m + dr * su, theta_span * sv));
}

for (const ang of [0, 90, 180, 270]) {
  const is_out = (ang === 0 || ang === 180);
  const s = is_out ? 1 : -1;
  group(() => {
    translate(cx, cy);
    rotate(ang);
    polyline(loopPts, { stroke: "#5b3a8c", width: 0.9, dash: "dashed" });
    arrow([R_f_out, -0.05 * s], [R_f_out, 0.06 * s], { stroke: "#5b3a8c", width: 0.9, headSize: 0.10 });
    arrow([R_f_in, 0.05 * s], [R_f_in, -0.06 * s], { stroke: "#5b3a8c", width: 0.9, headSize: 0.10 });
  });
}

// conduttori di avvolgimento
for (const ang of [0, 90, 180, 270]) {
  const pos = polar(R_c, ang, [cx, cy]);
  circle(pos, r_c, { fill: "#ffffff", stroke: "#1f4e8c", width: 0.95 });
  if (ang === 0 || ang === 180) {
    circle(pos, 0.045, { fill: "#1f4e8c", stroke: null });
  } else {
    const d = r_c * 0.66;
    line(polar(d, 45, pos), polar(d, 225, pos), { stroke: "#1f4e8c", width: 0.95 });
    line(polar(d, 135, pos), polar(d, 315, pos), { stroke: "#1f4e8c", width: 0.95 });
  }
}

// poli magnetici
const r_pole = 0.34;
label("$bold(N)$", polar(r_pole, 45, [cx, cy]), { size: 9.5 });
label("$bold(S)$", polar(r_pole, 135, [cx, cy]), { size: 9.5 });
label("$bold(N)$", polar(r_pole, 225, [cx, cy]), { size: 9.5 });
label("$bold(S)$", polar(r_pole, 315, [cx, cy]), { size: 9.5 });

// coordinata angolare alpha e didascalie macchina
arcArrow(cx, cy, 1.60, 184, 232, { stroke: "#000000", width: 0.65, headSize: 0.11 });
label("$alpha$", polar(1.74, 208, [cx, cy]), { anchor: "left", size: 9.5 });

label("Avvolgimento $p = 2$", [cx, cy + R_out + 0.26], { anchor: "above", size: 9.5 });

const lbl_campo = [3.05, 0.36];
label("Linee di campo", lbl_campo, { size: 9, color: "#5b3a8c" });
arrow([2.38, 0.48], polar(1.26, 282, [cx, cy]), { stroke: "#5b3a8c", width: 0.6, headSize: 0.10 });
arrow([3.32, 0.50], polar(1.26, 336, [cx, cy]), { stroke: "#5b3a8c", width: 0.6, headSize: 0.10 });

// grafico f.m.m. e fondamentale
const x0 = 4.90, y0 = cy;
const W = 4.80;
const A_sq = 0.90;
const A_1 = (4 / Math.PI) * A_sq;
const y_dim1 = y0 - 1.52;
const y_dim2 = y0 - 1.92;

// assi del grafico
arrow([x0, y_dim2 - 0.16], [x0, y0 + A_1 + 0.46], { stroke: "#000000", width: 0.75, headSize: 0.12 });
label("f.m.m.", [x0, y0 + A_1 + 0.42], { anchor: "right", dx: 0.10, size: 9.5 });
arrow([x0 - 0.28, y0], [x0 + W + 0.50, y0], { stroke: "#000000", width: 0.75, headSize: 0.12 });
label("$alpha$", [x0 + W + 0.44, y0], { anchor: "above-left", dy: 0.08, size: 9.5 });

// onda quadra (rossa) e fondamentale (verde tratteggiata)
polyline([
  [x0, y0],
  [x0, y0 + A_sq],
  [x0 + W / 4, y0 + A_sq],
  [x0 + W / 4, y0 - A_sq],
  [x0 + W / 2, y0 - A_sq],
  [x0 + W / 2, y0 + A_sq],
  [x0 + 3 * W / 4, y0 + A_sq],
  [x0 + 3 * W / 4, y0 - A_sq],
  [x0 + W, y0 - A_sq],
  [x0 + W, y0]
], { stroke: "#c0392b", width: 1.3, join: "miter" });

plot(x => y0 + A_1 * Math.sin(4 * Math.PI * (x - x0) / W), x0, x0 + W, {
  stroke: "#1e7145",
  width: 1.0,
  dash: "dashed",
  samples: 240
});

// etichette sugli assi
const x_pi = x0 + W / 2;
const x_2pi = x0 + W;
label("$0$", [x0 + 0.06, y0], { anchor: "below-right", dy: -0.08, size: 9 });
label("$pi$", [x_pi + 0.06, y0], { anchor: "below-right", dy: -0.08, size: 9 });
label("$2pi$", [x_2pi + 0.08, y0], { anchor: "below-right", dy: -0.08, size: 9 });

// etichetta fondamentale
const x_peak2 = x0 + 5 * W / 8;
label("Fondamentale", [x_peak2, y0 + A_1], { anchor: "above", dy: 0.12, color: "#1e7145", size: 9 });

// quote di ampiezza
const x_amp1 = x0 + 0.30 * W;
line([x0 + W / 4, y0 + A_sq], [x_amp1 + 0.08, y0 + A_sq], { stroke: "#666666", width: 0.5, dash: "dashed" });
arrow([x_amp1, y0], [x_amp1, y0 + A_sq], { head: "both", headSize: 0.10, stroke: "#000000", width: 0.55 });
label("$(N_1 I)/(2p)$", [x_amp1, y0 + A_sq / 2], { anchor: "right", dx: 0.08, size: 9 });

const x_amp2 = x0 + 0.78 * W;
line([x_peak2, y0 + A_1], [x_amp2 + 0.08, y0 + A_1], { stroke: "#666666", width: 0.5, dash: "dashed" });
arrow([x_amp2, y0], [x_amp2, y0 + A_1], { head: "both", headSize: 0.10, stroke: "#000000", width: 0.55 });
label("$2/pi dot (N_1 I)/p$", [x_amp2, y0 + A_1 / 2], { anchor: "right", dx: 0.08, size: 9 });

// quote del periodo
line([x_pi, y0 - A_sq], [x_pi, y_dim1 - 0.12], { stroke: "#666666", width: 0.5, dash: "dashed" });
line([x_2pi, y0 - A_sq], [x_2pi, y_dim2 - 0.12], { stroke: "#666666", width: 0.5, dash: "dashed" });

arrow([x0, y_dim1], [x_pi, y_dim1], { head: "both", headSize: 0.10, stroke: "#000000", width: 0.55 });
label("$2pi slash p = pi$", [mid([x0, y_dim1], [x_pi, y_dim1])[0], y_dim1], { anchor: "above", dy: 0.07, size: 9 });

arrow([x0, y_dim2], [x_2pi, y_dim2], { head: "both", headSize: 0.10, stroke: "#000000", width: 0.55 });
label("$2pi$", [mid([x0, y_dim2], [x_2pi, y_dim2])[0], y_dim2], { anchor: "below", dy: -0.07, size: 9 });
```)

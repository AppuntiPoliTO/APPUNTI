// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// parametri geometrici
const cx = 1.80, cy = 2.15;
const R_out = 1.35, R_s = 0.92, R_r = 0.76;
const R_c = R_s + 0.06, r_c = 0.12;
const R_loop_c = (R_s + R_r) / 2;
const d_theta = 25;

// statore, traferro e rotore
circle(cx, cy, R_out, { fill: "#e6e6e6", stroke: "#000000", width: 1 });
circle(cx, cy, R_s, { fill: "#ffffff", stroke: "#000000", width: 1 });
circle(cx, cy, R_r, { fill: "#e6e6e6", stroke: "#000000", width: 1 });

// assi di simmetria della macchina
const ax_ext = 0.12;
line([cx - R_out - ax_ext, cy], [cx + R_out + ax_ext, cy], { stroke: "#000000", width: 0.5, dash: "dash-dotted" });
line([cx, cy - R_out - ax_ext], [cx, cy + R_out + ax_ext], { stroke: "#000000", width: 0.5, dash: "dash-dotted" });

// linee di campo
const p_top = polar(R_r, d_theta);
const p_bot = polar(R_r, -d_theta);
const r_loop = vdist(p_top, [R_loop_c, 0]);
const phi = deg(Math.atan2(p_top[1], p_top[0] - R_loop_c));

for (const ang of [0, 90, 180, 270]) {
  const is_out = (ang === 0 || ang === 180);
  group(() => {
    translate(cx, cy);
    rotate(ang);
    arc(R_loop_c, 0, r_loop, -phi, phi, { stroke: "#5b3a8c", width: 0.9 });
    const p_start = is_out ? p_top : p_bot;
    const p_end = is_out ? p_bot : p_top;
    const p_arr = mid(p_start, p_end, 0.72);
    arrow(p_start, p_arr, { stroke: "#5b3a8c", width: 0.9, headSize: 0.11 });
    line(p_arr, p_end, { stroke: "#5b3a8c", width: 0.9 });
  });
}

// conduttori di avvolgimento
for (const ang of [0, 90, 180, 270]) {
  const pos = polar(R_c, ang, [cx, cy]);
  circle(pos, r_c, { fill: "#ffffff", stroke: "#1f4e8c", width: 0.9 });
  if (ang === 0 || ang === 180) {
    circle(pos, 0.05, { fill: "#1f4e8c", stroke: null });
  } else {
    const d = r_c * 0.68;
    line(polar(d, 45, pos), polar(d, 225, pos), { stroke: "#1f4e8c", width: 0.9 });
    line(polar(d, 135, pos), polar(d, 315, pos), { stroke: "#1f4e8c", width: 0.9 });
  }
}

// poli magnetici
const r_pole = 0.40;
label("$bold(N)$", polar(r_pole, 45, [cx, cy]), { size: 9 });
label("$bold(S)$", polar(r_pole, 135, [cx, cy]), { size: 9 });
label("$bold(N)$", polar(r_pole, 225, [cx, cy]), { size: 9 });
label("$bold(S)$", polar(r_pole, 315, [cx, cy]), { size: 9 });

// coordinata angolare alpha e didascalie macchina
arcArrow(cx, cy, 1.56, 185, 232, { stroke: "#000000", width: 0.6, headSize: 0.11 });
label("$alpha$", polar(1.68, 208, [cx, cy]), { anchor: "left", size: 9 });

label("Avvolgimento", [cx + 0.96, cy + 1.18], { anchor: "right", size: 9 });
label("$p = 2$", [cx + 1.22, cy + 0.92], { anchor: "right", size: 9 });

const lbl_campo = [2.95, 0.36];
label("Linee di campo", lbl_campo, { size: 9, color: "#5b3a8c" });
arrow([2.35, 0.50], polar(1.20, 278, [cx, cy]), { stroke: "#5b3a8c", width: 0.6, headSize: 0.11 });
arrow([3.35, 0.50], polar(1.20, 342, [cx, cy]), { stroke: "#5b3a8c", width: 0.6, headSize: 0.11 });

// grafico f.m.m. e fondamentale
const x0 = 4.45, y0 = cy;
const W = 4.60;
const A_sq = 0.90;
const A_1 = (4 / Math.PI) * A_sq;
const y_dim1 = y0 - 1.48;
const y_dim2 = y0 - 1.85;

// assi del grafico
arrow([x0, y_dim2 - 0.15], [x0, y0 + A_1 + 0.38], { stroke: "#000000", width: 0.7, headSize: 0.12 });
arrow([x0 - 0.28, y0], [x0 + W + 0.42, y0], { stroke: "#000000", width: 0.7, headSize: 0.12 });
label("$alpha$", [x0 + W + 0.38, y0], { anchor: "above-left", dy: 0.08, size: 9 });

// onda quadra e fondamentale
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
], { stroke: "#2e6b3e", width: 1.2, join: "miter" });

plot(x => y0 + A_1 * Math.sin(4 * Math.PI * (x - x0) / W), x0, x0 + W, {
  stroke: "#2e6b3e",
  width: 0.9,
  dash: "dashed",
  samples: 240
});

// etichette sugli assi
const x_pi = x0 + W / 2;
const x_2pi = x0 + W;
label("$0$", [x0 + 0.06, y0], { anchor: "below-right", dy: -0.08, size: 9 });
label("$pi$", [x_pi + 0.06, y0], { anchor: "below-right", dy: -0.08, size: 9 });
label("$2pi$", [x_2pi + 0.06, y0], { anchor: "below-right", dy: -0.08, size: 9 });

// etichetta fondamentale
const x_peak2 = x0 + 5 * W / 8;
label("Fondamentale", [x_peak2, y0 + A_1], { anchor: "above", dy: 0.14, color: "#2e6b3e", size: 9 });

// quote di ampiezza
const x_amp1 = x0 + 0.30 * W;
line([x0 + W / 4, y0 + A_sq], [x_amp1 + 0.08, y0 + A_sq], { stroke: "#666666", width: 0.5, dash: "dashed" });
arrow([x_amp1, y0], [x_amp1, y0 + A_sq], { head: "both", headSize: 0.11, stroke: "#000000", width: 0.5 });
label("$(N_1 I)/(2p)$", [x_amp1, y0 + A_sq / 2], { anchor: "right", dx: 0.08, size: 9 });

const x_amp2 = x0 + 0.78 * W;
line([x_peak2, y0 + A_1], [x_amp2 + 0.08, y0 + A_1], { stroke: "#666666", width: 0.5, dash: "dashed" });
arrow([x_amp2, y0], [x_amp2, y0 + A_1], { head: "both", headSize: 0.11, stroke: "#000000", width: 0.5 });
label("$(N_1 I)/p dot 2/pi$", [x_amp2, y0 + A_1 / 2], { anchor: "right", dx: 0.08, size: 9 });

// quote del periodo
line([x_pi, y0 - A_sq], [x_pi, y_dim1 - 0.12], { stroke: "#666666", width: 0.5, dash: "dashed" });
line([x_2pi, y0 - A_sq], [x_2pi, y_dim2 - 0.12], { stroke: "#666666", width: 0.5, dash: "dashed" });

arrow([x0, y_dim1], [x_pi, y_dim1], { head: "both", headSize: 0.11, stroke: "#000000", width: 0.5 });
label("$2pi slash p$", [mid([x0, y_dim1], [x_pi, y_dim1])[0], y_dim1], { anchor: "above", dy: 0.08, size: 9 });

arrow([x0, y_dim2], [x_2pi, y_dim2], { head: "both", headSize: 0.11, stroke: "#000000", width: 0.5 });
label("$2pi$", [mid([x0, y_dim2], [x_2pi, y_dim2])[0], y_dim2], { anchor: "below", dy: -0.08, size: 9 });
```)

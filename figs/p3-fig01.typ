// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1.2cm, ```js
// costanti geometriche
const CX = [-3.27, -0.83, 1.53, 3.87];
const RD0 = [1.08, 1.25], RD1 = [1.02, 1.19], RS = [0.95, 1.12], RI = [0.63, 0.76];
const W1 = 0.9, W2 = 0.6, WT = 0.45;
style({ stroke: "black", width: W1, join: "round", cap: "round" });

// funzioni d'aiuto
const ept = (rx, ry, a, cy = 0) => [rx * Math.cos(rad(a)), cy + ry * Math.sin(rad(a))];
const earc = (rx, ry, a0, a1, cy = 0, n = 60) => linspace(a0, a1, n).map(a => ept(rx, ry, a, cy));
const carc = (x, y, r, a0, a1, n = 24) => linspace(a0, a1, n).map(a => [x + r * Math.cos(rad(a)), y + r * Math.sin(rad(a))]);
const angAt = (rx, x, lower) => { const a = deg(Math.acos(clamp(x / rx, -1, 1))); return lower ? 360 - a : a; };

// tamburo
function drum() {
  ellipse(0, 0, RD0[0], RD0[1], { width: W1 });
  ellipse(0, 0, RD1[0], RD1[1], { width: W2 });
}

// ceppo sinistro: estremità superiore piana, estremità inferiore a perno
function leftShoe(e, px, py = -0.9, r = 0.15) {
  const L1 = [-px + r * Math.cos(rad(-40)), py + r * Math.sin(rad(-40))];
  const Lt = [-px + r * Math.cos(rad(100)), py + r * Math.sin(rad(100))];
  const pts = [
    ...earc(RS[0], RS[1], angAt(RS[0], -e, false), angAt(RS[0], L1[0], true)),
    ...carc(-px, py, r, -40, 100),
    ...earc(RI[0], RI[1], angAt(RI[0], Lt[0], true), angAt(RI[0], -e, false))
  ];
  polygon(pts, { fill: "white", width: W1 });
}

// perno fisso
function pivot(x, y, r = 0.075) {
  circle(x, y, r, { fill: "white", width: W2 });
  arc(x, y, r, 0, 90, { mode: "pie", fill: "black", stroke: null });
  arc(x, y, r, 180, 270, { mode: "pie", fill: "black", stroke: null });
  circle(x, y, r, { width: W2 });
}

// cilindro idraulico
function cyl(x, y, sides, h = 0.11) {
  for (const s of sides) circle(x + s * (h + 0.03), y, 0.04, { fill: "white", width: W2 });
  rect(x - h, y - h, 2 * h, 2 * h, { fill: "white", width: W1 });
  line(x - 0.06, y, x + 0.06, y, { width: WT });
  line(x, y - 0.06, x, y + 0.06, { width: WT });
}

// molla di richiamo
function spring(x0, x1, y, n = 6, amp = 0.07) {
  const lead = 0.2, a = x0 + lead, b = x1 - lead;
  const pts = [[x0, y], [a, y]];
  for (let i = 0; i < n; i++) pts.push([lerp(a, b, (i + 0.5) / n), y + (i % 2 ? -amp : amp)]);
  pts.push([b, y], [x1, y]);
  polyline(pts, { width: W2, join: "miter" });
  circle(x0, y, 0.028, { fill: "black", stroke: null });
  circle(x1, y, 0.028, { fill: "black", stroke: null });
}

// assi di simmetria
line(-4.65, 0, 5.0, 0, { width: WT, dash: "dash-dotted", stroke: "#444" });
for (const cx of CX) line(cx, -1.45, cx, 1.45, { width: WT, dash: "dash-dotted", stroke: "#444" });

// (a) freno simplex a camma
group(() => {
  translate(CX[0], 0);
  drum();
  leftShoe(0.11, 0.3);
  push(); scale(-1, 1); leftShoe(0.11, 0.3); pop();
  group(() => { translate(0, 0.9); rotate(50); ellipse(0, 0, 0.14, 0.085, { fill: "white", width: W1 }); });
  circle(0, 0.9, 0.035, { width: W2 });
  pivot(-0.3, -0.9); pivot(0.3, -0.9);
  spring(-0.52, 0.52, 0.56);
  // senso di rotazione
  polyline(earc(1.24, 1.42, 208, 156), { width: W2 });
  const T = ept(1.24, 1.42, 150);
  const tx = 1.24 * Math.sin(rad(150)), ty = -1.42 * Math.cos(rad(150)), tl = Math.hypot(tx, ty);
  const d = [tx / tl, ty / tl], nn = [-d[1], d[0]], hl = 0.18, hw = 0.06;
  const B = [T[0] - hl * d[0], T[1] - hl * d[1]];
  polygon([T, [B[0] + hw * nn[0], B[1] + hw * nn[1]], [B[0] - hw * nn[0], B[1] - hw * nn[1]]], { fill: "black", stroke: null });
});

// (b) freno simplex a cilindro idraulico
group(() => {
  translate(CX[1], 0);
  drum();
  leftShoe(0.18, 0.3);
  push(); scale(-1, 1); leftShoe(0.18, 0.3); pop();
  cyl(0, 0.88, [-1, 1]);
  pivot(-0.3, -0.9); pivot(0.3, -0.9);
  spring(-0.52, 0.52, 0.56);
});

// (c) freno duplex a due cilindri
group(() => {
  translate(CX[2], 0);
  drum();
  leftShoe(0.18, 0.28);
  push(); rotate(180); leftShoe(0.18, 0.28); pop();
  cyl(0, 0.88, [-1]);
  cyl(0, -0.88, [1]);
  pivot(-0.28, -0.9); pivot(0.28, 0.9);
  spring(-0.52, 0.52, 0.56);
  spring(-0.52, 0.52, -0.56);
});

// (d) freno con articolazione
group(() => {
  translate(CX[3], 0);
  drum();
  const IDx = 0.70, IDy = 0.84, IDc = -0.04, yF = -0.22, xF = 0.18;
  const aI = 180 - deg(Math.asin((yF - IDc) / IDy));
  const xI = IDx * Math.cos(rad(aI));
  const aTop = angAt(IDx, -0.12, false);
  // ceppo sinistro
  polygon([
    ...earc(RS[0], RS[1], angAt(RS[0], -0.12, false), angAt(RS[0], 0.06, true)),
    [0.06, -0.78], [-xF, -0.78], [-xF, yF], [xI, yF],
    ...earc(IDx, IDy, aI, aTop, IDc)
  ], { fill: "white", width: W1 });
  // ceppo destro
  push(); scale(-1, 1);
  const pc = [-0.30, -0.86], pr = 0.12;
  const Le = [pc[0] + pr * Math.cos(rad(-50)), pc[1] + pr * Math.sin(rad(-50))];
  polygon([
    ...earc(RS[0], RS[1], angAt(RS[0], -0.12, false), angAt(RS[0], Le[0], true)),
    ...carc(pc[0], pc[1], pr, -50, 0),
    [-xF, yF], [xI, yF],
    ...earc(IDx, IDy, aI, aTop, IDc)
  ], { fill: "white", width: W1 });
  pop();
  pivot(0.30, -0.86, 0.065);
  cyl(0, -0.5, [-1, 1]);
  spring(-0.6, 0.6, -0.1);
  // articolazione
  circle(0, 0.92, 0.12, { fill: "white", width: W1 });
  circle(0, 0.92, 0.05, { width: W2 });
});

// etichette e linee di richiamo
const LS = 10;
const lead = (x0, y0, x1, y1) => line(x0, y0, x1, y1, { width: WT });
label("#align(center)[_ceppo_ \\ _svolgente_]", -4.45, 2.02, { size: LS });
lead(-4.3, 1.62, CX[0] - 0.72, 0.45);
label("_camma_", -3.12, 2.14, { size: LS });
lead(-3.12, 1.95, CX[0] + 0.02, 0.97);
label("#align(center)[_ceppo_ \\ _avvolgente_]", -2.27, 2.02, { size: LS });
lead(-2.4, 1.62, CX[0] + 0.72, 0.45);
label("#align(center)[_cilindro_ \\ _idraulico_]", 0.28, 2.02, { size: LS });
lead(0.28, 1.62, CX[1] + 0.08, 0.97);
lead(0.28, 1.62, CX[2] - 0.06, 0.97);
label("_articolazione_", 3.62, 2.14, { size: LS });
lead(3.55, 1.95, CX[3] - 0.04, 1.02);

["(a)", "(b)", "(c)", "(d)"].forEach((t, i) => label("_" + t + "_", CX[i], -2.2, { size: LS + 1 }));
```)

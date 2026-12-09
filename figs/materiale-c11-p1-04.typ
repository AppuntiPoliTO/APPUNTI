// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Prima (n=1) e seconda (n=2) forma di inflessione per asta appoggiata-cernierata
const ST_BOX  = { stroke: "#cbd5e1", width: 0.6, fill: "#f8fafc" };
const ST_BAR  = { stroke: "#94a3b8", width: 0.9 };
const ST_DEF  = { stroke: "#1f4e8c", width: 1.5, dash: [4.5, 2.5] };
const ST_SUP  = { stroke: "black", width: 0.8, fill: "white" };
const ST_LOAD = { stroke: "#8c3824", width: 1.25, headSize: 0.14, headAngle: 22 };

function drawPin(x, y) {
  polygon([[x, y], [x - 0.12, y - 0.22], [x + 0.12, y - 0.22]], ST_SUP);
  line([x - 0.18, y - 0.22], [x + 0.18, y - 0.22], { stroke: "black", width: 0.75 });
  circle([x, y], 0.045, ST_SUP);
}
function drawRoller(x, y) {
  polygon([[x, y], [x - 0.12, y - 0.20], [x + 0.12, y - 0.20]], ST_SUP);
  line([x - 0.18, y - 0.26], [x + 0.18, y - 0.26], { stroke: "black", width: 0.75 });
  circle([x, y], 0.045, ST_SUP);
}

const W = 5.4, H = 2.15, gap = 0.45;
const cxs = [-(W + gap) / 2, (W + gap) / 2];

for (const idx of [0, 1]) {
  const cx = cxs[idx];
  const n = idx + 1;
  rect(cx - W / 2, -H / 2, W, H, ST_BOX);

  const x0 = cx - 1.65, x1 = cx + 1.65, y0 = 0.0;
  line([x0, y0], [x1, y0], ST_BAR);
  drawRoller(x0, y0);
  drawPin(x1, y0);

  // Carico critico di punta P_cr,n
  arrow([x0 - 0.75, y0], [x0 - 0.06, y0], ST_LOAD);
  label(`$P_("cr", ${n})$`, [x0 - 0.45, y0 + 0.30], { anchor: "center", size: 8.8, color: "#8c3824" });

  // Deformata sinusoidale sin(n * pi * u)
  const pts = [];
  const N = 60, amp = 0.56;
  for (let i = 0; i <= N; i++) {
    const u = i / N;
    pts.push([x0 + u * (x1 - x0), y0 + amp * Math.sin(n * Math.PI * u)]);
  }
  polyline(pts, ST_DEF);

  if (n === 1) {
    label("(a) $1^a$ forma ($n = 1, thin l_0 = L$)", [cx, -H / 2 + 0.24], { anchor: "center", size: 8.6 });
  } else {
    circle([cx, y0], 0.06, { fill: "#1f4e8c", stroke: null });
    label("flesso", [cx + 0.48, y0 + 0.26], { anchor: "center", size: 7.6, color: "#1f4e8c" });
    label("(b) $2^a$ forma ($n = 2, thin l_0 = L\/2$)", [cx, -H / 2 + 0.24], { anchor: "center", size: 8.6 });
  }
}
```)
// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
// Disegno creato con Studio di LocalTypst (riproporzionato per la colonna della griglia)
#jsdraw(unit: 0.83cm, ```js
// Flusso attorno a un cilindro con bolle di ricircolo e scia (Re ≈ 5 ÷ 40)
// Geometria compatta: le coordinate del disegno originale passano per X(), Y(),
// che riducono la scala e accorciano la parte di scia oltre il punto di ristagno.
const S = 1.2;               // scala attorno al cilindro e alla bolla
const OX = -2.35, NX = -1.0;  // centro originale -> nuovo
const UP0 = -3.6;             // inizio della zona a scala piena
const SU = 0.35;              // compressione del tratto a monte
const STAG0 = 1.75;           // ristagno posteriore originale
const SW = 0.25;              // compressione della scia oltre il ristagno
function X(x) {
  const xc = Math.max(UP0, Math.min(x, STAG0));
  let xs = NX + (xc - OX) * S;
  if (x > STAG0) xs += (x - STAG0) * SW;
  if (x < UP0) xs += (x - UP0) * SU;
  return xs;
}
const YC = 1.2, SY = 0.6;     // oltre |y| = YC le linee di corrente si avvicinano
function Y(y) {
  const ay = Math.abs(y), s = y < 0 ? -1 : 1;
  return s * (ay <= YC ? ay * S : YC * S + (ay - YC) * SY);
}

const xMax0 = 5.0;
const xMax = X(xMax0);

const cx = X(-2.35), cy = 0.0, R = 1.02 * S;
const sepDeg = 72;
const sx = cx + R * Math.cos(rad(sepDeg));
const sy = cy + R * Math.sin(rad(sepDeg));
const stagX = X(STAG0);

const red = "#8c3824";      // linee di corrente (c-vel)
const blue = "#1f4e8c";     // strutture vorticose (c-norm)
const wakeFill = "#efefef";
const bubbleFill = "#ffffff";
const cylFill = "#e6e6e6";
const ink = "#000000";

function arrowHead(x, y, angleDeg, len = 0.17, wid = 0.11, color = red) {
  const a = rad(angleDeg);
  const ca = Math.cos(a), sa = Math.sin(a);
  const bx = x - len * ca, by = y - len * sa;
  const nx = -sa * (wid / 2), ny = ca * (wid / 2);
  polygon([[x, y], [bx + nx, by + ny], [bx - nx, by - ny]], { fill: color, stroke: null });
}

// Scia (regione grigio chiaro)
polygon([[sx, sy], [xMax, Y(1.55)], [xMax, Y(-1.55)], [sx, -sy]], { fill: wakeFill, stroke: null });

// Riempimento della bolla di ricircolo
{
  const b = path({ fill: bubbleFill, stroke: null });
  b.moveTo(sx, sy)
   .curveTo(X(-0.95), Y(1.12), X(0.65), Y(0.72), stagX, 0)
   .curveTo(X(0.65), Y(-0.72), X(-0.95), Y(-1.12), sx, -sy)
   .lineTo(cx, 0)
   .close();
}

// Linee di corrente esterne (4 per lato)
const streamX0 = X(-4.75);
const streamlines = [
  // [yStart, c1x, c1y, midX, midY, c2x, c2y, yEnd]
  [0.38, -3.55, 0.44, -2.05, 1.24, 0.10, 0.96, 0.88],
  [0.86, -3.60, 0.94, -1.80, 1.56, 0.40, 1.38, 1.32],
  [1.42, -3.60, 1.54, -1.55, 1.98, 0.60, 1.88, 1.82],
  [2.04, -3.60, 2.16, -1.40, 2.46, 0.75, 2.40, 2.36]
];
for (const sgn of [1, -1]) {
  for (const [y0, c1x, c1y, mx, my, c2x, c2y, y1] of streamlines) {
    const p = path({ stroke: red, width: 0.8, fill: null });
    p.moveTo(streamX0, sgn * Y(y0))
     .curveTo(X(c1x), sgn * Y(c1y), X(-3.15), sgn * Y(my), X(mx), sgn * Y(my))
     .curveTo(X(c2x), sgn * Y(my), X(2.40), sgn * Y(c2y), xMax - 0.08, sgn * Y(y1));
    arrowHead(xMax, sgn * Y(y1), 0);
  }
}

// Linea di corrente assiale (anteriore e posteriore)
line(streamX0, 0, cx - R, 0, { stroke: red, width: 0.8 });
line(stagX, 0, xMax - 0.08, 0, { stroke: red, width: 0.8 });
arrowHead(xMax, 0, 0);

// Profilo di velocità indisturbata a monte
{
  const ux0 = X(-5.65), ux1 = X(-5.00);
  line(ux0, Y(-1.75), ux0, Y(1.75), { stroke: ink, width: 0.75 });
  for (const uy of [-1.5, -1.0, -0.5, 0.0, 0.5, 1.0, 1.5]) {
    line(ux0, Y(uy), ux1 - 0.1, Y(uy), { stroke: red, width: 0.85 });
    arrowHead(ux1, Y(uy), 0, 0.15, 0.1);
  }
  label("$U_infinity$", (ux0 + ux1) / 2, Y(2.12), { anchor: "center", size: 9.5, color: ink });
}

// Contorno della bolla di ricircolo (linea di separazione)
for (const sgn of [1, -1]) {
  const p = path({ stroke: blue, width: 1.3, fill: null });
  p.moveTo(sx, sgn * sy).curveTo(X(-0.95), sgn * Y(1.12), X(0.65), sgn * Y(0.72), stagX, 0);
}

// Vortici controrotanti nella bolla (orario sopra, antiorario sotto)
function loop(pts, sgn) {
  const p = path({ stroke: blue, width: 0.7, fill: null });
  p.moveTo(X(pts[0][0]), sgn * Y(pts[0][1]));
  for (let i = 1; i < pts.length; i += 3) {
    p.curveTo(X(pts[i][0]), sgn * Y(pts[i][1]), X(pts[i + 1][0]), sgn * Y(pts[i + 1][1]), X(pts[i + 2][0]), sgn * Y(pts[i + 2][1]));
  }
  p.close();
}
for (const sgn of [1, -1]) {
  loop([[-1.42, 0.76], [-0.75, 0.88], [0.35, 0.62], [1.18, 0.18], [1.32, 0.10], [1.15, 0.06], [0.55, 0.06],
        [-0.15, 0.06], [-0.85, 0.06], [-1.12, 0.12], [-1.24, 0.22], [-1.35, 0.52], [-1.42, 0.76]], sgn);
  loop([[-1.12, 0.62], [-0.62, 0.72], [0.15, 0.52], [0.65, 0.22], [0.76, 0.15], [0.58, 0.13], [0.12, 0.13],
        [-0.42, 0.13], [-0.88, 0.16], [-1.02, 0.26], [-1.14, 0.38], [-1.22, 0.54], [-1.12, 0.62]], sgn);
  loop([[-0.82, 0.48], [-0.45, 0.56], [-0.02, 0.44], [0.12, 0.30], [0.18, 0.22], [-0.15, 0.22], [-0.52, 0.23],
        [-0.82, 0.24], [-0.92, 0.38], [-0.82, 0.48]].slice(0, 10), sgn);
  arrowHead(X(-0.08), sgn * Y(0.67), sgn * -16, 0.14, 0.1, blue);
  arrowHead(X(0.28), sgn * Y(0.06), 180, 0.14, 0.1, blue);
  arrowHead(X(-0.46), sgn * Y(0.23), 180, 0.14, 0.1, blue);
}

// Cilindro circolare
circle(cx, cy, R, { fill: cylFill, stroke: ink, width: 1.3 });

// Punti di pressione massima (ristagno anteriore), minima (sommità/fondo) e ristagno posteriore
for (const [px, py] of [[cx - R, 0], [cx, R], [cx, -R], [stagX, 0]]) {
  circle(px, py, 0.055, { fill: ink, stroke: null });
}
label('$p_"max"$', cx - R + 0.08, 0.08, { anchor: "west", size: 8, color: ink });
label('$p_"min"$', cx + 0.07, R - 0.30, { anchor: "west", size: 8, color: ink });
label('$p_"min"$', cx + 0.0, -R + 0.30, { anchor: "west", size: 8, color: ink });

// Etichette con linee di richiamo (fuori dal disegno)
line(1.35, 2.52, X(-0.55), Y(0.94), { stroke: ink, width: 0.6 });
label("strato di taglio", 1.42, 2.52, { anchor: "west", size: 8.5, color: ink });

label("scia", X(3.0), Y(0.42), { anchor: "center", size: 8.5, color: ink });

line(1.35, -2.52, X(0.15), Y(-0.52), { stroke: ink, width: 0.6 });
label("bolla di ricircolo", 1.42, -2.52, { anchor: "west", size: 8.5, color: ink });
```)

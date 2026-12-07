// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 0.9cm, ```js
// Parametri del sistema di coordinate (layout compatto e leggibile)
const x1 = 5.6;
const xMax = 6.35;
const yMax = 4.2;
const yCurveMax = 3.85;

// Profilo schematico di velocità u(y)/U_infinity = tanh(k * y)
// con spaziatura visiva chiara tra 0.95, 0.99 e l'asintoto 1
const y99 = 3.05;
const frac95 = 0.78;
const frac99 = 0.91;
const k = Math.atanh(frac99) / y99;
const y95 = Math.atanh(frac95) / k;

const x95 = frac95 * x1;
const x99 = frac99 * x1;

const colVel = "#8c3824";
const colArrow = "#c89688";
const colAux = "#666666";

// Vettori di velocità orizzontali per rendere immediata la lettura del profilo
const arrowYs = [0.52, 1.04, 1.56, 2.57, 3.5];
const vAw = 0.14;
const vAh = 0.048;
for (const yv of arrowYs) {
  const xv = x1 * Math.tanh(k * yv);
  line(0, yv, xv - vAw, yv, { stroke: colArrow, width: 0.55 });
  polygon(
    [[xv - 0.03, yv], [xv - 0.03 - vAw, yv + vAh], [xv - 0.03 - vAw, yv - vAh]],
    { fill: colArrow, stroke: null }
  );
}

// Asintoto verticale della corrente esterna (u / U_infinity = 1)
line(x1, 0, x1, yCurveMax + 0.08, {
  stroke: colAux,
  width: 0.55,
  dash: "dashed"
});

// Linee ausiliarie a L per 0.95 e 0.99
style({ stroke: colAux, width: 0.5, dash: "densely-dashed" });
line(x95, 0, x95, y95);
line(x95, y95, 0, y95);
line(x99, 0, x99, y99);
line(x99, y99, 0, y99);

// Assi cartesiani con frecce
style({ stroke: "black", width: 0.85, dash: "solid", fill: null });
line(0, 0, xMax, 0);
line(0, 0, 0, yMax);

const aw = 0.2;
const ah = 0.07;
polygon(
  [[xMax, 0], [xMax - aw, ah], [xMax - aw, -ah]],
  { fill: "black", stroke: null }
);
polygon(
  [[0, yMax], [-ah, yMax - aw], [ah, yMax - aw]],
  { fill: "black", stroke: null }
);

// Tacche sugli assi
style({ stroke: "black", width: 0.65 });
const tick = 0.065;
line(x95, -tick, x95, tick);
line(x99, -tick, x99, tick);
line(x1, -tick, x1, tick);
line(-tick, y95, tick, y95);
line(-tick, y99, tick, y99);

// Curva del profilo di velocità
const ys = linspace(0, yCurveMax, 120);
const pts = ys.map((y) => [x1 * Math.tanh(k * y), y]);
polyline(pts, {
  stroke: colVel,
  width: 1.35,
  cap: "round",
  join: "round"
});

// Punti di intersezione sulla curva
circle(x95, y95, 0.065, { fill: colVel, stroke: null });
circle(x99, y99, 0.065, { fill: colVel, stroke: null });

// Etichette degli assi e delle tacche
label("$u(y) / U_infinity$", xMax + 0.14, 0, { anchor: "west", size: 9.5 });
label("$y$", 0, yMax + 0.12, { anchor: "south", size: 9.5 });
label("$0$", -0.12, -0.12, { anchor: "north-east", size: 8.5 });

label("$0.95$", x95, -0.15, { anchor: "north", size: 8.5 });
label("$0.99$", x99, -0.15, { anchor: "north", size: 8.5 });
label("$1$", x1, -0.15, { anchor: "north", size: 8.5 });

label("$delta_(95)$", -0.14, y95, { anchor: "east", size: 9 });
label("$delta_(99)$", -0.14, y99, { anchor: "east", size: 9 });
```)

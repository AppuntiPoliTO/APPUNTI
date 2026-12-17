// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const rA = 1.75;
const rB = 4.10;
const rBossA = 0.65;
const rBossB = 0.64;
const rPin = 0.28;

const P = [0.0, 0.0];
const OA = [0.0, rA];
const OB = [0.0, -rB];

const alpha = 19;
const nx = Math.cos(rad(alpha));
const ny = -Math.sin(rad(alpha));
const tx = Math.sin(rad(alpha));
const ty = Math.cos(rad(alpha));

const dc = 1.20;
const C = [-dc * nx, -dc * ny];

const ST_BODY = { fill: "#dcdcdc", stroke: "black", width: 0.85 };
const ST_PIN = { fill: "#dcdcdc", stroke: "black", width: 0.7 };
const ST_PITCH = { width: 0.58, stroke: "#222222", dash: [7.5, 2.2, 1.4, 2.2] };
const ST_ACTION = { width: 0.58, stroke: "#222222", dash: [7.0, 2.0, 1.2, 2.0] };
const ST_CENTER = { width: 0.52, stroke: "#222222" };

// --- Corpo B (inferiore) ---
const bodyB = path(ST_BODY);
bodyB
  .moveTo(-rBossB, -rB)
  .curveTo(-0.92, -2.05, C[0] - 0.52 * tx, C[1] - 0.52 * ty, C[0], C[1])
  .curveTo(C[0] + 0.48 * tx, C[1] + 0.48 * ty, -0.78, 1.06, -0.46, 1.04)
  .curveTo(-0.10, 1.02, -0.06, 0.45, 0.0, 0.0)
  .lineTo(rBossB, -rB)
  .arc(OB[0], OB[1], rBossB, 0, -180)
  .close();

// --- Corpo A (superiore) ---
const bossStart = polar(rBossA, -135, OA);
const bodyA = path(ST_BODY);
bodyA
  .moveTo(bossStart[0], bossStart[1])
  .arc(OA[0], OA[1], rBossA, -135, 95)
  .curveTo(-1.25, 2.48, -2.75, 1.85, -2.72, 0.72)
  .curveTo(-2.70, -0.10, -2.40, -0.56, -2.02, -0.58)
  .curveTo(-1.58, -0.60, C[0] - 0.55 * tx, C[1] - 0.55 * ty, C[0], C[1])
  .curveTo(C[0] + 0.40 * tx, C[1] + 0.40 * ty, -1.10, 1.48, -0.82, 1.50)
  .curveTo(-0.62, 1.50, -0.55, 1.38, bossStart[0], bossStart[1])
  .close();

// --- Perni e croci d'asse ---
circle(OA, rPin, ST_PIN);
circle(OB, rPin, ST_PIN);

line(0, -rB - 0.82, 0, rA + 0.82, ST_CENTER);
line(-0.82, rA, 0.82, rA, ST_CENTER);
line(-0.82, -rB, 0.82, -rB, ST_CENTER);

// --- Circonferenze primitive ---
arc(OA[0], OA[1], rA, 174, 322, ST_PITCH);
arc(OB[0], OB[1], rB, 46, 126, ST_PITCH);

// --- Retta d'azione a-b (con interruzione per etichetta b) ---
const ptA = [-3.40 * nx, -3.40 * ny];
const ptB1 = [1.14 * nx, 1.14 * ny];
const ptB2 = [1.54 * nx, 1.54 * ny];
const ptBEnd = [3.02 * nx, 3.02 * ny];
line(ptA, ptB1, ST_ACTION);
line(ptB2, ptBEnd, ST_ACTION);

// Tangente comune in C
line(vsub(C, vmul([tx, ty], 1.15)), vadd(C, vmul([tx, ty], 1.15)), { width: 0.48, stroke: "#444444", dash: "dashed" });

// --- Frecce dei raggi primitivi rA e rB ---
const endRA = polar(rA, -44, OA);
line(OA, mid(OA, endRA, 0.44), { width: 0.65, stroke: "black" });
arrow(mid(OA, endRA, 0.68), endRA, { width: 0.65, stroke: "black", headSize: 0.14, headAngle: 22 });

const endRB = polar(rB, 48, OB);
line(OB, mid(OB, endRB, 0.43), { width: 0.65, stroke: "black" });
arrow(mid(OB, endRB, 0.56), endRB, { width: 0.65, stroke: "black", headSize: 0.15, headAngle: 22 });

// --- Frecce dei versi di rotazione ---
arcArrow(OA[0], OA[1], 0.94, 24, 72, {
  width: 0.72, stroke: "black", headSize: 0.15, headAngle: 22
});
arcArrow(OB[0], OB[1], 0.94, 248, 200, {
  width: 0.72, stroke: "black", headSize: 0.15, headAngle: 22
});

// --- Punti notevoli C e P ---
circle(C, 0.065, { fill: "black", stroke: null });
circle(P, 0.065, { fill: "black", stroke: null });

// --- Etichette ---
label("$A$", [-0.62, rA + 0.28], { anchor: "center", size: 9 });
label("$O$", [0.34, rA + 0.30], { anchor: "center", size: 9 });
label("$B$", [-0.38, -rB + 0.54], { anchor: "center", size: 9 });
label("$O'$", [0.34, -rB - 0.30], { anchor: "center", size: 9 });

label("$a$", ptA, { anchor: "left", dx: -0.08, size: 9 });
label("$b$", mid(ptB1, ptB2), { anchor: "center", size: 9 });
label("$C$", C, { anchor: "below-left", dx: -0.08, dy: -0.05, size: 9 });
label("$P$", P, { anchor: "below-left", dx: -0.08, dy: -0.07, size: 9 });

label("$r_A$", mid(OA, endRA, 0.56), { anchor: "center", size: 8.5 });
label("$r_B$", mid(OB, endRB, 0.495), { anchor: "center", size: 8.5 });
```)

// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Cubetto elementare 3D completo con terna (x, y, z) e tutte le 9 componenti cartesiane su (+x, +y, +z)
// Proiezione isometrica destrorsa: +x basso-sx (-150 deg), +y basso-dx (-30 deg), +z alto (+90 deg)
const UX = [-0.866, -0.48];
const UY = [ 0.866, -0.48];
const UZ = [ 0.0,    1.0 ];

function P3(x, y, z) {
  return [
    x * UX[0] + y * UY[0] + z * UZ[0],
    x * UX[1] + y * UY[1] + z * UZ[1],
  ];
}

const a = 2.40;
// Vertici del cubetto [0..a]^3 (tutte le 3 facce visibili hanno normale +x, +y, +z)
const V000 = P3(0, 0, 0);
const V100 = P3(a, 0, 0);
const V010 = P3(0, a, 0);
const V110 = P3(a, a, 0);
const V001 = P3(0, 0, a);
const V101 = P3(a, 0, a);
const V011 = P3(0, a, a);
const V111 = P3(a, a, a);

const ST_EDGE = { stroke: "black", width: 1.05, join: "round" };
const ST_STR  = { stroke: "#2e6b3e", width: 1.15, headSize: 0.14, headAngle: 22 };
const ST_AX   = { stroke: "black", width: 0.85, headSize: 0.14, headAngle: 22 };

// Facce visibili (+z in alto, +x a sx, +y a dx)
polygon([V001, V101, V111, V011], { ...ST_EDGE, fill: "#f8fafc" });
polygon([V100, V110, V111, V101], { ...ST_EDGE, fill: "#f1f5f9" });
polygon([V010, V110, V111, V011], { ...ST_EDGE, fill: "#e2e8f0" });

// Terna di riferimento a sinistra
const To = [-3.45, 0.20];
arrow(To, vadd(To, vmul(UX, 0.90)), ST_AX);
arrow(To, vadd(To, vmul(UY, 0.90)), ST_AX);
arrow(To, vadd(To, vmul(UZ, 0.95)), ST_AX);
label("$x$", vadd(To, vmul(UX, 1.12)), { anchor: "center", size: 9.5 });
label("$y$", vadd(To, vmul(UY, 1.12)), { anchor: "center", size: 9.5 });
label("$z$", vadd(To, vmul(UZ, 1.16)), { anchor: "center", size: 9.5 });

// Helper freccia da centro faccia p0 lungo versore U
function compArrow(p0, dir, len, lbl, lblOffset) {
  const p1 = vadd(p0, vmul(dir, len));
  arrow(p0, p1, ST_STR);
  label(lbl, vadd(p1, lblOffset), { anchor: "center", size: 9.2, color: "#2e6b3e" });
}

// 1) Faccia +z (superiore)
const Cz = P3(0.50 * a, 0.50 * a, a);
circle(Cz, 0.04, { fill: "#2e6b3e", stroke: null });
compArrow(Cz, UZ, 1.15, "$sigma_(z z)$", [0.38, -0.05]);
compArrow(Cz, UX, 0.95, "$tau_(z x)$", [-0.36, 0.08]);
compArrow(Cz, UY, 0.95, "$tau_(z y)$", [0.36, 0.08]);

// 2) Faccia +x (anteriore sinistra)
const Cx = P3(a, 0.50 * a, 0.50 * a);
circle(Cx, 0.04, { fill: "#2e6b3e", stroke: null });
compArrow(Cx, UX, 1.10, "$sigma_(x x)$", [-0.36, -0.10]);
compArrow(Cx, UY, 0.90, "$tau_(x y)$", [0.18, -0.26]);
compArrow(Cx, UZ, 0.90, "$tau_(x z)$", [-0.36, -0.05]);

// 3) Faccia +y (anteriore destra)
const Cy = P3(0.50 * a, a, 0.50 * a);
circle(Cy, 0.04, { fill: "#2e6b3e", stroke: null });
compArrow(Cy, UY, 1.10, "$sigma_(y y)$", [0.36, -0.10]);
compArrow(Cy, UX, 0.90, "$tau_(y x)$", [-0.18, -0.26]);
compArrow(Cy, UZ, 0.90, "$tau_(y z)$", [0.36, -0.05]);
```)
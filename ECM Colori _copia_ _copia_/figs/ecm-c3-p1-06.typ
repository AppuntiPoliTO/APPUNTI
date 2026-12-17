// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const R = 2.3;
const thetaB1 = 153;
const thetaB2 = 109;
const thetaA = 146;
const thetaE = 86;
const thetaF = -125;

const phiE = rad(thetaA - thetaE);
const phiC = 1.40;
const R_out = R * Math.hypot(1, phiC);

const ST_WING = { fill: "white", stroke: "#222222", width: 0.6 };
const ST_CIRCLE = { fill: "#e2e2e2", stroke: "#222222", width: 0.65 };
const ST_AXIS = { stroke: "#222222", width: 0.52 };
const ST_INVOLUTE = { stroke: "black", width: 1.4, cap: "round" };
const ST_STRING = { stroke: "black", width: 1.45, cap: "round" };
const ST_DOT = { fill: "black", stroke: null };

// --- Geometria dell'evolvente e del filo ---
function involute(phi) {
  const th = rad(thetaA) - phi;
  return [
    R * (Math.cos(th) - phi * Math.sin(th)),
    R * (Math.sin(th) + phi * Math.cos(th))
  ];
}

const P_a = involute(0);
const P_b = involute(phiE);
const P_c = involute(phiC);
const P_e = polar(R, thetaE);
const P_f = polar(R, thetaF);

const tE = [-Math.sin(rad(thetaE)), Math.cos(rad(thetaE))];
const P_d = vadd(P_e, vmul(tE, R * 1.78));

// --- Ala cartacea B ---
const bStart = polar(R, thetaB2);
const bOut2 = polar(R_out, thetaB2);
const bIn1 = polar(R, thetaB1);

const wing = path(ST_WING);
wing
  .moveTo(bStart[0], bStart[1])
  .lineTo(bOut2[0], bOut2[1])
  .arc(0, 0, R_out, thetaB2, thetaB1)
  .lineTo(bIn1[0], bIn1[1])
  .arc(0, 0, R, thetaB1, thetaB2)
  .close();

// --- Cilindro di base A ---
circle(0, 0, R, ST_CIRCLE);

// --- Assi di centro per O ---
const crossHalf = 0.085;
const gapStart = 0.18;
const axisExt = R + 0.28;

line(-crossHalf, 0, crossHalf, 0, ST_AXIS);
line(0, -crossHalf, 0, crossHalf, ST_AXIS);
line(gapStart, 0, axisExt, 0, ST_AXIS);
line(-gapStart, 0, -axisExt, 0, ST_AXIS);
line(0, gapStart, 0, axisExt, ST_AXIS);
line(0, -gapStart, 0, -axisExt, ST_AXIS);

// --- Curva ad evolvente a-b-c ---
parametric(involute, 0, phiC, { samples: 120, ...ST_INVOLUTE });

// --- Filo tangente d-b-e-f ---
line(P_d, P_e, ST_STRING);
arc(0, 0, R, thetaE, thetaF, ST_STRING);

// --- Raggio di base rb ---
const pRbEnd = polar(R, -42);
arrow([0, 0], pRbEnd, { stroke: "#222222", width: 0.58, headSize: 0.14 });

// --- Punti notevoli ---
circle(P_b, 0.065, ST_DOT);
circle(P_e, 0.065, ST_DOT);

// --- Etichette ---
label("$O$", [0, 0], { anchor: "above-right", dx: 0.10, dy: 0.10, size: 9.0 });
label("$r_b$", mid([0, 0], pRbEnd, 0.56), { anchor: "above-right", dx: 0.04, dy: 0.02, size: 8.8 });
label("Cilindro di base", [-0.72, -0.56 * R], { anchor: "center", size: 8.5 });
label("Evolvente", P_c, { anchor: "above", dy: 0.12, size: 8.5 });
label("#align(right)[Filo teso \\ tangente]", mid(P_d, P_b, 0.42), { anchor: "left", dx: -0.14, dy: -0.12, size: 8.2 });
```)

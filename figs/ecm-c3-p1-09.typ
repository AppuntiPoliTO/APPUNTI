// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
// figura jsdraw (niente @preview/cetz: qui)
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const phi = 22;
const phiRad = rad(phi);

const Rp1 = 2.15;
const Rp2 = 3.65;
const ha = 0.40;
const hf = 0.48;

const Ra1 = Rp1 + ha;
const Rf1 = Rp1 - hf;
const Rb1 = Rp1 * Math.cos(phiRad);

const Ra2 = Rp2 + ha;
const Rf2 = Rp2 - hf;
const Rb2 = Rp2 * Math.cos(phiRad);

const O1 = [0, Rp1];
const O2 = [0, -Rp2];
const P = [0, 0];

const ST_BASE = { stroke: "#666666", width: 0.48 };
const ST_PITCH = { stroke: "#2b2b2b", width: 0.56, dash: [11, 2.5, 2.5, 2.5] };
const ST_TIP = { stroke: "#777777", width: 0.44, dash: [5.5, 2.5] };
const ST_ROOT = { stroke: "#888888", width: 0.42, dash: [3.0, 2.2] };
const ST_AXIS = { stroke: "#777777", width: 0.42, dash: [16, 2.8, 3.2, 2.8] };
const ST_TANGENT = { stroke: "#999999", width: 0.40, dash: [4.0, 3.0] };
const ST_PRESS = { stroke: "#222222", width: 0.65 };
const ST_SEG = { stroke: "#000000", width: 1.65 };
const ST_THIN = { stroke: "#555555", width: 0.44 };
const ST_ARROW = { stroke: "#222222", width: 0.50, headSize: 0.13 };
const ST_DOT = { fill: "#000000", stroke: null };

// --- Linea di pressione e punti di ingranamento a, b ---
const uPress = [Math.cos(phiRad), -Math.sin(phiRad)];
const sA = Rp2 * Math.sin(phiRad) - Math.sqrt(Ra2 * Ra2 - Rb2 * Rb2);
const sB = -Rp1 * Math.sin(phiRad) + Math.sqrt(Ra1 * Ra1 - Rb1 * Rb1);

const P_a = vmul(uPress, sA);
const P_b = vmul(uPress, sB);

// --- Helper dente stilizzato isolato ---
function drawFullTooth(center, Rf, Rp, Ra, thetaDeg, halfPitchDeg) {
  const hR = halfPitchDeg * 1.25;
  const hT = halfPitchDeg * 0.62;
  const bodyR = Rf - 0.22;

  const shadePts = [
    polar(bodyR, thetaDeg - hR * 1.45, center),
    polar(Rf, thetaDeg - hR * 1.25, center),
    polar(Rp, thetaDeg - halfPitchDeg, center),
    polar(Ra, thetaDeg - hT, center),
    polar(Ra, thetaDeg + hT, center),
    polar(Rp, thetaDeg + halfPitchDeg, center),
    polar(Rf, thetaDeg + hR * 1.25, center),
    polar(bodyR, thetaDeg + hR * 1.45, center)
  ];
  polygon(shadePts, { fill: "#e4e4e4", stroke: null });

  const prof = [
    polar(Rf, thetaDeg - hR * 1.25, center),
    polar(Rp, thetaDeg - halfPitchDeg, center),
    polar(Ra, thetaDeg - hT, center),
    polar(Ra, thetaDeg + hT, center),
    polar(Rp, thetaDeg + halfPitchDeg, center),
    polar(Rf, thetaDeg + hR * 1.25, center)
  ];
  polyline(prof, { stroke: "#222222", width: 0.72, join: "round" });
}

// --- Livello 1: denti stilizzati isolati (fuori dalla zona centrale di contatto) ---
drawFullTooth(O1, Rf1, Rp1, Ra1, -162, 6.0);
drawFullTooth(O2, Rf2, Rp2, Ra2, 138, 3.6);

// --- Livello 2: circonferenze caratteristiche ---
const p1Start = 128;
const p1End = 412;
arc(O1[0], O1[1], Rf1, p1Start, p1End, ST_ROOT);
arc(O1[0], O1[1], Rb1, p1Start, p1End, ST_BASE);
arc(O1[0], O1[1], Rp1, p1Start, p1End, ST_PITCH);
arc(O1[0], O1[1], Ra1, p1Start, p1End, ST_TIP);

const p2Start = 12;
const p2End = 168;
arc(O2[0], O2[1], Rf2, p2Start, p2End, ST_ROOT);
arc(O2[0], O2[1], Rb2, p2Start, p2End, ST_BASE);
arc(O2[0], O2[1], Rp2, p2Start, p2End, ST_PITCH);
arc(O2[0], O2[1], Ra2, p2Start, p2End, ST_TIP);

// --- Livello 3: assi, tangente primitiva, linea e segmento di pressione ---
line(0, O1[1] + 0.55, 0, O2[1] - 0.45, ST_AXIS);
line(-Ra1 - 0.25, O1[1], Ra1 + 0.25, O1[1], ST_THIN);
line(-1.90, 0, 1.90, 0, ST_TANGENT);
line(-0.35, O2[1], 0.35, O2[1], ST_THIN);

const pressL = vmul(uPress, -3.55);
const pressR = vmul(uPress, 3.15);
line(pressL, pressR, ST_PRESS);
line(P_a, P_b, ST_SEG);

// --- Frecce di rotazione ---
arcArrow(O1[0], O1[1], 1.12, 112, 152, { stroke: "#222222", width: 0.55, headSize: 0.14 });
arcArrow(O2[0], O2[1], 2.55, 150, 132, { stroke: "#222222", width: 0.55, headSize: 0.14 });

// --- Punti notevoli ---
circle(P_a, 0.065, ST_DOT);
circle(P, 0.065, ST_DOT);
circle(P_b, 0.065, ST_DOT);
circle(O2, 0.06, ST_DOT);

// --- Linee di richiamo ---
// Pignone (4 circonferenze in alto a destra)
const xLab1 = 2.85;
const tF1 = polar(Rf1, 46, O1);
const tB1 = polar(Rb1, 35, O1);
const tP1 = polar(Rp1, 24, O1);
const tA1 = polar(Ra1, 12, O1);

arrow([xLab1, 3.60], tF1, ST_ARROW);
arrow([xLab1, 3.28], tB1, ST_ARROW);
arrow([xLab1, 2.96], tP1, ST_ARROW);
arrow([xLab1, 2.64], tA1, ST_ARROW);

// Ruota (4 circonferenze in basso a destra)
const xLab2 = 2.72;
const tA2 = polar(Ra2, 32, O2);
const tP2 = polar(Rp2, 26, O2);
const tB2 = polar(Rb2, 20, O2);
const tF2 = polar(Rf2, 14, O2);

arrow([xLab2, -1.72], tA2, ST_ARROW);
arrow([xLab2, -2.06], tP2, ST_ARROW);
arrow([xLab2, -2.40], tB2, ST_ARROW);
arrow([xLab2, -2.74], tF2, ST_ARROW);

// Linea di pressione
const tPress = vmul(uPress, -2.90);
const sPress = vadd(tPress, [-0.22, -0.34]);
arrow(sPress, tPress, ST_ARROW);

// Segmento di ingranamento (singolo richiamo pulito sul tratto evidenziato a-b)
const sSeg = [-1.52, -3.15];
const tSeg = vmul(uPress, sA * 0.52);
const toSeg = vsub(tSeg, sSeg);
arrow(sSeg, vadd(sSeg, vmul(vnorm(toSeg), vlen(toSeg) - 0.10)), { stroke: "#111111", width: 0.55, headSize: 0.14 });

// --- Etichette ---
label("*Pignone*", [0.0, O1[1] + 1.38], { anchor: "center", size: 8.5 });
label("(conduttore)", [0.0, O1[1] + 1.09], { anchor: "center", size: 7.8 });

label("*Ruota*", [-2.48, -2.52], { anchor: "center", size: 8.5 });
label("(condotta)", [-2.48, -2.79], { anchor: "center", size: 7.8 });

label("$O_1$", O1, { anchor: "above-right", dx: 0.08, dy: 0.08, size: 8.5 });
label("$O_2$", O2, { anchor: "below-right", dx: 0.08, dy: -0.08, size: 8.5 });
label("$P$", P, { anchor: "above-right", dx: 0.10, dy: 0.12, size: 8.5 });
label("$a$", P_a, { anchor: "above-left", dx: -0.10, dy: 0.10, size: 8.5 });
label("$b$", P_b, { anchor: "below-right", dx: 0.10, dy: -0.10, size: 8.5 });

label("Circonferenza di piede", [xLab1 + 0.07, 3.60], { anchor: "right", size: 7.5 });
label("Circonferenza di base", [xLab1 + 0.07, 3.28], { anchor: "right", size: 7.5 });
label("Circonferenza primitiva", [xLab1 + 0.07, 2.96], { anchor: "right", size: 7.5 });
label("Circonferenza di testa", [xLab1 + 0.07, 2.64], { anchor: "right", size: 7.5 });

label("Circonferenza di testa", [xLab2 - 0.07, -1.72], { anchor: "left", size: 7.2 });
label("Circonferenza primitiva", [xLab2 - 0.07, -2.06], { anchor: "left", size: 7.2 });
label("Circonferenza di base", [xLab2 - 0.07, -2.40], { anchor: "left", size: 7.2 });
label("Circonferenza di piede", [xLab2 - 0.07, -2.74], { anchor: "left", size: 7.2 });

label("Linea di pressione", [sPress[0] - 0.25, sPress[1] - 0.16], { anchor: "center", size: 7.8 });
label("Segmento di ingranamento", [sSeg[0] - 0.15, -3.42], { anchor: "center", size: 7.8 });
```)

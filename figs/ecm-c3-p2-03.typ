// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Stili condivisi ---
const ST_MAIN = { stroke: "black", width: 0.75 };
const ST_THIN = { stroke: "#222222", width: 0.45 };
const ST_AXIS = { stroke: "#333333", width: 0.42, dash: "dash-dotted" };
const ST_DASH = { stroke: "#444444", width: 0.45, dash: "dashed" };
const ST_FORCE = { stroke: "black", width: 1.35, headSize: 0.17, headAngle: 20 };
const ST_DIM = { stroke: "#222222", width: 0.42, headSize: 0.11, headAngle: 22 };

const GRAD_V = linearGradient(["#b8b8b8", "#f4f4f4", "#c0c0c0"], { angle: 0 });
const GRAD_H = linearGradient(["#b8b8b8", "#f4f4f4", "#c0c0c0"], { angle: 90 });

// =========================================================
// Vista 3D pignone conico e scatola forze F
// =========================================================
// PANNELLO DESTRO: Vista 3D pignone conico e scatola forze W
// =========================================================
const Oc = [0, 0];
const uxC = [Math.cos(rad(32)), Math.sin(rad(32))];
const uyC = [0, 1];
const uzC = [Math.cos(rad(32)), -Math.sin(rad(32))];

const Pc = (x, y, z) => [
  Oc[0] + x * uxC[0] + y * uyC[0] + z * uzC[0],
  Oc[1] + x * uxC[1] + y * uyC[1] + z * uzC[1]
];

// Helper per cerchio nel piano y-z a quota x
const ringPt = (x, r, deg) => Pc(x, r * Math.cos(rad(deg)), r * Math.sin(rad(deg)));

const rOutBack = 2.02;
const rRootBack = 1.62;
const rOutFront = 1.38;
const rRootFront = 1.08;
const rWeb = 1.00;
const rHub = 0.56;
const rBore = 0.34;
const xBack = -0.36;
const xFront = 0.42;

// Denti conici visibili lungo il perimetro (da 10° a 295° evitando lo spaccato)
const nTeeth = 16;
const toothAngles = [];
for (let i = 0; i < nTeeth; i++) {
  const ang = i * (360 / nTeeth);
  if (ang > 28 && ang < 138) continue; // zona spaccato esposto
  toothAngles.push(ang);
}
// Ordina i denti dal fondo verso il fronte (x+z crescente)
toothAngles.sort((a, b) => Math.sin(rad(a)) - Math.sin(rad(b)));

for (const ang of toothAngles) {
  const da = 6.5;
  const pB1 = ringPt(xBack, rRootBack, ang - da);
  const pB2 = ringPt(xBack, rOutBack, ang - da * 0.65);
  const pB3 = ringPt(xBack, rOutBack, ang + da * 0.65);
  const pB4 = ringPt(xBack, rRootBack, ang + da);

  const pF1 = ringPt(xFront, rRootFront, ang - da);
  const pF2 = ringPt(xFront, rOutFront, ang - da * 0.65);
  const pF3 = ringPt(xFront, rOutFront, ang + da * 0.65);
  const pF4 = ringPt(xFront, rRootFront, ang + da);

  // Fianco laterale
  polygon([pB1, pB2, pF2, pF1], { fill: "#d6d6d6", stroke: "#555555", width: 0.4 });
  polygon([pB4, pB3, pF3, pF4], { fill: "#c8c8c8", stroke: "#555555", width: 0.4 });
  // Cresta superiore del dente
  polygon([pB2, pB3, pF3, pF2], { fill: "#ececec", stroke: "#444444", width: 0.45 });
  // Faccia anteriore del dente
  polygon([pF1, pF2, pF3, pF4], { fill: "#e0e0e0", stroke: "#444444", width: 0.45 });
}

// Corpo frontale conico (corona + incavo + mozzo, interrotti nello spaccato 18°-126°)
const buildArcPts = (x, r, aStart, aEnd, steps) => {
  const pts = [];
  for (let i = 0; i <= steps; i++) {
    pts.push(ringPt(x, r, lerp(aStart, aEnd, i / steps)));
  }
  return pts;
};

const aCut1 = 18;
const aCut2 = 128;
const webOuter = buildArcPts(xFront, rRootFront, aCut2, 360 + aCut1, 48);
const webInner = buildArcPts(xFront, rHub, 360 + aCut1, aCut2, 32);
polygon(webOuter.concat(webInner), { fill: "#ededed", stroke: "#444444", width: 0.55 });

const hubOuter = buildArcPts(xFront, rHub, aCut2, 360 + aCut1, 32);
const borePts = buildArcPts(xFront, rBore, 360 + aCut1, aCut2, 24);
polygon(hubOuter.concat(borePts), { fill: "#dfdfdf", stroke: "#444444", width: 0.55 });

// Superficie interna del foro
const boreBack = buildArcPts(xBack, rBore, 180, 360, 20);
const boreFront = buildArcPts(xFront, rBore, 360, 180, 20);
polygon(boreBack.concat(boreFront), { fill: "#cccccc", stroke: "#555555", width: 0.45 });

// Piani di taglio dello spaccato (superiore aCut1 e inferiore aCut2)
polygon([
  ringPt(xBack, rBore, aCut1),
  ringPt(xBack, rOutBack, aCut1),
  ringPt(xFront, rOutFront, aCut1),
  ringPt(xFront, rBore, aCut1)
], { fill: "#d8d8d8", stroke: "#333333", width: 0.55 });

polygon([
  ringPt(xBack, rBore, aCut2),
  ringPt(xBack, rOutBack, aCut2),
  ringPt(xFront, rOutFront, aCut2),
  ringPt(xFront, rBore, aCut2)
], { fill: "#e8e8e8", stroke: "#333333", width: 0.55 });

// Dente inferiore esposto su cui agisce la forza W
const pToothBase = ringPt(0.05, 1.48, 118);
polygon([
  ringPt(xBack, 1.48, 128),
  ringPt(xBack, 1.88, 128),
  ringPt(xFront, 1.38, 128),
  ringPt(xFront, 1.08, 128)
], { fill: "#f2f2f2", stroke: "#333333", width: 0.5 });

// Assi x, y, z del pignone 3D
line(Pc(0, -1.1, 0), Pc(0, 2.75, 0), ST_THIN);
line(Pc(-0.75, 0, 0), Pc(3.10, 0, 0), ST_THIN);
line(Pc(0, 0, -0.75), Pc(0, 0, 1.25), ST_THIN);

// Scatola 3D di scomposizione della forza W
const P0 = Pc(0.92, -0.58, 1.56); // punto di applicazione sul dente medio
const dWa = 0.88;
const dWr = 0.68;
const dWt = 2.15;

const v000 = Pc(0.92, -0.58, 1.56);
const v100 = Pc(0.92 - dWa, -0.58, 1.56);
const v001 = Pc(0.92, -0.58, 1.56 + dWr);
const v101 = Pc(0.92 - dWa, -0.58, 1.56 + dWr);

const v010 = Pc(0.92, -0.58 + dWt, 1.56);
const v110 = Pc(0.92 - dWa, -0.58 + dWt, 1.56);
const v011 = Pc(0.92, -0.58 + dWt, 1.56 + dWr);
const v111 = Pc(0.92 - dWa, -0.58 + dWt, 1.56 + dWr);

// Spigoli tratteggiati del parallelepipedo
const boxEdges = [
  [v100, v101], [v001, v101],
  [v010, v110], [v010, v011], [v110, v111], [v011, v111],
  [v100, v110], [v001, v011], [v101, v111],
  [v101, v000]
];
for (const [a, b] of boxEdges) {
  line(a, b, ST_DASH);
}

// Vettori forza W, Wt, Wa, Wr
arrow(v010, v000, ST_FORCE);
arrow(v100, v000, ST_FORCE);
arrow(v001, v000, ST_FORCE);
arrow(v111, v000, ST_FORCE);

// Archi angoli phi (in alto tra W e Wt) e gamma (in basso tra Wr e diagonale)
const aWt = deg(Math.atan2(v010[1] - v000[1], v010[0] - v000[0]));
const aW = deg(Math.atan2(v111[1] - v000[1], v111[0] - v000[0]));
arc(v000[0], v000[1], 1.48, aWt, aW, ST_THIN);

const aWr = deg(Math.atan2(v001[1] - v000[1], v001[0] - v000[0]));
const aDiag = deg(Math.atan2(v101[1] - v000[1], v101[0] - v000[0]));
arc(v000[0], v000[1], 0.44, aDiag, aWr, ST_THIN);

// Quota r_av (raggio medio lungo z)
const pRav1 = Pc(2.35, 0, 0);
const pRav2 = Pc(2.35, 0, 1.56);
line(Pc(0.92, -0.58, 1.56), Pc(2.65, -0.58, 1.56), ST_THIN);
arrow(pRav1, pRav2, { ...ST_DIM, head: "both" });

// Etichette pannello destro
label("$y$", Pc(0, 2.75, 0), { anchor: "right", dx: 0.06, size: 7.5 });
label("$x$", Pc(3.10, 0, 0), { anchor: "right", dx: 0.06, size: 7.5 });
label("$z$", Pc(0, 0, 1.25), { anchor: "right", dx: 0.06, size: 7.5 });

label("$F_t$", mid(v010, v000, 0.16), { anchor: "right", dx: 0.08, size: 8.5 });
label("$F$", mid(v111, v000, 0.18), { anchor: "left", dx: -0.08, size: 8.5 });
label("$F_a$", mid(v100, v000, 0.45), { anchor: "above-left", dx: -0.04, dy: 0.04, size: 8.5 });
label("$F_r$", mid(v001, v000, 0.45), { anchor: "above-right", dx: 0.04, dy: 0.04, size: 8.5 });
label("$alpha$", polar(1.62, (aWt + aW) / 2, v000), { anchor: "center", size: 8.0 });
label("$gamma$", polar(0.62, (aDiag + aWr) / 2, v000), { anchor: "below-right", dx: 0.06, dy: -0.04, size: 8.0 });
label('$r_("av")$', mid(pRav1, pRav2), { anchor: "above-right", dx: 0.06, dy: 0.04, size: 8.5 });
```)

// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const R = 1.55;
const beltThick = 0.25;
const beltHalfDeg = 22;
const M = 0.98;
const alphaDeg = 30;
const rAlpha = R + 0.30;
const rSym = 0.105;

const red = "#b82e24";
const beltFill = "#fbf4c2";

function annulusSector(cx, cy, rIn, rOut, a0, a1, opts) {
  const pts = [];
  for (const a of linspace(a0, a1, 32)) pts.push(polar(rIn, a, [cx, cy]));
  for (const a of linspace(a1, a0, 32)) pts.push(polar(rOut, a, [cx, cy]));
  return polygon(pts, opts);
}

function drawDiagram(cx, isTimeZero) {
  const c = [cx, 0];

  // Fasce di avvolgimento
  annulusSector(cx, 0, R - beltThick, R, 180 - beltHalfDeg, 180 + beltHalfDeg, {
    fill: beltFill,
    stroke: "#000000",
    width: 0.7,
  });
  annulusSector(cx, 0, R - beltThick, R, -beltHalfDeg, beltHalfDeg, {
    fill: beltFill,
    stroke: "#000000",
    width: 0.7,
  });

  // Circonferenza principale e asse orizzontale
  circle(c, R, { stroke: "#000000", width: 1, fill: null });
  line(cx - R - 0.55, 0, cx + R + 0.35, 0, {
    stroke: "#000000",
    width: 0.5,
    dash: "dash-dotted",
  });

  // Conduttori di andata e ritorno
  const rMid = R - beltThick / 2;
  const pLeft = [cx - rMid, 0];
  const pRight = [cx + rMid, 0];

  circle(pLeft, rSym, { fill: beltFill, stroke: red, width: 0.9 });
  circle(pLeft, 0.032, { fill: red, stroke: null });

  circle(pRight, rSym, { fill: beltFill, stroke: red, width: 0.9 });
  line(polar(rSym, 45, pRight), polar(rSym, 225, pRight), { stroke: red, width: 0.9 });
  line(polar(rSym, 135, pRight), polar(rSym, 315, pRight), { stroke: red, width: 0.9 });

  // Arco angolo alpha
  arcArrow(cx, 0, rAlpha, 180, 180 + alphaDeg, {
    stroke: "#000000",
    width: 0.85,
    headSize: 0.12,
    headAngle: 22,
  });
  label("$alpha$", polar(rAlpha + 0.12, 180 + alphaDeg / 2, c), {
    anchor: "left",
    size: 9,
    color: "#000000",
  });

  // Vettori di campo
  const arrowOpts = { stroke: red, width: 1.1, headSize: 0.13, headAngle: 22 };
  if (isTimeZero) {
    const dx = 0.065;
    arrow([cx - dx, 0], [cx - dx, -M], arrowOpts);
    arrow([cx + dx, 0], [cx + dx, -M], arrowOpts);
    const tipH = [cx, -2 * M];
    arrow(c, tipH, arrowOpts);
    label("$overline(H)_t$", tipH, { anchor: "below", dy: -0.06, size: 9, color: red });

    arcArrow(cx, 0, 0.48, -132, -48, {
      head: "both",
      stroke: "#000000",
      width: 0.85,
      headSize: 0.11,
      headAngle: 22,
    });
    label("$-omega$", polar(0.56, -142, c), { anchor: "left", size: 9, color: "#000000" });
    label("$omega$", polar(0.56, -38, c), { anchor: "right", size: 9, color: "#000000" });

    label("$t = 0$", [cx + 1.25, -1.35], { anchor: "below-right", size: 9, color: "#000000" });
  } else {
    const pV1 = polar(M, -90 - alphaDeg, c);
    const pV2 = polar(M, -90 + alphaDeg, c);
    const tipH = [cx, -2 * M * Math.cos(rad(alphaDeg))];

    line(pV1, tipH, { stroke: red, width: 0.55 });
    line(pV2, tipH, { stroke: red, width: 0.55 });

    arrow(c, pV1, arrowOpts);
    arrow(c, pV2, arrowOpts);
    arrow(c, tipH, arrowOpts);
    label("$overline(H)_t$", tipH, { anchor: "below", dy: -0.06, size: 9, color: red });

    arcArrow(cx, 0, 0.52, -130, -50, {
      head: "both",
      stroke: "#000000",
      width: 0.85,
      headSize: 0.11,
      headAngle: 22,
    });
    label("$-omega$", polar(0.58, -144, c), { anchor: "left", size: 9, color: "#000000" });
    label("$omega$", polar(0.58, -36, c), { anchor: "right", size: 9, color: "#000000" });

    label("$t = alpha / omega$", [cx + 1.25, -1.30], {
      anchor: "below-right",
      size: 9,
      color: "#000000",
    });
  }
}

drawDiagram(-2.45, true);
drawDiagram(2.45, false);
```)

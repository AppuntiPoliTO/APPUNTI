// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const R = 2.0;
const y0 = 1.2;
const xStar = 2.0;
const xDelta = 6.9;

const resLen = 1.08;
const resThick = 0.42;
const rNode = 0.065;
const rTerm = 0.075;

const COL_BLACK = "#000000";
const ST_WIRE = { stroke: COL_BLACK, width: 1.0 };
const ST_COMP = { stroke: COL_BLACK, width: 1.0, fill: "white" };
const ST_NODE = { stroke: COL_BLACK, width: 1.0, fill: COL_BLACK };
const ST_TERM = { stroke: COL_BLACK, width: 1.0, fill: "white" };

// --- Helper resistore lungo un segmento ---
function resistorBetween(p1, p2) {
  line(p1, p2, ST_WIRE);
  const m = mid(p1, p2);
  const ang = deg(Math.atan2(p2[1] - p1[1], p2[0] - p1[0]));
  group(() => {
    translate(m[0], m[1]);
    rotate(ang);
    rect(-resLen / 2, -resThick / 2, resLen, resThick, ST_COMP);
  });
  return m;
}

// --- Geometria stella (sinistra) ---
const Os = [xStar, y0];
const As = polar(R, 90, Os);
const Bs = polar(R, -30, Os);
const Cs = polar(R, 210, Os);

resistorBetween(Os, As);
resistorBetween(Os, Bs);
resistorBetween(Os, Cs);

circle(Os, rNode, ST_NODE);
circle(As, rTerm, ST_TERM);
circle(Bs, rTerm, ST_TERM);
circle(Cs, rTerm, ST_TERM);

// --- Geometria triangolo (destra) ---
const Od = [xDelta, y0];
const Ad = polar(R, 90, Od);
const Bd = polar(R, -30, Od);
const Cd = polar(R, 210, Od);

resistorBetween(Ad, Bd);
resistorBetween(Bd, Cd);
resistorBetween(Cd, Ad);

circle(Ad, rTerm, ST_TERM);
circle(Bd, rTerm, ST_TERM);
circle(Cd, rTerm, ST_TERM);

// --- Etichette stella ---
const labOff = resThick / 2 + 0.16;

label("$A$", As, { anchor: "above", dy: 0.18, size: 9, color: COL_BLACK });
label("$B$", Bs, { anchor: "below-right", dx: 0.14, dy: -0.10, size: 9, color: COL_BLACK });
label("$C$", Cs, { anchor: "below-left", dx: -0.14, dy: -0.10, size: 9, color: COL_BLACK });
label("$O$", polar(0.24, 150, Os), { anchor: "above-left", size: 9, color: COL_BLACK });

label("$R_A$", [xStar + resThick / 2, mid(Os, As)[1]], { anchor: "right", dx: 0.18, size: 9, color: COL_BLACK });
label("$R_B$", perp(Os, Bs, labOff), { anchor: "above-right", size: 9, color: COL_BLACK });
label("$R_C$", perp(Os, Cs, -labOff), { anchor: "above-left", size: 9, color: COL_BLACK });

// --- Etichette triangolo ---
label("$A$", Ad, { anchor: "above", dy: 0.18, size: 9, color: COL_BLACK });
label("$B$", Bd, { anchor: "below-right", dx: 0.14, dy: -0.10, size: 9, color: COL_BLACK });
label("$C$", Cd, { anchor: "below-left", dx: -0.14, dy: -0.10, size: 9, color: COL_BLACK });

label("$R_(A B)$", perp(Ad, Bd, labOff), { anchor: "above-right", size: 9, color: COL_BLACK });
label("$R_(B C)$", [xDelta, Bd[1] - resThick / 2], { anchor: "below", dy: -0.18, size: 9, color: COL_BLACK });
label("$R_(C A)$", perp(Cd, Ad, labOff), { anchor: "above-left", size: 9, color: COL_BLACK });
```)

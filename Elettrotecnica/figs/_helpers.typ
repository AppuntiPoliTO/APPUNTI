// Helper per figure sicure e flag automatici (installato in figs/_helpers.typ)
#import "_index.typ": fig-registry
#import "@local/jsdraw:0.2.0": jsdraw

#let elec-prelude = ```js
const COL_NET  = "#000000";
const COL_I    = "#1f4e8c";
const COL_V    = "#8c3824";
const COL_WAVE = "#2e6b3e";
const COL_AUX  = "#666666";

const ST_WIRE   = { stroke: COL_NET, width: 1.0 };
const ST_COMP   = { stroke: COL_NET, width: 1.0, fill: "white" };
const ST_NODE   = { fill: COL_NET, stroke: null };
const ST_CURR   = { stroke: COL_I, width: 0.9, headSize: 0.16, headAngle: 25 };
const ST_VOLT   = { stroke: COL_V, width: 0.9, headSize: 0.16, headAngle: 25 };
const ST_SW_ARR = { stroke: COL_NET, width: 0.55, headSize: 0.14 };

// Generatore ideale di tensione (stile italiano uniforme, verticale)
function vsource(cx, cy, r = 0.36, plusTop = true) {
  circle(cx, cy, r, ST_COMP);
  line([cx, cy - r], [cx, cy + r], ST_WIRE);
  const py = plusTop ? cy + r + 0.16 : cy - r - 0.16;
  label("*+*", [cx - 0.24, py], { anchor: "center", size: 9, color: COL_V });
}

// Generatore ideale di corrente (stile italiano uniforme, verticale)
function isource(cx, cy, r = 0.36, up = true) {
  circle(cx, cy, r, ST_COMP);
  line([cx - r, cy], [cx + r, cy], ST_WIRE);
  const y1 = up ? cy + r + 0.08 : cy - r - 0.08;
  const y2 = up ? cy + r + 0.50 : cy - r - 0.50;
  arrow([cx, y1], [cx, y2], ST_CURR);
}

// Resistore a zig-zag (stile Lazzeroni), maschera il filo sottostante
function resistorZ(cx, cy, { horiz = true, len = 0.84, amp = 0.16, peaks = 6 } = {}) {
  const dx = len / peaks;
  const pts = [[-len / 2, 0]];
  for (let k = 0; k < peaks; k++) {
    pts.push([-len / 2 + (k + 0.5) * dx, (k % 2 === 0 ? 1 : -1) * amp]);
  }
  pts.push([len / 2, 0]);
  group(() => {
    translate(cx, cy);
    if (!horiz) rotate(90);
    rect(-len / 2 + 0.01, -amp - 0.04, len - 0.02, 2 * amp + 0.08, { fill: "white", stroke: null });
    polyline(pts, { stroke: COL_NET, width: 1.0, join: "miter", cap: "round" });
  });
}

function resistorZBetween(p1, p2, len = 1.08, amp = 0.19, peaks = 6) {
  line(p1, p2, ST_WIRE);
  const m = mid(p1, p2);
  const ang = deg(Math.atan2(p2[1] - p1[1], p2[0] - p1[0]));
  const dx = len / peaks;
  const pts = [[-len / 2, 0]];
  for (let k = 0; k < peaks; k++) {
    pts.push([-len / 2 + (k + 0.5) * dx, (k % 2 === 0 ? 1 : -1) * amp]);
  }
  pts.push([len / 2, 0]);
  group(() => {
    translate(m[0], m[1]);
    rotate(ang);
    rect(-len / 2 + 0.01, -amp - 0.04, len - 0.02, 2 * amp + 0.08, { fill: "white", stroke: null });
    polyline(pts, { stroke: COL_NET, width: 1.0, join: "miter", cap: "round" });
  });
  return m;
}
```.text

#let circuit-draw(unit: 1cm, code) = jsdraw(
  unit: unit,
  raw(elec-prelude + "\n" + code.text, lang: "js"),
)

#let fig-safe(body, max-h: 6cm, caption: none) = layout(size => {
  let m = measure(body)
  let kw = if m.width > 0pt { size.width / m.width } else { 1 }
  let kh = if m.height > 0pt { max-h / m.height } else { 1 }
  let k = calc.min(1, kw, kh)
  figure(scale(k * 100%, body, reflow: true), caption: caption)
})

#let img-flag(id, pagina: none, src: none, kind: none, desc: "", max-h: 6cm, caption: none) = {
  let cap = if caption != none { caption } else { none }
  if id in fig-registry {
    let entry = fig-registry.at(id)
    if entry.type == "typ" {
      fig-safe(include (entry.path), max-h: max-h, caption: cap)
    } else if entry.type == "png" {
      fig-safe(image(entry.path), max-h: max-h, caption: cap)
    }
  } else {
    block(
      width: 100%,
      inset: 8pt,
      radius: 3pt,
      fill: luma(248),
      stroke: (dash: "dashed", thickness: 0.7pt, paint: luma(140)),
    )[
      #text(size: 8.5pt, fill: luma(80))[
        *Figura da generare:* `#raw(id)`
        #if pagina != none [ (pag. #pagina)]
        #if desc != "" [ — #desc]
      ]
    ]
  }
}

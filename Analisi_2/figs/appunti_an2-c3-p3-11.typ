// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// circonferenza centrata nell'origine
group(() => {
  const r = 0.85;
  circle(0, 0, r, { stroke: "#1a5fb4", width: 0.95 });
  axes(-1.35, 1.35, -1.35, 1.45, {
    xStep: false,
    yStep: false,
    stroke: "#222222",
    width: 0.75,
    headSize: 0.13,
  });
});

// ellisse centrata nell'origine
group(() => {
  translate(4.8, 0);
  const a = 1.45;
  const b = 0.9;

  const ell = ellipse(0, 0, a, b, {
    fill: "#3584e426",
    stroke: "#1a5fb4",
    width: 0.95,
  });

  axes(-2.1, 2.1, -1.4, 1.65, {
    xStep: false,
    yStep: false,
    stroke: "#222222",
    width: 0.75,
    headSize: 0.13,
  });

  label("$a$", ell.east, { anchor: "below-right", dx: 0.06, dy: -0.06 });
  label("$b$", ell.north, { anchor: "above-left", dx: -0.08, dy: 0.06 });
  label("ellisse", [1.25, 1.35], { anchor: "above-right" });
  label("$x^2 / a^2 + y^2 / b^2 <= 1$", [0, -1.65], { anchor: "below" });
});
```)

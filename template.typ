#import "@preview/cetz:0.4.2"
#import "@preview/cetz:0.4.2": canvas, draw
#import "@preview/cetz-plot:0.1.3": plot

// ---------------------------------------------------------------
// Palette unificata della collana (Analisi · ECM · Meccanica dei Fluidi)
// ---------------------------------------------------------------
#let c-primario           = rgb("#1e3a5f") // Blu scuro: mappe, header tabelle, procedure
#let c-teorema            = rgb("#1d4ed8") // Blu accademico: dimostrazioni rigorose
#let c-attenzione         = rgb("#881337") // Bordeaux sobrio: attenzione / trappole d'esame
#let c-esame              = rgb("#1e3a5f") // Blu scuro: bordo nota d'esame e procedure
#let c-domanda            = rgb("#0f766e") // Verde petrolio (teal): badge, bordo sx e titolo domande d'esame
#let c-domanda-bg         = rgb("#f0fdfa") // Sfondo teal chiarissimo per domande ricorrenti
#let c-domanda-border     = rgb("#99f6e4") // Cornice sottile domande d'esame
#let c-neutro             = rgb("#475569") // Ardesia: didascalie, testatine, titoli esempi
#let c-tabella-head       = rgb("#1e3a5f")
#let c-tabella-head-text  = white
#let c-tabella-stripe     = rgb("#f8fafc")
#let c-tabella-stroke     = rgb("#cbd5e1")
#let c-tabella-accent     = rgb("#eef4f8")

// ---------------------------------------------------------------
// Palette unica per tutte le figure vettoriali (uniformata a MdF)
// ---------------------------------------------------------------
#let c-geo    = black                 // assi, pareti, quote
#let c-vel    = rgb("#8c3824")        // tangenti, asintoti, intorni e punti critici
#let c-norm   = rgb("#1f4e8c")        // curve f(x), grafici principali
#let c-forza  = rgb("#2e6b3e")        // maggioranti/minoranti, intervalli, forze
#let c-aux    = rgb("#666666")        // linee ausiliarie e di costruzione
#let c-fluido = rgb("#d0e1f9")        // riempimenti di aree e intervalli
#let c-riemp  = luma(230)             // riempimenti neutri

// ---------------------------------------------------------------
// Simboli e scorciatoie condivise di Analisi Matematica
// ---------------------------------------------------------------
#let circ       = sym.degree
#let varphi     = $phi.alt$
#let varepsilon = $epsilon$
#let qed        = $space square.filled$
#let dom        = $op("dom")$
#let intA       = $op("int")$
#let Fr         = $op("Fr")$
#let sgn        = $op("sgn")$
#let xbar       = $overline(x)$
#let Rbar       = $overline(RR)$
#let intsup     = $overline(integral)$
#let intinf     = $underline(integral)$
#let Re         = $op("Re")$
#let Im         = $op("Im")$

#let fit-box(body) = layout(size => {
  let m = measure(body)
  let k = if m.width > 0pt { calc.min(1, size.width / m.width) } else { 1 }
  scale(k * 100%, body, reflow: true)
})

// Sottolineatura discreta per ipotesi critiche (mai dentro trappole bordeaux)
#let ipotesi(body) = underline(
  stroke: 0.55pt + rgb("#64748b"),
  offset: 2pt,
  evade: true,
  body,
)

// Pillola compatta per data/sessione d'esame
#let _tag-pill(label) = box(
  fill: rgb("#f1f5f9"),
  stroke: 0.45pt + rgb("#cbd5e1"),
  inset: (x: 5pt, y: 1.8pt),
  radius: 2pt,
  text(size: 7.5pt, style: "italic", weight: "regular", fill: rgb("#475569"), label),
)

// Intestazione unificata per riquadri con eventuale tag d'esame anti-orfano
#let _box-header(titolo, col, tag: none) = block(
  width: 100%,
  above: 0pt,
  below: 0.72em,
  sticky: true,
  if tag == none {
    text(weight: "bold", fill: col)[#titolo.]
  } else {
    grid(
      columns: (1fr, auto),
      column-gutter: 8pt,
      align: (left + horizon, right + horizon),
      text(weight: "bold", fill: col)[#titolo.],
      _tag-pill(tag),
    )
  },
)

// Quadratino QED con spazio minimo non collassabile + allineamento a destra
#let _qed-mark = { h(0.6em, weak: false); h(1fr); box($square.filled$) }

// Inserisce il quadratino QED inline sull'ultima riga (senza spazi spurii né orfani)
#let _append-qed(body) = {
  if body.func() == [].func() and body.has("children") {
    let ch = body.children
    while ch.len() > 0 and (ch.last() == [ ] or ch.last() == parbreak()) {
      ch = ch.slice(0, -1)
    }
    if ch.len() == 0 {
      _qed-mark
    } else {
      let last = ch.last()
      let rest = ch.slice(0, -1).join()
      let f = last.func()
      if f == math.equation and last.has("block") and last.block == true {
        rest + block(
          breakable: false,
          width: 100%,
          above: 0.7em,
          below: 0pt,
          last + place(bottom + right, dy: -2pt, box($square.filled$)),
        )
      } else if f == list.item {
        rest + list.item(_append-qed(last.body))
      } else if f == enum.item {
        if last.has("number") {
          rest + enum.item(last.number, _append-qed(last.body))
        } else {
          rest + enum.item(_append-qed(last.body))
        }
      } else {
        rest + last + _qed-mark
      }
    }
  } else {
    body + _qed-mark
  }
}

// Etichetta discreta allineata a destra alla fine di sezione o blocco
#let tag-esame(label) = block(
  above: 0.15em,
  below: 0.55em,
  width: 100%,
  align(right, _tag-pill(label)),
)

// ---------------------------------------------------------------
// Riquadri semantici
// ---------------------------------------------------------------

// Box neutro: richiamo tecnico / osservazione matematica
#let nota(tag: none, body) = block(
  above: 1.15em,
  below: 1.15em,
  width: 100%,
  fill: rgb("#f8fafc"),
  stroke: (left: 2pt + rgb("#94a3b8")),
  inset: (x: 11pt, y: 10pt),
  radius: (right: 3pt),
  breakable: false,
  [
    #body
    #if tag != none {
      v(0.25em)
      align(right, _tag-pill(tag))
    }
  ],
)

// Box neutro con titolo: esempi svolti e controesempi
#let esempio(titolo: "Esempio", breakable: false, tag: none, body) = block(
  above: 1.15em,
  below: 1.15em,
  width: 100%,
  fill: rgb("#f8fafc"),
  stroke: (left: 2pt + rgb("#94a3b8")),
  inset: (x: 11pt, y: 10pt),
  radius: (right: 3pt),
  breakable: breakable,
  [
    #set list(spacing: 0.9em)
    #set enum(spacing: 0.9em)
    #_box-header(titolo, c-neutro, tag: tag)
    #body
  ],
)

// Box blu accademico: dimostrazioni rigorose (QED inline anti-orfano + tag in header)
#let dimostrazione(titolo: "Dimostrazione", breakable: true, tag: none, body) = block(
  above: 1.15em,
  below: 1.15em,
  width: 100%,
  fill: rgb("#f8fafc"),
  stroke: (left: 2pt + c-teorema),
  inset: (x: 11pt, y: 10pt),
  radius: (right: 3pt),
  breakable: breakable,
  [
    #_box-header(titolo, c-teorema, tag: tag)
    #_append-qed(body)
  ],
)

// Box blu scuro: nota d'esame, criteri di rigore e collegamenti alle prove
#let nota-esame(titolo: "Nota d'esame", tag: none, body) = block(
  above: 1.15em,
  below: 1.15em,
  width: 100%,
  fill: rgb("#f4f6f9"),
  stroke: (left: 2pt + c-esame),
  inset: (x: 11pt, y: 10pt),
  radius: (right: 3pt),
  breakable: false,
  [
    #_box-header(titolo, c-primario, tag: tag)
    #body
  ],
)

// Box blu scuro: procedura risolutiva
#let nota-metodo(titolo: "Procedura risolutiva", tag: none, body) = block(
  above: 1.15em,
  below: 1.15em,
  width: 100%,
  fill: rgb("#f4f6f9"),
  stroke: (left: 2pt + c-esame),
  inset: (x: 11pt, y: 10pt),
  radius: (right: 3pt),
  breakable: false,
  [
    #_box-header(titolo, c-primario, tag: tag)
    #body
  ],
)

// Box bordeaux sobrio: trappole d'esame ed errori frequenti (zero underline)
#let nota-attenzione(titolo: "Attenzione — Trappola d'esame", tag: none, body) = block(
  above: 1.15em,
  below: 1.15em,
  width: 100%,
  fill: rgb("#fdf8f8"),
  stroke: (left: 2pt + c-attenzione),
  inset: (x: 11pt, y: 10pt),
  radius: (right: 3pt),
  breakable: false,
  [
    #_box-header(titolo, c-attenzione, tag: tag)
    #body
  ],
)

#let domanda-esame(numero: none, tag: none, domanda) = block(
  above: 1.3em,
  below: 0.65em,
  width: 100%,
  fill: c-domanda-bg,
  stroke: (
    left: 2.6pt + c-domanda,
    top: 0.6pt + c-domanda-border,
    right: 0.6pt + c-domanda-border,
    bottom: 0.6pt + c-domanda-border,
  ),
  inset: (x: 10pt, y: 8pt),
  radius: (right: 3pt),
  breakable: false,
  sticky: true,
  [
    #let badge = if numero == none [DOMANDA D'ESAME] else [DOMANDA D'ESAME \##numero]
    #grid(
      columns: (1fr, auto),
      align: (left + horizon, right + horizon),
      box(
        fill: c-domanda,
        inset: (x: 5pt, y: 2pt),
        radius: 2pt,
        text(size: 7.2pt, weight: "bold", fill: white, badge),
      ),
      if tag != none { _tag-pill(tag) },
    )
    #v(0.26em)
    #text(weight: "bold", fill: c-domanda)[#domanda]
  ],
)

// Scheda decisionale compatta
#let mappa-decisionale(titolo, body) = block(
  above: 0.9em,
  below: 0.9em,
  width: 100%,
  fill: rgb("#f8fafc"),
  stroke: 0.6pt + rgb("#cbd5e1"),
  radius: 3pt,
  clip: true,
  breakable: false,
  [
    #block(
      width: 100%,
      fill: c-primario,
      inset: (x: 8.5pt, y: 5pt),
      above: 0pt,
      below: 0pt,
      text(size: 9.5pt, weight: "bold", fill: white)[#titolo],
    )
    #block(
      width: 100%,
      inset: 8.5pt,
      above: 0pt,
      below: 0pt,
      text(size: 9.5pt, body),
    )
  ],
)

// ---------------------------------------------------------------
// Frontespizio e Guida alla lettura (titoli e filetti NERI)
// ---------------------------------------------------------------
#let frontespizio() = {
  align(center)[
    #v(0.1cm)
    #line(length: 100%, stroke: 1.4pt + black)
    #v(0.25cm, weak: true)
    #text(size: 20pt, weight: "bold", fill: black)[Appunti di Analisi Matematica] \
    #v(0.2cm, weak: true)
    #text(size: 11.5pt, style: "italic", fill: c-neutro)[Corso della Prof.ssa Luisa Mazzi] \
    #v(0.18cm, weak: true)
    #line(length: 100%, stroke: 0.6pt + black)
    #v(0.25cm, weak: true)

    #grid(
      columns: (1fr, 1fr),
      align(left)[
        *Autori:* \
        Marco Vicari \
        Federico Toro
      ],
      align(right)[
        *Istituzione:* \
        Politecnico di Torino \
        #text(size: 9pt, fill: c-neutro)[Anno Accademico 2025/2026]
      ],
    )
    #v(0.18cm)
  ]
}

#let swatch(col, label) = box[
  #box(width: 7.5pt, height: 7.5pt, fill: col, stroke: 0.35pt + rgb("#94a3b8"), radius: 1.5pt, baseline: 10%) #h(2.5pt)#label
]

#let guida-lettura() = {
  block(
    width: 100%,
    fill: rgb("#f8fafc"),
    stroke: 0.65pt + rgb("#cbd5e1"),
    inset: 9pt,
    radius: 3pt,
    breakable: false,
    [
      #set par(justify: false, leading: 0.52em)
      #text(size: 10.5pt, weight: "bold", fill: black)[Guida alla lettura e convenzioni del corso]
      #v(0.25em)
      #set text(size: 9pt)
      Questo volume raccoglie la trattazione completa di *Analisi Matematica*, integrando teoria, dimostrazioni rigorose, esempi e richiami diretti dai temi d'esame e dai feedback ufficiali del corso.
      #v(0.35em)
      - *Codifica visiva del testo:* *grassetto* = concetto chiave o enunciato; _corsivo_ = termine definito o ipotesi rilevante; #ipotesi[sottolineatura grigia] = ipotesi di validità da verificare prima di applicare un teorema.
      - *Riquadri:* #swatch(rgb("#94a3b8"), [*bordo grigio*]) = _Nota / Esempio_; #swatch(c-teorema, [*bordo blu*]) = _Dimostrazione_; #swatch(c-domanda, [*riquadro verde petrolio*]) = _Domanda ricorrente d'esame_ (con pillola sessione nell'intestazione); #swatch(c-attenzione, [*bordo bordeaux*]) = _Attenzione / Trappola d'esame_; #swatch(c-primario, [*bordo blu scuro*]) = _Nota d'esame / Procedura_; #swatch(c-primario, [*intestazione piena blu scuro*]) = _Mappa decisionale_.
      - *Codice cromatico delle figure:* #swatch(c-geo, [assi, pareti e quote]) · #swatch(c-norm, [curve $f(x)$ e grafici]) · #swatch(c-vel, [tangenti, asintoti e intorni]) · #swatch(c-forza, [confronti e intervalli]) · #swatch(c-fluido, [aree integrali]).
      - *Convenzioni di notazione:* $Rbar = RR union {-infinity, +infinity}$, $dom f$ dominio di $f$, $xbar$ punto di accumulazione nei limiti, $x_0$ punto di derivazione/sviluppo o singolarità, $B_delta (xbar)$ intorno di raggio $delta$, $log$ logaritmo naturale, $dif x$ differenziale diritto, $C^k (I)$ classe delle funzioni derivabili $k$ volte con derivata continua su $I$.
    ],
  )
}

// ---------------------------------------------------------------
// Regole tipografiche condivise (usate sia da `setup` che da `conf`)
// ---------------------------------------------------------------
#let _regole-base(body, chapter-offset: 0) = {
  set page(
    paper: "a4",
    margin: (top: 2.0cm, bottom: 1.85cm, x: 2.15cm),
    numbering: "1",
    number-align: bottom + right,
    header: context {
      let pg = counter(page).get().first()
      let here-pg = here().page()
      let starts-ch = query(heading.where(level: 1)).any(h => h.location().page() == here-pg)
      if pg <= 1 or starts-ch { return }
      let prev = query(selector(heading.where(level: 1)).before(here()))
      if prev.len() == 0 { return }
      let cur = prev.last()
      if cur.body == [Indice] { return }
      set text(size: 9.5pt, fill: c-neutro)
      stack(
        spacing: 3pt,
        grid(
          columns: (1fr, 1fr),
          align(left)[_Appunti di Analisi Matematica_],
          align(right)[#cur.body],
        ),
        line(length: 100%, stroke: 0.4pt + luma(205)),
      )
    },
  )

  set text(size: 10pt, lang: "it", region: "IT", fill: black)
  set par(justify: true, leading: 0.72em, spacing: 1.05em)
  set list(spacing: 0.65em, indent: 0.4em)
  set enum(spacing: 0.65em, indent: 0.4em)
  set figure(numbering: none, supplement: [Figura], gap: 0.75em)
  show figure.caption: set text(size: 9.5pt, style: "italic", fill: c-neutro)

  set table(
    stroke: 0.45pt + c-tabella-stroke,
    inset: (x: 7pt, y: 6.5pt),
  )
  show table: set text(top-edge: "bounds", bottom-edge: "bounds")
  show table: set par(leading: 0.65em, spacing: 0.75em)
  // Equazioni senza numerino visivo (coerente con template di riferimento)
  set math.equation(numbering: n => numbering("(1.1)", counter(heading).get().first(), n))
  show math.equation.where(block: true): set block(above: 1.15em, below: 1.15em)
  show math.equation.where(block: true): it => {
    if it.numbering == none { it } else { math.equation(block: true, numbering: none, it.body) }
  }

  // Numerazione gerarchica fino al 3° livello (con offset per Capitolo 0); 4° livello senza numero
  set heading(numbering: (..nums) => {
    let a = nums.pos()
    if a.len() == 0 { "" } else {
      let first = calc.max(0, a.first() - chapter-offset)
      (str(first), ..a.slice(1).map(str)).join(".")
    }
  })
  show heading.where(level: 4): set heading(numbering: none)

  // Stile Capitolo (=): rigorosamente NERO (etichetta, titolo, filetto)
  show heading.where(level: 1): it => {
    if it.numbering == none { return it }
    pagebreak(weak: true)
    counter(math.equation).update(0)
    v(0.35cm)
    block(width: 100%, below: 0.95em, sticky: true, {
      text(size: 9pt, fill: black, weight: "semibold", tracking: 0.1em)[
        CAPITOLO #context str(calc.max(0, counter(heading).get().first() - chapter-offset))
      ]
      v(0.12em)
      text(size: 17pt, weight: "bold", fill: black, it.body)
      v(-0.15em)
      line(length: 100%, stroke: 0.8pt + black)
    })
  }

  show heading.where(level: 2): set text(size: 12.5pt, weight: "bold", fill: black)
  show heading.where(level: 2): set block(above: 1.75em, below: 0.85em, sticky: true)

  show heading.where(level: 3): set text(size: 11pt, weight: "semibold", fill: black)
  show heading.where(level: 3): set block(above: 1.35em, below: 0.65em, sticky: true)

  show heading.where(level: 4): set text(size: 10.5pt, style: "italic", weight: "semibold", fill: black)
  show heading.where(level: 4): set block(above: 1.0em, below: 0.5em, sticky: true)

  body
}

// Setup completo per il documento principale (`#show: setup`)
// Setup completo per il documento principale (`#show: setup`)
#let setup(body) = {
  show: _regole-base.with(chapter-offset: 1)

  frontespizio()

  show outline.entry.where(level: 1): it => {
    v(0.4em, weak: true)
    strong(
      link(
        it.element.location(),
        it.indented(it.prefix(), it.body() + h(1fr) + it.page()),
      ),
    )
  }
  show outline.entry.where(level: 2): set block(above: 0.22em)
  show outline: it => {
    set par(leading: 0.72em)
    show heading: set block(below: 0.75em)
    it
  }
  outline(title: [Indice], indent: 1.4em, depth: 2)

  v(0.5cm)
  guida-lettura()
  pagebreak()

  body
}

// Retrocompatibilità per compilazione standalone dei singoli capitoli (`#show: conf`)
#let conf(body) = {
  show: _regole-base.with(chapter-offset: 0)
  body
}

// ---------------------------------------------------------------
// Helper grafici e derivazioni condivisi
// ---------------------------------------------------------------
#let dida(body) = align(center, text(size: 9pt, fill: c-neutro, body))

// Helper atomico per figure con didascalia (impedisce la separazione tra pagine)
#let fig-plot(canvas, caption: none) = block(breakable: false, width: 100%, above: 0.9em, below: 0.9em)[
  #align(center)[#canvas]
  #if caption != none [
    #v(0.3em)
    #dida(caption)
  ]
]

#let figrid(
  testo,
  figura,
  columns: (1fr, 1fr),
  gutter: 1.6em,
  figura-a-sinistra: false,
) = {
  let adattata = layout(size => {
    let w = measure(figura).width
    if w > size.width { scale(size.width / w * 100%, reflow: true, figura) } else { figura }
  })
  let (t, f) = (left + horizon, center + horizon)
  grid(
    columns: columns,
    column-gutter: gutter,
    align: if figura-a-sinistra { (f, t) } else { (t, f) },
    ..if figura-a-sinistra { (adattata, testo) } else { (testo, adattata) },
  )
}

#let freccia(a, b, col: c-geo, sp: 0.8pt) = draw.line(
  a, b, stroke: sp + col, mark: (end: "stealth", fill: col),
)

#let quota(a, b, col: c-geo) = draw.line(
  a, b, stroke: 0.7pt + col,
  mark: (start: "stealth", end: "stealth", fill: col),
)

#let etichetta(pos, body, col: c-geo, anchor: "center", bg: none) = draw.content(
  pos,
  block(fill: bg, inset: if bg != none { 1.5pt } else { 0pt }, text(size: 9pt, fill: col, body)),
  anchor: anchor,
)

#let sezione-tratteggiata(x, y0, y1) = draw.line(
  (x, y0), (x, y1),
  stroke: (paint: c-aux, thickness: 0.8pt, dash: "dashed"),
)

#let passo(t) = {
  let spieg = text(size: 8pt, fill: c-aux, t)
  $quad limits(stretch(arrow.r.double, size: #(100% + 1.2em)))^display(#spieg) quad$
}

#let tappa(t) = {
  text(weight: "bold", t)
}

#let motivo(t) = text(size: 9.5pt, fill: c-aux, t)

#let stile-plot(zero: $0$) = draw.set-style(
  axes: (
    stroke: 0.75pt + c-geo,
    tick: (
      stroke: 0.55pt + c-geo,
      length: 0.14cm,
      label: (offset: 0.12cm),
    ),
    label: (offset: 0.12cm),
    padding: 0.12cm,
    overshoot: 0.38cm,
    shared-zero: zero,
  ),
  legend: (
    stroke: 0.5pt + c-tabella-stroke,
    fill: rgb(255, 255, 255, 235),
    padding: 0.14,
    item: (spacing: 0.08, preview: (width: 0.55, margin: 0.12)),
  ),
)

#let punto-plot(pts, fill: c-vel, stroke: 0.9pt + c-vel, size: 0.16) = plot.add(
  pts,
  mark: "o",
  mark-size: size,
  mark-style: (fill: fill, stroke: stroke),
  style: (stroke: none),
)

#import "@preview/cetz:0.3.4": canvas, draw

// ---------------------------------------------------------------
// Palette unificata della collana (Analisi 2 · ECM · Meccanica dei Fluidi)
// ---------------------------------------------------------------
#let c-primario           = rgb("#1e3a5f") // Blu ardesia: mappe, header tabelle, titoli note d'esame
#let c-teorema            = rgb("#334155") // Unificato con c-esame (ardesia)
#let c-attenzione         = rgb("#881337") // Bordeaux sobrio: attenzione / trappole d'esame
#let c-esame              = rgb("#334155") // Ardesia scuro: bordo nota d'esame
#let c-domanda            = rgb("#0c5a78") // Blu petrolio: badge, bordo sx e titolo domande d'esame
#let c-domanda-bg         = rgb("#e9f1fb") // Sfondo azzurro traslucido per domande ricorrenti
#let c-domanda-border     = rgb("#9ec6da") // Cornice sottile domande d'esame
#let c-neutro             = rgb("#475569") // Ardesia: didascalie, testatine
#let c-tabella-head       = rgb("#1e3a5f")
#let c-tabella-head-text  = white
#let c-tabella-stripe     = rgb("#f8fafc")
#let c-tabella-stroke     = rgb("#cbd5e1")
#let c-tabella-accent     = rgb("#eef4f8")

// ---------------------------------------------------------------
// Palette unica per tutte le figure vettoriali di MdF (da template.typ)
// ---------------------------------------------------------------
#let c-geo    = black                 // pareti, assi, quote
#let c-vel    = rgb("#8c3824")        // velocità e profili di velocità
#let c-norm   = rgb("#1f4e8c")        // versori normali e curve secondarie
#let c-forza  = rgb("#2e6b3e")        // sforzi, forze, gradienti di pressione
#let c-aux    = rgb("#666666")        // linee ausiliarie e di costruzione
#let c-fluido = rgb("#d0e1f9")        // riempimento di fluido (serbatoi, piezometri)
#let c-riemp  = luma(230)             // riempimento di solidi (piastre, corpi)

// Alias FMS (stessi colori, nomi della meccanica strutturale)
#let c-carico = c-vel                 // carichi applicati: forze, coppie, distribuiti
#let c-reaz   = c-norm                // reazioni vincolari, normali, curve di confronto
#let c-tens   = c-forza               // tensioni sigma e tau, diagrammi delle CdS
#let c-diag   = c-fluido              // riempimento dei diagrammi

// ---------------------------------------------------------------
// Simboli e scorciatoie condivise
// ---------------------------------------------------------------
#let circ = sym.degree
#let varphi = $phi$
#let varepsilon = $epsilon$
#let Rey = math.upright("Re")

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

// Etichetta discreta allineata a destra alla fine di sezione o esercizio
#let tag-esame(label) = block(
  above: 0.15em,
  below: 0.55em,
  width: 100%,
  align(
    right,
    box(
      fill: rgb("#f1f5f9"),
      stroke: 0.45pt + rgb("#cbd5e1"),
      inset: (x: 5pt, y: 1.8pt),
      radius: 2pt,
      text(size: 7.5pt, style: "italic", fill: rgb("#475569"), label),
    ),
  ),
)

// ---------------------------------------------------------------
// Riquadri semantici
// ---------------------------------------------------------------

// Box neutro: richiamo tecnico / osservazione fisica
#let nota(body) = block(
  width: 100%,
  fill: rgb("#f8fafc"),
  stroke: (left: 2pt + rgb("#94a3b8")),
  inset: 8pt,
  radius: (right: 3pt),
  breakable: false,
  body,
)

// Box ardesia/blu: nota d'esame e collegamenti alle prove
#let nota-esame(titolo: "Nota d'esame", body) = block(
  width: 100%,
  fill: rgb("#f4f6f9"),
  stroke: (left: 2pt + c-esame),
  inset: 8pt,
  radius: (right: 3pt),
  breakable: false,
  [
    #text(weight: "bold", fill: c-primario)[#titolo.] #body
  ],
)

// Box unificato ardesia/blu: procedura risolutiva
#let nota-metodo(titolo: "Procedura risolutiva", body) = block(
  width: 100%,
  fill: rgb("#f4f6f9"),
  stroke: (left: 2pt + c-esame),
  inset: 8pt,
  radius: (right: 3pt),
  breakable: false,
  [
    #text(weight: "bold", fill: c-primario)[#titolo.] #body
  ],
)

// Box bordeaux sobrio: trappole d'esame ed errori frequenti (zero underline)
#let nota-attenzione(titolo: "Attenzione — Trappola d'esame", body) = block(
  width: 100%,
  fill: rgb("#fdf8f8"),
  stroke: (left: 2pt + c-attenzione),
  inset: 8pt,
  radius: (right: 3pt),
  breakable: false,
  [
    #text(weight: "bold", fill: c-attenzione)[#titolo.] #body
  ],
)

// Box dedicato alle domande ricorrenti di teoria (senza risposta interna; posto subito sopra la trattazione)
#let domanda-esame(numero: none, domanda) = block(
  width: 100%,
  fill: c-domanda-bg,
  stroke: (
    left: 2.6pt + c-domanda,
    top: 0.6pt + c-domanda-border,
    right: 0.6pt + c-domanda-border,
    bottom: 0.6pt + c-domanda-border,
  ),
  inset: (x: 8pt, y: 6.5pt),
  radius: (right: 3pt),
  breakable: false,
  sticky: true,
  [
    #let badge = if numero == none [DOMANDA D'ESAME] else [DOMANDA D'ESAME \##numero]
    #box(
      fill: c-domanda,
      inset: (x: 5pt, y: 2pt),
      radius: 2pt,
      text(size: 7.2pt, weight: "bold", fill: white, badge),
    )
    #v(0.26em)
    #text(weight: "bold", fill: c-domanda)[#domanda]
  ],
)

// Scheda decisionale compatta
#let mappa-decisionale(titolo, body) = block(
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
    #v(0.2cm)
    #line(length: 100%, stroke: 1.4pt + black)
    #v(0.35cm, weak: true)
    #text(size: 20pt, weight: "bold", fill: black)[Appunti di Fondamenti di Meccanica Strutturale] \
    #v(0.25cm, weak: true)
    #text(size: 11.5pt, style: "italic", fill: c-neutro)[Corso dei Proff. Delprete e Firrone] \
    #v(0.2cm, weak: true)
    #line(length: 100%, stroke: 0.6pt + black)
    #v(0.35cm, weak: true)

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
    #v(0.25cm)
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
      Questo volume raccoglie la trattazione di *Fondamenti di Meccanica Strutturale* in forma compatta, con le domande ricorrenti d'esame all'interno dei rispettivi capitoli.
      #v(0.35em)
      - *Codifica visiva del testo:* *grassetto* = concetto chiave o grandezza fisica; _corsivo_ = termine appena definito o ipotesi (_isotropo_, _lineare elastico_, _piccoli spostamenti_); #ipotesi[sottolineatura grigia] = ipotesi di validità da verificare prima di applicare un'equazione.
      - *Riquadri:* #swatch(rgb("#94a3b8"), [*grigio*]) = _Nota fisica / richiamo_; #swatch(c-esame, [*ardesia*]) = _Nota d'esame e procedura_; #swatch(c-domanda, [*blu petrolio*]) = _Domanda ricorrente di teoria_ (posta subito sopra la trattazione che vi risponde); #swatch(c-attenzione, [*bordeaux*]) = _Attenzione / Trappola d'esame_; #swatch(c-primario, [*blu ardesia*]) = _Mappa decisionale_.
      - *Codice cromatico delle figure:* #swatch(c-geo, [travi, sezioni, vincoli e quote]) · #swatch(c-carico, [carichi applicati]) · #swatch(c-reaz, [reazioni vincolari e normali]) · #swatch(c-tens, [tensioni e diagrammi delle CdS]) · #swatch(c-diag, [riempimento dei diagrammi]).
      - *Convenzioni di notazione:* asse della trave $x$, sezione nel piano $y$-$z$; caratteristiche di sollecitazione $N$, $T_y$, $T_z$, $M_t$, $M_(f y)$, $M_(f z)$; tensioni $sigma_(x x)$, $tau_(x y)$; deformazioni $epsilon_(x x)$, $gamma_(x y)$; costanti elastiche $E$, $G$, $nu$; momenti d'inerzia $I_y$, $I_z$, $I_p$, $I_t$.
    ],
  )
}

// ---------------------------------------------------------------
// Regole tipografiche condivise (usate sia da `setup` che da `conf`)
// ---------------------------------------------------------------
#let _regole-base(body) = {
  set page(
    paper: "a4",
    margin: (top: 1.85cm, bottom: 1.65cm, x: 1.5cm),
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
      set text(size: 8.5pt, fill: c-neutro)
      stack(
        spacing: 3pt,
        grid(
          columns: (1fr, 1fr),
          align(left)[_Appunti di Fondamenti di Meccanica Strutturale_],
          align(right)[#cur.body],
        ),
        line(length: 100%, stroke: 0.4pt + luma(205)),
      )
    },
  )

  set text(lang: "it", size: 10.5pt, fill: black)
  set par(justify: true, leading: 0.64em)
  set figure(numbering: none, supplement: [Figura], gap: 0.7em)
  show figure.caption: set text(size: 9.5pt, style: "italic", fill: c-neutro)

  set table(
    stroke: 0.45pt + c-tabella-stroke,
    inset: (x: 6pt, y: 4.5pt),
  )

  // Equazioni numerate per capitolo (per @eq:...), senza mostrare il numero sul blocco
  set math.equation(numbering: n => numbering("(1.1)", counter(heading).get().first(), n))
  show math.equation.where(block: true): it => {
    if it.numbering == none { it } else { math.equation(block: true, numbering: none, it.body) }
  }

  // Numerazione gerarchica fino al 3° livello; 4° livello senza numero
  set heading(numbering: "1.1.1")
  show heading.where(level: 4): set heading(numbering: none)

  // Stile Capitolo (=): rigorosamente NERO (etichetta, titolo, filetto)
  show heading.where(level: 1): it => {
    if it.numbering == none { return it }
    pagebreak(weak: true)
    counter(math.equation).update(0)
    v(0.35cm)
    block(width: 100%, below: 0.95em, sticky: true, {
      text(size: 9pt, fill: black, weight: "semibold", tracking: 0.1em)[
        CAPITOLO #context counter(heading).display("1")
      ]
      v(0.12em)
      text(size: 17pt, weight: "bold", fill: black, it.body)
      v(-0.15em)
      line(length: 100%, stroke: 0.8pt + black)
    })
  }

  show heading.where(level: 2): set text(size: 12.5pt, weight: "bold", fill: black)
  show heading.where(level: 2): set block(above: 1.4em, below: 0.7em, sticky: true)

  show heading.where(level: 3): set text(size: 11pt, weight: "semibold", fill: black)
  show heading.where(level: 3): set block(above: 1.15em, below: 0.55em, sticky: true)

  show heading.where(level: 4): set text(size: 10.5pt, style: "italic", weight: "semibold", fill: black)
  show heading.where(level: 4): set block(above: 0.85em, below: 0.4em, sticky: true)

  body
}

// Setup completo per il documento principale (`#show: setup`)
#let setup(body) = {
  show: _regole-base

  frontespizio()

  show outline.entry.where(level: 1): it => {
    v(0.45em, weak: true)
    strong(
      link(
        it.element.location(),
        it.indented(it.prefix(), it.body() + h(1fr) + it.page()),
      ),
    )
  }
  show outline.entry.where(level: 2): set block(above: 0.25em)
  show outline: it => {
    show heading: set block(below: 0.8em)
    it
  }
  outline(title: [Indice], indent: 1.4em, depth: 2)

  v(0.55cm)
  guida-lettura()
  pagebreak()

  body
}

// Retrocompatibilità per compilazione standalone dei singoli capitoli (`#show: conf`)
#let conf(body) = {
  show: _regole-base
  body
}

// ---------------------------------------------------------------
// Helper grafici e derivazioni di MdF (mantenuti da template.typ)
// ---------------------------------------------------------------
#let dida(body) = align(center, text(size: 9pt, fill: c-neutro, body))

#let figrid(
  testo,
  figura,
  columns: (1fr, 1fr),
  gutter: 2.3em,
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

#let parete(x0, x1, y, sotto: true, passo: 0.45) = {
  draw.line((x0, y), (x1, y), stroke: 1pt + c-geo)
  let n = calc.floor((x1 - x0 - 0.2) / passo) + 1
  let d = if sotto { -0.16 } else { 0.16 }
  for i in range(n) {
    let x = x0 + 0.15 + i * passo
    draw.line((x, y), (x + d, y + d), stroke: 0.55pt + c-geo)
  }
}

#let profilo(x0, y0, f, H: 1.8, s: 1.1, n: 6) = {
  draw.line((x0, y0), (x0, y0 + H), stroke: 0.6pt + c-aux)
  let pts = range(0, 41).map(i => (x0 + s * f(i / 40), y0 + H * i / 40))
  draw.line(..pts, stroke: 1.1pt + c-vel)
  for i in range(0, n + 1) {
    let eta = 0.08 + 0.84 * i / n
    let u = f(eta)
    if calc.abs(u) > 0.10 {
      freccia((x0, y0 + H * eta), (x0 + s * u, y0 + H * eta), col: c-vel, sp: 0.65pt)
    }
  }
}

#let caso-gradiente(x0, y0, k, titolo, verso) = {
  let W = 5.4
  let H = 1.9
  parete(x0, x0 + W, y0)
  parete(x0, x0 + W, y0 + H, sotto: false)
  profilo(x0 + 2.6, y0, eta => (eta - 1) * (1 + k * eta), H: H, s: 1.15)
  etichetta((x0 + W / 2, y0 + H + 0.48), titolo)
  etichetta((x0 + 2.0, y0 - 0.38), $-U$, col: c-vel)

  let ym = y0 + H * 0.55
  if verso < 0 {
    etichetta((x0 + 0.45, ym + 0.35), $p^-$, col: c-forza)
    etichetta((x0 + W - 0.45, ym + 0.35), $p^+$, col: c-forza)
    freccia((x0 + W - 0.35, ym), (x0 + W - 1.55, ym), col: c-forza, sp: 1pt)
    etichetta((x0 + W - 0.95, ym - 0.32), $-nabla p$, col: c-forza)
  } else {
    etichetta((x0 + 0.45, ym + 0.35), $p^+$, col: c-forza)
    etichetta((x0 + W - 0.45, ym + 0.35), $p^-$, col: c-forza)
    freccia((x0 + W - 1.55, ym), (x0 + W - 0.35, ym), col: c-forza, sp: 1pt)
    etichetta((x0 + W - 0.95, ym - 0.32), $-nabla p$, col: c-forza)
  }
}

#let passo(t) = {
  let spieg = text(size: 8pt, fill: c-aux, t)
  $quad limits(stretch(arrow.r.double, size: #(100% + 1.2em)))^display(#spieg) quad$
}

#let tappa(t) = {
  text(weight: "bold", t)
}

#let motivo(t) = text(size: 9.5pt, fill: c-aux, t)
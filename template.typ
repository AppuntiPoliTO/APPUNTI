#import "@preview/cetz:0.4.2"
#import "@preview/cetz:0.4.2": canvas, draw
#import "@preview/cetz-plot:0.1.3": plot

// ---------------------------------------------------------------
// Palette unificata della collana (Analisi · ECM · Meccanica dei Fluidi · Elettrotecnica · Macchine Elettriche)
// ---------------------------------------------------------------
#let c-primario           = rgb("#1e3a5f") // Blu ardesia: mappe, header tabelle, titoli note d'esame
#let c-teorema            = rgb("#334155") // Ardesia scuro: dimostrazioni e note
#let c-attenzione         = rgb("#881337") // Bordeaux sobrio: attenzione / trappole d'esame
#let c-esame              = rgb("#334155") // Ardesia scuro: bordo nota d'esame
#let c-domanda            = rgb("#0c5a78") // Blu petrolio: badge, bordo sx e titolo domande d'esame
#let c-domanda-bg         = rgb("#e9f1fb") // Sfondo azzurro traslucido per domande ricorrenti
#let c-domanda-border     = rgb("#9ec6da") // Cornice sottile domande d'esame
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

// Alias di Elettrotecnica e Macchine Elettriche (stessi colori, nomi dei circuiti)
#let c-comp   = c-geo                 // reti, conduttori, componenti, morsetti, assi
#let c-corr   = c-norm                // correnti
#let c-tens   = c-vel                 // tensioni
#let c-fasore = c-forza               // fasori, forme d'onda, transitori
#let c-flusso = rgb("#5b3a8c")        // flussi, linee di campo, f.m.m. (circuiti magnetici)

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
#let xtilde     = $tilde(x)$
#let Rbar       = $overline(RR)$
#let intsup     = $overline(integral)$
#let intinf     = $underline(integral)$
#let Re         = $op("Re")$
#let Im         = $op("Im")$
#let u(s)       = $#h(0.18em) #s$
#let lead(body) = block(sticky: true, below: 0.45em, body)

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

// Etichetta discreta allineata a destra alla fine di sezione o blocco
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

// Box neutro: richiamo tecnico / osservazione matematica
#let nota(body) = block(
  above: 1.15em,
  below: 1.15em,
  width: 100%,
  fill: rgb("#f8fafc"),
  stroke: (left: 2pt + rgb("#94a3b8")),
  inset: (x: 11pt, y: 10pt),
  radius: (right: 3pt),
  breakable: false,
  body,
)

// Box neutro con titolo: esempi svolti e controesempi
#let esempio(titolo: "Esempio", breakable: false, body) = block(
  above: 1.15em,
  below: 1.15em,
  width: 100%,
  fill: rgb("#f8fafc"),
  stroke: (left: 2pt + rgb("#94a3b8")),
  inset: (x: 11pt, y: 10pt),
  radius: (right: 3pt),
  breakable: breakable,
  [
    #block(width: 100%, above: 0pt, below: 0.72em, sticky: true, text(weight: "bold", fill: c-neutro)[#titolo.])
    #body
  ],
)

#let ex-esame-counter = counter("esempio-esame")
#let esempio-esame(titolo, intro: none, breakable: true, body) = {
  ex-esame-counter.step()
  block(
    above: 1.25em,
    below: 1.15em,
    width: 100%,
    fill: rgb("#f8fafc"),
    stroke: (left: 2.2pt + c-primario),
    inset: (x: 11pt, y: 10pt),
    radius: (right: 3pt),
    breakable: breakable,
    [
      #block(width: 100%, above: 0pt, below: 0.72em, sticky: true, breakable: false)[
        #text(size: 10.5pt, weight: "bold", fill: c-primario)[
          Esempio d'esame #context ex-esame-counter.display() — #titolo
        ]
        #if intro != none {
          v(0.72em)
          intro
        }
      ]
      #body
    ],
  )
}

// Box ardesia: dimostrazioni rigorose (con QED finale e tag opzionale anti-orfano)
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
    #block(width: 100%, above: 0pt, below: 0.72em, sticky: true, text(weight: "bold", fill: c-teorema)[#titolo.])
    #body #h(1fr) #qed
    #if tag != none {
      v(0.28em)
      align(
        right,
        box(
          fill: rgb("#f1f5f9"),
          stroke: 0.45pt + rgb("#cbd5e1"),
          inset: (x: 5pt, y: 1.8pt),
          radius: 2pt,
          text(size: 7.5pt, style: "italic", fill: rgb("#475569"), tag),
        ),
      )
    }
  ],
)

// Box ardesia/blu: nota d'esame, criteri di rigore e collegamenti alle prove
#let nota-esame(titolo: "Nota d'esame", body) = block(
  above: 1.15em,
  below: 1.15em,
  width: 100%,
  fill: rgb("#f4f6f9"),
  stroke: (left: 2pt + c-esame),
  inset: (x: 11pt, y: 10pt),
  radius: (right: 3pt),
  breakable: false,
  [
    #block(width: 100%, above: 0pt, below: 0.72em, sticky: true, text(weight: "bold", fill: c-primario)[#titolo.])
    #body
  ],
)

// Box unificato ardesia/blu: procedura risolutiva
#let nota-metodo(titolo: "Procedura risolutiva", body) = block(
  above: 1.15em,
  below: 1.15em,
  width: 100%,
  fill: rgb("#f4f6f9"),
  stroke: (left: 2pt + c-esame),
  inset: (x: 11pt, y: 10pt),
  radius: (right: 3pt),
  breakable: false,
  [
    #block(width: 100%, above: 0pt, below: 0.72em, sticky: true, text(weight: "bold", fill: c-primario)[#titolo.])
    #body
  ],
)

// Box bordeaux sobrio: trappole d'esame ed errori frequenti (zero underline)
#let nota-attenzione(titolo: "Attenzione — Trappola d'esame", body) = block(
  above: 1.15em,
  below: 1.15em,
  width: 100%,
  fill: rgb("#fdf8f8"),
  stroke: (left: 2pt + c-attenzione),
  inset: (x: 11pt, y: 10pt),
  radius: (right: 3pt),
  breakable: false,
  [
    #block(width: 100%, above: 0pt, below: 0.72em, sticky: true, text(weight: "bold", fill: c-attenzione)[#titolo.])
    #body
  ],
)
#let domanda-esame(numero: none, domanda) = block(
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
    #text(size: 20pt, weight: "bold", fill: black)[Appunti di Macchine Elettriche] \
    #v(0.2cm, weak: true)
    #text(size: 11.5pt, style: "italic", fill: c-neutro)[Modulo di Macchine Elettriche — Ingegneria Meccanica] \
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
        #text(size: 9pt, fill: c-neutro)[Anno Accademico 2026/2027]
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
      Questo volume raccoglie in forma compatta il *Modulo di Macchine Elettriche*: dalle slide e dalle lezioni del corso, con i quiz d'esame (risposta giusta in fondo a ogni parte) e un esercizio d'esame risolto per gli argomenti degli esercizi: trasformatore, macchina in corrente continua con il riscaldamento, macchina asincrona. La prova scritta ha 4 domande a risposta multipla e 2 esercizi.
      #v(0.35em)
      - *Codifica visiva del testo:* *grassetto* = concetto chiave o enunciato; _corsivo_ = termine definito o ipotesi rilevante; #ipotesi[sottolineatura grigia] = ipotesi di validità da verificare prima di applicare un risultato.
      - *Riquadri:* #swatch(rgb("#94a3b8"), [*grigio*]) = _Nota_; #swatch(c-teorema, [*ardesia*]) = _Procedura_; #swatch(c-primario, [*blu scuro*]) = _Esempio d'esame_ e _Quiz d'esame_; #swatch(c-attenzione, [*bordeaux*]) = _Attenzione / Trappola d'esame_.
      - *Codice cromatico delle figure:* #swatch(c-comp, [macchine, nuclei e circuiti]) · #swatch(c-corr, [correnti]) · #swatch(c-tens, [tensioni]) · #swatch(c-flusso, [flussi e campi]) · #swatch(c-fasore, [fasori e caratteristiche]) · #swatch(c-aux, [costruzioni]).
      - *Convenzioni di notazione:* $v (t)$, $i (t)$ grandezze istantanee; $V$, $I$ valori efficaci; $overline(V)$, $overline(I)$ fasori; $Phi$ flusso, $cal(R)$ riluttanza, $N I$ forza magnetomotrice; $t = V_(1 N) \/ V_(2 N)$ rapporto di trasformazione; $R_"cc"$, $X_"cc"$, $R_"fe"$, $X_m$ parametri del circuito a L; $E = K Phi omega$ e $C = K Phi I_a$ nella macchina in CC; $s$ scorrimento, $Omega_s$ velocità di sincronismo, $p$ coppie polari; nel trifase $V$ concatenata, $I$ di linea.
    ],
  )
}

// ---------------------------------------------------------------
// Regole tipografiche condivise (usate sia da `setup` che da `conf`)
// ---------------------------------------------------------------
#let _regole-base(body, chapter-offset: 0) = {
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
      set text(size: 9.5pt, fill: c-neutro)
      stack(
        spacing: 3pt,
        grid(
          columns: (1fr, 1fr),
          align(left)[_Appunti di Macchine Elettriche_],
          align(right)[#cur.body],
        ),
        line(length: 100%, stroke: 0.4pt + luma(205)),
      )
    },
  )

  set text(lang: "it", region: "IT", fill: black)
  set par(justify: true, leading: 0.80em, spacing: 1.12em)
  set list(spacing: 0.78em, indent: 0.4em)
  set enum(spacing: 0.78em, indent: 0.4em)
  set figure(numbering: none, supplement: [Figura], gap: 0.75em)
  show figure.caption: set text(size: 9.5pt, style: "italic", fill: c-neutro)

  set table(
    stroke: 0.45pt + c-tabella-stroke,
    inset: (x: 7pt, y: 6.5pt),
  )
  show table: set text(top-edge: "bounds", bottom-edge: "bounds")
  show table: set par(justify: false, leading: 0.65em, spacing: 0.75em)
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

  heading(level: 1, numbering: none, outlined: false)[Indice]
  v(-0.35em)
  block(width: 100%, {
    set text(size: 8.5pt)
    set par(leading: 0.48em, spacing: 0.25em, justify: false)
    show outline.entry.where(level: 1): it => block(
      width: 100%,
      above: 0.55em,
      below: 0.18em,
      sticky: true,
      strong(
        link(
          it.element.location(),
          it.indented(it.prefix(), it.body() + h(1fr) + it.page()),
        ),
      ),
    )
    show outline.entry.where(level: 2): set block(above: 0.16em, below: 0.16em)

    context layout(avail => {
      let gutter = 14pt
      let col-w = (avail.width - gutter) / 2
      let indice = outline(title: none, indent: 0.9em, depth: 2)
      let full-h = measure(width: col-w, indice).height
      // +30pt di tolleranza per a-capo e sticky: true sui capitoli
      let target-h = calc.min(avail.height, full-h / 2 + 30pt)
      block(
        width: 100%,
        height: target-h,
        columns(2, gutter: gutter, indice),
      )
    })
  })

  // Con l'indice bilanciato su 2 colonne resta spazio in fondo a pagina 1:
  // così elimini anche la pagina 2 quasi vuota!
  // (Se invece preferisci tenere la Guida alla lettura da sola su pag. 2,
  //  sostituisci `#v(1fr)` con `#pagebreak(weak: true)`.)
  v(1fr)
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

#import "@preview/cetz:0.3.4": canvas, draw

// ---------------------------------------------------------------
// Palette sobria da textbook (AN2 Colori)
// ---------------------------------------------------------------
#let c-primario           = rgb("#1e3a5f") // Blu ardesia sobrio: mappe decisionali, header tabelle, accenti note
#let c-teorema            = rgb("#166534") // Verde bosco spento: strategia risolutiva
#let c-attenzione         = rgb("#881337") // Bordeaux sobrio: attenzione / trappole d'esame
#let c-esame              = rgb("#334155") // Ardesia scuro: bordo nota d'esame (niente ambra/giallo)
#let c-neutro             = rgb("#475569") // Ardesia: didascalie, testatine, collegamenti
#let c-tabella-head       = rgb("#1e3a5f")
#let c-tabella-head-text  = white
#let c-tabella-stripe     = rgb("#f8fafc")
#let c-tabella-stroke     = rgb("#cbd5e1")

// ---------------------------------------------------------------
// Simboli e macro tipografiche semantiche
// ---------------------------------------------------------------
#let circ = sym.degree
#let varphi = $phi$

// Sottolineatura discreta per ipotesi critiche nei teoremi (mai dentro trappole rosse)
#let ipotesi(body) = underline(
  stroke: 0.55pt + rgb("#64748b"),
  offset: 2pt,
  evade: true,
  body,
)

// Etichetta discreta allineata a destra alla fine della parte/esercizio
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

// Box neutro
#let nota(body) = block(
  width: 100%,
  fill: rgb("#f8fafc"),
  stroke: (left: 2pt + rgb("#94a3b8")),
  inset: 8pt,
  radius: (right: 3pt),
  breakable: false,
  body,
)

// Box sobrio: collegamenti alle prove d'esame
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

// Box bordeaux sobrio: trappole tipiche e controesempi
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

// Box verde spento: strategia operativa
#let nota-metodo(titolo: "Strategia risolutiva", body) = block(
  width: 100%,
  fill: rgb("#f6faf7"),
  stroke: (left: 2pt + c-teorema),
  inset: 8pt,
  radius: (right: 3pt),
  breakable: false,
  [
    #text(weight: "bold", fill: c-teorema)[#titolo.] #body
  ],
)

// Micro-ponte discreto Teoria <-> Esercizi
#let ponte(body) = block(
  above: 0.3em,
  below: 0.5em,
  text(size: 9pt, style: "italic", fill: c-neutro)[
    #text(weight: "semibold", style: "normal", fill: c-primario)[→ Collegamento:] #body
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
#let frontespizio(sottotitolo: none) = {
  align(center)[
    #v(0.2cm)
    #line(length: 100%, stroke: 1.4pt + black)
    #v(0.35cm, weak: true)
    #text(size: 21pt, weight: "bold", fill: black)[Appunti di Analisi 2] \
    #if sottotitolo != none [
      #v(0.15cm, weak: true)
      #text(size: 13.5pt, weight: "semibold", fill: black)[#sottotitolo] \
    ]
    #v(0.25cm, weak: true)
    #text(size: 11.5pt, style: "italic", fill: c-neutro)[Corso del Prof. Serra · Calibrato su lezioni e appelli 2016–2025] \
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
        #text(size: 9pt, fill: c-neutro)[Anno Accademico 2026/2027]
      ],
    )
    #v(0.5cm)
  ]
}

#let swatch(col, label) = box[
  #box(width: 7.5pt, height: 7.5pt, fill: col, radius: 1.5pt, baseline: 10%) #h(2.5pt)#label
]

#let guida-lettura(modalita: "completo") = {
  let desc-mod = if modalita == "teoria" [
    Questo volume raccoglie la *sola teoria* (definizioni, teoremi, dimostrazioni chiave e mappe decisionali). Usa i rimandi _→ Collegamento_ e la _Mappa dei teoremi_ finale per esercitarti subito sul fascicolo *Esercizi svolti*.
  ] else if modalita == "esercizi" [
    Questo volume raccoglie gli *esercizi svolti* e le strategie d'attacco alle prove scritte (inclusi quesiti tipici 2016–2025). L'indice raccoglie le sezioni di esercizi di ciascun capitolo per un ripasso mirato per argomento.
  ] else [
    Questo volume integra *teoria ed esercizi svolti* capitolo per capitolo: studia prima la mappa concettuale e le ipotesi sottolineate, poi verifica la tecnica sulle tracce d'esame svolte in coda a ciascun capitolo.
  ]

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
      #desc-mod
      #v(0.35em)
      - *Codifica visiva del testo:* *grassetto* = concetto chiave o parole-ancora; _corsivo_ = termine appena definito o vincolo logico (_solo se_, _non viceversa_); #ipotesi[sottolineatura grigia] = ipotesi critica da verificare prima di applicare un teorema; etichetta discreta a destra in chiusura = tipologia ricorrente negli appelli.
      - *Riquadri:* bordo *ardesia* = _Nota d'esame_; bordo *bordeaux* = _Attenzione / Trappola_ (errori frequenti e controesempi); bordo *verde* = _Strategia risolutiva_; intestazione *blu ardesia* = _Mappe decisionali_.
      - *Codice cromatico delle figure:* #swatch(rgb("#475569"), [assi, griglie, raggi $rho$ e angoli]) · #swatch(rgb("#1d4ed8"), [dominio $D$, curva, superficie]) · #swatch(rgb("#b91c1c"), [bordo orientato $partial D^+$, campo $F$, salti]) · #swatch(rgb("#15803d"), [gradiente $nabla f$, normale $nu$, tangenti, convergenza]).
      - *Notazioni del Prof. Serra:* $log(dot)$ indica sempre il *logaritmo naturale*; $dif x$ indica il *differenziale*; $arrow(i), arrow(j), arrow(k)$ i *versori canonici*; in coordinate sferiche $theta in [0, 2 pi]$ è la *longitudine* sul piano $x y$ e $phi.alt in [0, pi]$ la *colatitudine* dal semiasse $+z$.
    ],
  )
}

// ---------------------------------------------------------------
// Setup globale condiviso da main.typ, teoria.typ, esercizi.typ
// ---------------------------------------------------------------
#let setup(sottotitolo: none, outline-depth: 2, modalita: "completo", body) = {
  set page(
    paper: "a4",
    margin: (top: 1.9cm, bottom: 1.75cm, x: 1.55cm),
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
      let sub = if sottotitolo != none { [ · #sottotitolo] } else { [] }
      set text(size: 8.5pt, fill: c-neutro)
      stack(
        spacing: 3pt,
        grid(
          columns: (1fr, 1fr),
          align(left)[_Appunti di Analisi 2_#sub],
          align(right)[#cur.body],
        ),
        line(length: 100%, stroke: 0.4pt + luma(205)),
      )
    },
  )

  set text(lang: "it", size: 10.5pt, fill: black)
  set par(justify: true, leading: 0.66em)
  set figure(numbering: none, supplement: [Figura], gap: 0.7em)
  show figure.caption: it => text(size: 9.5pt, style: "italic", fill: c-neutro, it.body)

  set table(
    stroke: 0.45pt + c-tabella-stroke,
    inset: (x: 6pt, y: 4.5pt),
  )

  // Numerazione gerarchica fino al 3° livello; 4° livello senza numero
  set heading(numbering: "1.1.1")
  show heading.where(level: 4): set heading(numbering: none)

  // Stile Capitolo (=): rigorosamente NERO (etichetta, titolo, filetto)
  show heading.where(level: 1): it => {
    if it.numbering == none { return it }
    pagebreak(weak: true)
    v(0.45cm)
    block(width: 100%, below: 1.05em, sticky: true, {
      text(size: 9pt, fill: black, weight: "semibold", tracking: 0.1em)[
        CAPITOLO #context counter(heading).display("1")
      ]
      v(0.15em)
      text(size: 17.5pt, weight: "bold", fill: black, it.body)
      v(-0.15em)
      line(length: 100%, stroke: 0.8pt + black)
    })
  }

  show heading.where(level: 2): set text(size: 12.5pt, weight: "bold", fill: black)
  show heading.where(level: 2): set block(above: 1.5em, below: 0.75em, sticky: true)

  show heading.where(level: 3): set text(size: 11pt, weight: "semibold", fill: black)
  show heading.where(level: 3): set block(above: 1.25em, below: 0.6em, sticky: true)

  show heading.where(level: 4): set text(size: 10.5pt, style: "italic", weight: "semibold", fill: black)
  show heading.where(level: 4): set block(above: 0.9em, below: 0.45em, sticky: true)

  // Pagina 1: Frontespizio + Indice
  frontespizio(sottotitolo: sottotitolo)

  // Indice
  show outline.entry.where(level: 1): it => {
    v(0.55em, weak: true)
    strong(
      link(
        it.element.location(),
        it.indented(it.prefix(), it.body() + h(1fr) + it.page()),
      ),
    )
  }
  show outline.entry.where(level: 2): set block(above: 0.32em)
  show outline: it => {
    show heading: set block(below: 1.0em)
    it
  }
  outline(title: [Indice], indent: 1.4em, depth: outline-depth)

  // Guida alla lettura subito dopo l'Indice
  v(0.65cm)
  guida-lettura(modalita: modalita)
  pagebreak()

  body
}

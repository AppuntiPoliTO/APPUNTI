#import "@preview/cetz:0.3.4": canvas, draw

// ---------------------------------------------------------------
// Palette sobria da textbook (ECM Colori)
// ---------------------------------------------------------------
#let c-primario           = rgb("#1e3a5f") // Blu ardesia sobrio: mappe decisionali, header tabelle, accenti note
#let c-teorema            = rgb("#334155") // Unificato con c-esame (ardesia)
#let c-attenzione         = rgb("#881337") // Bordeaux sobrio: attenzione / trappole d'esame
#let c-esame              = rgb("#334155") // Ardesia scuro: bordo nota d'esame (niente giallo/ambra)
#let c-neutro             = rgb("#475569") // Ardesia: didascalie, testatine
#let c-tabella-head       = rgb("#1e3a5f")
#let c-tabella-head-text  = white
#let c-tabella-stripe     = rgb("#f8fafc")
#let c-tabella-stroke     = rgb("#cbd5e1")
#let c-tabella-accent     = rgb("#eef4f8")

// ---------------------------------------------------------------
// Simboli e macro tipografiche condivise
// ---------------------------------------------------------------
#let circ = sym.degree
#let varphi = $phi$
#let varepsilon = $epsilon$

#let fit-box(body) = layout(size => {
  let m = measure(body)
  let k = if m.width > 0pt { calc.min(1, size.width / m.width) } else { 1 }
  scale(k * 100%, body, reflow: true)
})

// Sottolineatura discreta per ipotesi critiche (mai usata dentro trappole rosse)
#let ipotesi(body) = underline(
  stroke: 0.55pt + rgb("#64748b"),
  offset: 2pt,
  evade: true,
  body,
)

// Etichetta discreta allineata a destra alla fine della sezione/esempio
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

// Box bordeaux sobrio: trappole tipiche ed errori da evitare (zero underline)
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

// Box unificato ardesia/blu: procedura di verifica operativa
#let nota-metodo(titolo: "Procedura di verifica", body) = block(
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
    #text(size: 20pt, weight: "bold", fill: black)[Appunti di Elementi di Costruzione di Macchine] \
    #v(0.25cm, weak: true)
    #text(size: 11.5pt, style: "italic", fill: c-neutro)[Corso del Prof. Eugenio Brusa] \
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
    #v(0.2cm)
  ]
}

#let swatch(col, label) = box[
  #box(width: 7.5pt, height: 7.5pt, fill: col, radius: 1.5pt, baseline: 10%) #h(2.5pt)#label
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
      Questo volume raccoglie la trattazione completa di *Elementi di Costruzione di Macchine* (Cap. 1–13), ordinata secondo la sequenza delle lezioni e chiusa dalla _Mappa sinottica delle verifiche e dei criteri_.
      #v(0.35em)
      - *Codifica visiva del testo:* *grassetto* = concetto chiave, grandezza fisica o criterio decisionale; _corsivo_ = termine appena definito o denominazione normativa; #ipotesi[sottolineatura grigia] = ipotesi di validità da controllare prima di applicare la verifica.
      - *Riquadri:* #swatch(rgb("#94a3b8"), [*grigio*]) = _Nota tecnica / richiamo_; #swatch(c-esame, [*ardesia*]) = _Nota d'esame e procedura di verifica_; #swatch(c-attenzione, [*bordeaux*]) = _Attenzione / Trappola d'esame_ (errori frequenti su segni, sezioni critiche e coefficienti); #swatch(c-primario, [*blu ardesia*]) = _Mappa sinottica_.
      - *Codice cromatico delle figure:* #swatch(rgb("#64748b"), [assi, griglie, campiture e quote]) · #swatch(rgb("#1f77b4"), [geometrie, curve, diagrammi e profili]) · #swatch(rgb("#b91c1c"), [carichi, forze, tensioni critiche e limiti]) · #swatch(rgb("#15803d"), [reazioni, componenti ausiliarie e zone ammissibili]).
      - *Convenzioni di notazione:* tensioni normali $sigma$ e tangenziali $tau$ in $"MPa"$ ($"N"/"mm"^2$); forze in $"N"$ o $"kN"$; coppie/momenti in $"N"dot"mm"$ o $"N"dot"m"$; angoli in gradi `°` (`circ`) o radianti coerenti con la formula; $log(dot)$ per il logaritmo naturale quando non indicato diversamente.
    ],
  )
}

// ---------------------------------------------------------------
// Setup globale del documento
// ---------------------------------------------------------------
#let setup(body) = {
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
          align(left)[_Appunti di Elementi di Costruzione di Macchine_],
          align(right)[#cur.body],
        ),
        line(length: 100%, stroke: 0.4pt + luma(205)),
      )
    },
  )

  set text(lang: "it", size: 10.5pt, fill: black)
  set par(justify: true, leading: 0.64em)
  set figure(numbering: "1", supplement: [Figura], gap: 0.65em)
  show figure.caption: set text(size: 9.5pt, style: "italic", fill: c-neutro)

  set table(
    stroke: 0.45pt + c-tabella-stroke,
    inset: (x: 6pt, y: 4.5pt),
  )

  // Numerazione gerarchica fino al 3° livello; 4° livello senza numero
  set heading(numbering: "1.1.1")
  show heading.where(level: 4): set heading(numbering: none)

  // Stile Capitolo (=): rigorosamente NERO
  show heading.where(level: 1): it => {
    if it.numbering == none { return it }
    pagebreak(weak: true)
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

  // Frontespizio -> Indice -> Guida alla lettura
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
    show heading: set block(below: 0.75em)
    it
  }
  outline(title: [Indice], indent: 1.4em, depth: 2)

  v(0.5cm)
  guida-lettura()
  pagebreak()

  body
}

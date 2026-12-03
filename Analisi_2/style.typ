#import "@preview/cetz:0.3.4": canvas, draw

#let nota(body) = block(
  width: 100%,
  fill: luma(240),
  inset: 8pt,
  radius: 3pt,
  breakable: false,
  body,
)
#let circ = sym.degree
#let varphi = $phi$

#let frontespizio(sottotitolo: none) = {
  align(center)[
    #v(0.5cm)
    #line(length: 100%, stroke: 1.5pt)
    #v(0.4cm, weak: true)
    #text(size: 20pt, weight: "bold", fill: black)[Appunti di Analisi 2] \
    #if sottotitolo != none [
      #v(0.2cm, weak: true)
      #text(size: 14pt, weight: "semibold")[#sottotitolo] \
    ]
    #v(0.3cm, weak: true)
    #text(size: 12pt, style: "italic")[Corso del Prof. Serra] \
    #v(0.2cm, weak: true)
    #line(length: 100%, stroke: 0.5pt)
    #v(0.4cm, weak: true)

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
        #text(size: 9pt)[Anno Accademico 2026/2027]
      ]
    )
    #v(1cm)
  ]
}

#let setup(sottotitolo: none, body) = {
  set page(
    paper: "a4",
    margin: 1.5cm,
    numbering: "1",
    number-align: bottom + right,
  )
  set text(lang: "it", size: 11pt)
  set par(justify: true)
  set heading(numbering: "1.")

  frontespizio(sottotitolo: sottotitolo)

  show outline.entry.where(level: 1): strong
  outline(indent: auto, depth: 2)
  pagebreak()

  body
}

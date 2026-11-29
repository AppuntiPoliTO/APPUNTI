#import "@preview/cetz:0.3.4": canvas, draw
#set page(
  paper: "a4",
  margin: 1.5cm,
  numbering: "1",
  number-align: bottom + right,
)
#set text(lang: "it", size: 11pt)
#set par(justify: true)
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

#set heading(numbering: "1.")

// --- INTESTAZIONE ---
#align(center)[
  #v(0.5cm)
  #line(length: 100%, stroke: 1.5pt)
  #v(0.4cm, weak: true)
  #text(size: 20pt, weight: "bold", fill: black)[Appunti di Elementi di Costruzione di Macchine] \
  #v(0.4cm, weak: true)
  #text(size: 12pt, style: "italic")[Corso del Prof. Eugenio Brusa] \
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

// --- INDICE ---
#show outline.entry.where(level: 1): strong
#outline(indent: auto, depth: 2)

// --- CAPITOLI (ORDINE DEL CORSO 01 -> 13) ---
#pagebreak(weak: true)
#include "fatica.typ"

#pagebreak(weak: true)
#include "alberi.typ"

#pagebreak(weak: true)
#include "ruote dentate.typ"

#pagebreak(weak: true)
#include "hertz.typ"

#pagebreak(weak: true)
#include "solidi.typ"

#pagebreak(weak: true)
#include "calettamenti.typ"

#pagebreak(weak: true)
#include "accoppiamenti.typ"

#pagebreak(weak: true)
#include "cuscinetti.typ"

#pagebreak(weak: true)
#include "molle.typ"

#pagebreak(weak: true)
#include "collegamenti filettati.typ"

#pagebreak(weak: true)
#include "collegamenti saldati.typ"

#pagebreak(weak: true)
#include "giunti.typ"

#pagebreak(weak: true)
#include "innesti.typ"

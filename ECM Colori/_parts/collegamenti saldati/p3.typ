#import "../../figs/comuni/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, mappa-decisionale, circ, varphi, varepsilon, fit-box

== Applicazioni industriali e concentrazione delle tensioni

#nota[
  *Nota:* i paragrafi seguenti riportano cenni industriali e di approfondimento normativo sul picco d'intaglio al piede del cordone (materiale qualitativo da leggere per completezza, non richiesto nei calcoli d'esame).
]

=== Complessità costruttiva nelle strutture saldate

#block(breakable: false)[
  #grid(
    columns: (0.85fr, 1.15fr),
    column-gutter: 1em,
    align: (left + horizon, center + horizon),
    [
      Nella pratica industriale (nodi trave-colonna ad incastro, recipienti in pressione, staffe saldate, nodi tubolari e grandi banchi di laminazione), la notevole lunghezza dei cordoni, gli spessori elevati e l'accessibilità ridotta rendono l'esecuzione critica e accrescono il rischio di distorsioni o difettosità. In tali contesti la sicurezza strutturale richiede l'integrazione di tutte le parti della normativa, affiancando al calcolo rigorose procedure di *qualificazione dei saldatori* (formazione e patentini) e di *qualificazione dei procedimenti e delle saldature*.
    ],
    [
      #fig-safe(include "../../figs/collegamenti-saldati/collegamenti-saldati-fig16.typ", max-h: 5.8cm, caption: [Esempi industriali: nodo trave-colonna, recipiente in pressione, staffa e nodo tubolare])
    ],
  )
]

=== Tensione nominale, di hot spot ed effettiva

#block(breakable: false)[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left + horizon, center + horizon),
    [
      Il modello analitico basato sull'Eurocodice 3 fornisce una valutazione macroscopica approssimata che trascura l'*effetto di intaglio* al piede del cordone (*weld toe*). Lontano dal giunto la distribuzione delle tensioni è uniforme, ma man mano che ci si avvicina al piede del cordone il raggio di raccordo estremamente ridotto perturba il flusso generando un cospicuo innalzamento non lineare fino al picco locale (in analogia a quanto accade con la formula di Lewis alla base del dente di una ruota dentata).
    ],
    [
      #fig-safe(include "../../figs/collegamenti-saldati/ecm-c11-p3-18.typ", max-h: 5.2cm)
    ],
  )
]

Poiché tale picco reale non è determinabile per via analitica chiusa, la normativa tecnica distingue tre livelli di analisi a raffinatezza crescente:

#block(breakable: false)[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left + horizon, center + horizon),
    [
      - *Metodo della tensione nominale ($sigma_"nom"$).* Valuta la tensione media macroscopica nella sezione resistente tramite equilibrio elementare lontano dall'intaglio, senza modellare la concentrazione locale del cordone. È l'approccio standard dell'Eurocodice 3, impiegato in abbinamento alle categorie di dettaglio.
    ],
    [
      #fig-safe(include "../../figs/collegamenti-saldati/p3-tensione-nominale.typ", max-h: 4.5cm)
    ],
  )
]

#v(0.6em)

#block(breakable: false)[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left + horizon, center + horizon),
    [
      - *Metodo della tensione di hot spot ($Delta sigma_"hss"$).* Rappresenta una via intermedia rispetto all'approccio nominale: si calcola la tensione strutturale nella piastra a distanze prefissate dal piede del cordone e la si *estrapola* linearmente o quadraticamente fino al piede stesso. Si ottiene così una tensione convenzionale, guidata da regole normative, che coglie l'effetto della macro-geometria del giunto pur senza riprodurre il picco non lineare locale d'intaglio.
    ],
    [
      #fig-safe(include "../../figs/collegamenti-saldati/ecm-c11-p3-20.typ", max-h: 4.5cm)
    ],
  )
]

#v(0.4em)

#block(breakable: false)[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (center + horizon, center + horizon),
    [
      #fig-safe(include "../../figs/collegamenti-saldati/ecm-c11-p3-21.typ", max-h: 4.8cm)
    ],
    [
      #fig-safe(include "../../figs/collegamenti-saldati/ecm-c11-p3-22.typ", max-h: 4.8cm)
    ],
  )

  #v(0.2em)
  Come illustrato negli schemi precedenti, la normativa fissa i punti di lettura per l'estrapolazione al piede del cordone: per estrapolazione superficiale (*tipo a*) si usano tipicamente i punti a $0.4 t$ e $1.0 t$ con mesh fine oppure $0.5 t$ e $1.5 t$ con mesh grossolana (e $t\/2$, $3 t\/2$ per il profilo nello spessore), mentre per i dettagli al bordo piastra (*tipo b*) si adottano distanze fisse di $4, 8, 12" mm"$ (estrapolazione quadratica) o $5, 15" mm"$ (lineare).
]

#v(0.6em)

#block(breakable: false)[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left + horizon, center + horizon),
    [
      - *Metodo della tensione effettiva ($Delta sigma_"Eff"$).* Ricorre a modelli numerici puntuali agli *elementi finiti (FEM)* con mesh fitta al piede del cordone o a rilievi sperimentali per cogliere il picco reale d'intaglio (*notch stress*). Analogamente ai diagrammi di *Peterson* ($K_t, K_f$) per gli intagli classici, offre la massima fedeltà locale, ma è assai più oneroso sul piano computazionale rispetto ai metodi nominale e di *hot spot*.
    ],
    [
      #fig-safe(include "../../figs/collegamenti-saldati/ecm-c11-p3-19.typ", max-h: 4.5cm)
    ],
  )
]

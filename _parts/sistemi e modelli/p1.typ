#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

#set list(spacing: 0.55em)
= Sistemi e modelli

La meccanica strutturale studia l'equilibrio, la deformazione e la resistenza dei corpi solidi soggetti a carichi esterni e vincoli. Prima di analizzare le sollecitazioni interne e lo stato tensionale, occorre scegliere il modello geometrico più adeguato al componente reale e classificarne il sistema di vincoli dal punto di vista cinematico e statico.

#domanda-esame(numero: 1)[Spiegare la differenza tra modelli strutturali 1D e 2D; descrivere vincoli, GdL/GdV e classificazione cinematica e statica dei sistemi.]
== Modelli strutturali 1D, 2D e 3D

In funzione dei rapporti tra le tre dimensioni geometriche caratteristiche, i corpi strutturali vengono idealizzati mediante tre famiglie di modelli:

- *modelli monodimensionali (1D)*: comprendono *travi* e *aste*, caratterizzati da una dimensione longitudinale prevalente rispetto alle due dimensioni della sezione retta trasversale; il comportamento dell'intero corpo è ricondotto all'asse geometrico (luogo dei baricentri delle sezioni);
- *modelli bidimensionali (2D)*: comprendono *lastre* (caricate nel proprio piano), *piastre* (caricate ortogonalmente al proprio piano) e *gusci* (superfici curve), nei quali lo spessore è molto piccolo rispetto alle altre due dimensioni e il comportamento è descritto dalla superficie media;
- *modelli tridimensionali (3D)*: riguardano i solidi tozzi nei quali tutte e tre le dimensioni hanno lo stesso ordine di grandezza e nessuna direzione può essere condensata a priori (meccanica del continuo).

== Gradi di libertà, vincoli e classificazione dei sistemi

Un corpo rigido libero possiede $3$ *gradi di libertà* (GdL) nel piano (due traslazioni lungo gli assi coordinati e una rotazione attorno all'asse ortogonale) e $6$ GdL nello spazio (tre traslazioni e tre rotazioni). Un sistema formato da $m$ corpi rigidi liberi possiede quindi $3 m$ GdL nel piano.

I *vincoli* limitano gli spostamenti di uno o più punti della struttura introducendo un numero di *gradi di vincolo* (GdV) pari al numero di componenti di moto impedite, a ciascuno dei quali corrisponde una reazione vincolare incognita:

#block(breakable: false)[
  #set text(size: 9pt)
  #table(
    columns: (1.2fr, 0.55fr, 1.5fr, 1.4fr),
    inset: (x: 5pt, y: 4pt),
    align: (left, center, left, left),
    fill: (_, row) => if row == 0 { c-tabella-head } else if calc.odd(row) { white } else { c-tabella-stripe },
    table.header(
      text(fill: c-tabella-head-text, weight: "bold")[Vincolo piano],
      text(fill: c-tabella-head-text, weight: "bold")[GdV],
      text(fill: c-tabella-head-text, weight: "bold")[Movimenti impediti],
      text(fill: c-tabella-head-text, weight: "bold")[Reazioni vincolari],
    ),
    [*Carrello / appoggio*], [$1$], [Traslazione ortogonale al piano di scorrimento], [Forza $V$ normale al piano],
    [*Cerniera fissa*], [$2$], [Entrambe le traslazioni nel piano], [Forze $H$ e $V$ nel piano],
    [*Doppio pendolo* (bipendolo)], [$2$], [Rotazione e traslazione lungo l'asse dei pendoli], [Coppia $M$ e forza $H$ o $V$],
    [*Incastro*], [$3$], [Entrambe le traslazioni e la rotazione], [Forze $H$, $V$ e coppia $M$],
    [*Cerniera interna* ($m$ aste)], [$2 (m - 1)$], [Spostamento relativo tra i corpi collegati], [Coppie di forze interne $H, V$],
  )
]

Confrontando il numero complessivo di gradi di libertà $"GdL"$ con il numero di gradi di vincolo $"GdV"$ (e verificando l'efficacia geometrica dei vincoli), un sistema strutturale si classifica in tre categorie:

- *sistema isostatico* ($"GdV" = "GdL"$ con vincoli ben disposti): il numero di incognite vincolari eguaglia il numero delle equazioni cardinali della statica; il sistema è privo di moti rigidi e tutte le reazioni si determinano con la sola statica;
- *sistema iperstatico* ($"GdV" > "GdL"$ con vincoli ben disposti): i vincoli sono sovrabbondanti rispetto alle equazioni della statica (grado di iperstaticità $n = "GdV" - "GdL"$); occorre affiancare all'equilibrio le equazioni di congruenza cinematica;
- *sistema labile* o *ipostatico* ($"GdV" < "GdL"$, oppure $"GdV" gt.eq "GdL"$ con *vincoli mal disposti*, ad esempio tre cerniere allineate o carrelli con assi concorrenti): il sistema ammette almeno un atto di moto rigido e non è in equilibrio per un carico generico.

#domanda-esame(numero: 2)[Descrivere le ipotesi dell'elemento strutturale «asta» e ricavarne lo stato di tensione e di deformazione; descrivere le travature reticolari.]
== Elemento strutturale asta e travature reticolari

L'*asta* (o *biella*) è il modello strutturale monodimensionale più semplice e costituisce l'elemento base delle strutture reticolari. Essa è definita dalle seguenti ipotesi fondamentali:

- elemento rettilineo di lunghezza $l$ e sezione trasversale costante di area $A$;
- #ipotesi[materiale lineare elastico, omogeneo e isotropo] (modulo di Young $E$);
- vincolata alle due estremità tramite *cerniere ideali* prive di attrito;
- caricata #ipotesi[esclusivamente mediante forze concentrate applicate ai nodi], con peso proprio trascurabile.

In assenza di carichi trasversali e coppie applicate lungo l'asse o sui nodi, l'equilibrio alla rotazione di ciascuna asta impone che il taglio $T$ e il momento flettente $M_f$ siano identicamente nulli su tutta la lunghezza: l'unica caratteristica di sollecitazione presente è lo *sforzo normale* costante $N$ (l'asta lavora come *tirante* se $N > 0$ o come *puntone* se $N < 0$). Nelle ipotesi di #ipotesi[piccoli spostamenti e distribuzione uniforme sulla sezione], lo stato di tensione e di deformazione dell'asta è puramente uniassiale:

$
  sigma_(x x) = N / A, quad epsilon_(x x) = sigma_(x x) / E = N / (E A), quad Delta l = epsilon_(x x) l = (N l) / (E A)
$

=== Travature reticolari piane

Una *travatura reticolare* piana è una struttura composta da $a$ aste rettilinee collegate alle estremità in $n$ *nodi* tramite cerniere interne ideali e caricata esclusivamente ai nodi. Poiché ogni nodo nel piano possiede $2$ GdL traslazionali e la struttura richiede $v$ gradi di vincolo esterni ($v = 3$ per un vincolamento esterno isostatico), la condizione necessaria di isostaticità è:

$ a + v = 2 n quad ==> quad a = 2 n - 3 quad ("per " v = 3) $

Per determinare gli sforzi normali $N_i$ nelle aste di una travatura reticolare isostatica, una volta ricavate le reazioni vincolari esterne tramite l'equilibrio globale, si utilizzano due metodi equivalenti:

- *metodo dell'equilibrio ai nodi*: si isola sequenzialmente ciascun nodo in cui convergono al più due aste incognite e si scrivono le due equazioni di equilibrio alla traslazione ($sum F_x = 0$, $sum F_y = 0$);
- *metodo delle sezioni di Ritter*: si seziona idealmente la travatura tagliando al più tre aste non concorrenti in uno stesso punto e si impongono le tre equazioni di equilibrio ($sum F_x = 0$, $sum F_y = 0$, $sum M_P = 0$) su una delle due porzioni separate, scegliendo i poli di momento all'intersezione di due delle aste tagliate per isolare direttamente la terza.

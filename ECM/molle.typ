#import "@preview/cetz:0.3.4": canvas, draw
#set page(margin: 1.5cm)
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

= *Molle*
== Generalità e Barra di Torsione
=== Funzioni e Applicazioni delle Molle
Le molle sono organi di macchina ad elevata deformabilità elastica, capaci di deformarsi sotto carico e riprendere la forma originaria al cessare della sollecitazione, garantendo collegamenti elastici e adattativi.

Per operare correttamente, la molla deve lavorare esclusivamente in *campo elastico*: le tensioni non devono mai provocare *plasticizzazione*, che ne comprometterebbe la funzionalità e la capacità di ritornare all'estensione iniziale in modo ripetitivo. Grazie alla capacità di accumulare e restituire energia potenziale elastica, le molle trovano impiego in numerosi ambiti:
- *Assorbimento di urti e sovraccarichi:* attenuano impulsi dinamici e picchi di carico, proteggendo gli organi collegati.
- *Sospensioni auto e moto:* conferiscono rigidezza, filtrano le vibrazioni e limitano scuotimenti e rollio, garantendo comfort e stabilità.
- *Macchine industriali:* isolano le masse sospese da impulsi del terreno o azioni sismiche.
- *Attuatori e automazione:* trasmettono azioni, limitano gli spostamenti e forniscono la forza di richiamo elastico (es. ritorno di un pistone).
- *Trasduttori e strumenti di misura:* nei dinamometri e nei sensori elastici, la deformazione nota consente di misurare forze e vibrazioni.

=== Caratteristica della Molla ed Energia Immagazzinata
Il comportamento della molla è descritto dalla *curva caratteristica*, ossia il legame tra l'azione applicata (forza o momento) e la deformazione prodotta (spostamento o rotazione).

Nella maggior parte delle applicazioni si ricerca un *comportamento lineare*, governato dalla *rigidezza* (o costante elastica) $k$:
- Per una molla di traslazione: $F = k dot f$
- Per una molla di rotazione: $M = k dot theta$

dove $F$ ($"N"$) e $M$ ($"Nm"$) sono forza e momento, $f$ ($"m"$) e $theta$ ($"rad"$) sono freccia (spostamento) e rotazione, e $k$ si esprime in $"N/m"$ o $"Nm/rad"$.

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [L'energia potenziale elastica $W$ immagazzinata coincide con l'*area sottesa alla curva caratteristica*. Nel caso lineare tale area è un triangolo:

$ W = frac(F f, 2) $

(ovvero $W = frac(M theta, 2)$ per molle di rotazione). Quando la rigidezza varia con il carico (ad esempio con legge cubica), la caratteristica devia dalla linearità presentando due regimi di non linearità:],
  [
#include "figs/molle/molle-fig01.typ"
  ],
)

- *_Softening_ (cedevolezza progressiva):* al crescere del carico la rigidezza diminuisce; a parità di forza la deformazione è maggiore rispetto al caso lineare.
- *_Hardening_ (irrigidimento progressivo):* al crescere del carico la rigidezza aumenta, rendendo il sistema progressivamente più rigido.

=== Il Paradigma della Barra di Torsione
#grid(
  columns: (1.2fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Il modello di riferimento più vicino alla teoria classica della trave, usato come paradigma per le molle ad elica cilindrica, è la *barra di torsione*: una trave cilindrica a sezione circolare incastrata a un'estremità e vincolata all'altra da un *supporto che elimina la flessione* indotta dalla forza $F$ sul braccio rigido (leva o piattello) di lunghezza $r$, lasciando la barra in *torsione pura*. Sotto il momento torcente $M_t = F dot r$, la tensione tangenziale massima $tau_"max"$ si ottiene tramite il modulo di resistenza a torsione $W_t$: $ tau_"max" = frac(M_t, W_t) = frac(F r, pi d^3 / 16) $],
  [
#image("images/molle/barra di torsione.png",width:80%)
  ],
)


L'angolo di torsione $theta$ tra le estremità dipende dalla lunghezza $l$, dal *modulo di elasticità tangenziale* $G$ e dal momento d'inerzia polare $I_p$:

$ theta = frac(M_t l, G I_p) = frac(F r l, G pi d^4 / 32) $

La freccia $f$ (spostamento verticale del punto di applicazione di $F$) è l'arco descritto dal braccio $r$ nella rotazione $theta$:

$ f = theta r = frac(32 F r^2 l, pi d^4 G) $

Dalla proporzionalità lineare tra $F$ ed $f$ si ricava la rigidezza $k$ della barra di torsione:

$ k = frac(F, f) = frac(pi G d^4, 32 r^2 l) $

dove il modulo tangenziale $G$ è legato al modulo di Young $E$ e al coefficiente di Poisson $nu$ da:

$ G = frac(E, 2(1+nu)) $

=== Dettagli Costruttivi e Applicazioni della Barra di Torsione
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Le estremità vincolate della barra richiedono accorgimenti specifici. Il collegamento impiega spesso un *profilo scanalato*, che trasmette il momento torcente e le reazioni vincolari lasciando un minimo grado di libertà assiale per compensare dilatazioni termiche o disturbi assiali. Nel raccordo tra la testa scanalata (diametro maggiore) e il tratto attivo centrale (diametro minore) è essenziale un *ampio raggio di raccordo* per ridurre la concentrazione delle tensioni (effetto di intaglio).],
  [
#include "figs/molle/molle-fig02.typ"
  ],
)

In alternativa si adottano teste esagonali o poligonali, idonee a trasmettere il momento consentendo piccoli adattamenti assiali.

Un impiego classico è la *barra stabilizzatrice* (o barra anti-rollio) delle sospensioni automobilistiche:
- In curva le forze inerziali centrifughe causano trasferimento di carico e diversa aderenza tra ruote interne ed esterne, innescando il rollio.
- Montata trasversalmente tra i due bracci della sospensione, la barra subisce torsione quando le ruote hanno escursioni verticali asimmetriche (una si comprime, l'altra si estende).
- La rigidezza torsionale della barra contrasta la differenza di escursione, modera lo sbilanciamento dei carichi, riduce l'angolo di rollio e migliora stabilità, sicurezza e smorzamento delle vibrazioni in curva.

#nota[
  *Nota d'esame — Caratteristica elastica, energia e passaggio dalla barra alla molla elicoidale:* ricordare la curva caratteristica $F(f)$ (lineare, _softening_, _hardening_) e il significato geometrico dell'energia potenziale elastica $W = F f / 2$ come area sottesa alla curva. La *barra di torsione* è il modello ideale a torsione pura di De Saint-Venant (asse rettilineo, distribuzione lineare di $tau$); la *molla ad elica cilindrica* ne è l'avvolgimento su un cilindro, dove intervengono in più l'*effetto di curvatura* (spostamento dell'asse neutro verso l'interno) e l'azione tagliante, corretti dal coefficiente di Wahl $lambda'$.
]

== Molle ad elica cilindrica
#grid(
  columns: (1.3fr, 1fr),
  column-gutter: -3em,
  align: (left + horizon, center + horizon),
  [Le *molle ad elica cilindrica* sono assimilabili a barre di torsione avvolte a elica su un cilindro ideale. La loro geometria si descrive su due scale:
- *Geometria macroscopica:* ingombro del cilindro ideale di diametro $D = 2r$, dove il raggio $r$ è la distanza tra l'asse centrale (lungo cui agisce la risultante delle forze $F$ applicate ai piattelli o alle estremità) e il centro della sezione trasversale del filo. L'avvolgimento è definito dall'angolo d'elica $alpha$, dal passo $p$ e, a riposo (molla scarica su piano), dalla *lunghezza libera* $L_0$.
- *Geometria locale:* filo metallico avvolto a sezione trasversale circolare di diametro $d$.],
  [
#include "figs/molle/molle-fig03.typ"
  ],
)

A seconda del verso del carico assiale $F$, che comprime o estende la molla consentendo a una massa collegata un moto traslatorio, si parla impropriamente di molle di trazione o molle di compressione. Tale terminologia genera un equivoco: macroscopicamente la molla appare compressa o tesa, ma localmente il comportamento meccanico del materiale è governato quasi interamente dalla *torsione del filo*, come una barra di torsione estesa dalla base vincolata alla sezione di carico ma avvolta a elica.

Poiché la barra di torsione è incurvata su se stessa, la *curvatura* altera la distribuzione tensionale nella sezione circolare del filo: occorre quindi correggere i risultati della *teoria di De Saint-Venant* mediante opportuni coefficienti correttivi che tengano conto sia dell'effetto di curvatura sia dell'azione tagliante.

L'evidenza sperimentale della torsione emerge comprimendo assialmente tre configurazioni di molle (con estremità appoggiata su cuscinetto):
1. *Singolo principio:* un'unica elica continua produce una rotazione evidente dell'estremità libera per torsione del filo.
2. *Doppio principio:* due fili avvolti in contrapposizione (elica destrorsa e sinistrorsa) compensano parzialmente le rotazioni, riducendo la torsione complessiva.
3. *Due eliche in serie* (separate da un anello centrale, una sinistrorsa e una destrorsa): la rotazione del primo tratto è compensata dal secondo, annullando l'angolo di rotazione netto.

=== Caratteristiche di sollecitazione e parametri geometrici
#grid(
  columns: (1.3fr, 1fr),
  column-gutter: 1em,
  align: (left + top, center + horizon),
  [Per determinare le tensioni nel materiale si analizza una generica sezione circolare del filo (diametro $d$), il cui baricentro dista $r$ dalla retta d'azione della forza verticale $F$ lungo l'asse del cilindro. Essendo la sezione inclinata dell'*angolo d'elica* $alpha$, la forza $F$ si scompone in componente normale e tangenziale al piano della sezione; trasportandole al centro della sezione si ottengono quattro *caratteristiche di sollecitazione*:],
  [#include "figs/molle/molle-fig04.typ"],
)
#grid(
  columns: (1.4fr, 1fr),
  column-gutter: -4em,
  align: (left + horizon, center + horizon),
  [- *Momento torcente:*
$ M_t = F cos alpha dot r tilde.eq F r $
- *Taglio* nel piano della sezione:
$ T = F cos alpha tilde.eq F $
- *Momento flettente:*
$ M_f = F sin alpha dot r tilde.eq 0 $
- *Sforzo normale* alla sezione:
$ N = F sin alpha tilde.eq 0 $],
  [#include "figs/molle/molle-fig05.typ"],
)

#grid(
  columns: (1.5fr, 1fr),
  column-gutter: -2em,
  align: (left + horizon, center + horizon),
  [Nello schema frontale a lato la *spira* è rappresentata dalla sezione circolare del filo di diametro $d$. Nelle molle ordinarie l'angolo d'elica $alpha$ è piccolo, quindi $cos alpha tilde.eq 1$ e $sin alpha tilde.eq 0$: le componenti $M_f$ e $N$ risultano trascurabili e vengono omesse nello schema operativo, lasciando come *azioni dominanti* il momento torcente $M_t tilde.eq F r$ e il taglio $T tilde.eq F$. Tuttavia $M_f$ e $N$ esistono fisicamente e diventano non trascurabili qualora $alpha$ aumenti sensibilmente.],
  [
#include "figs/molle/molle-fig06.typ"
  ],
)

#nota[
  *Nota d'esame — Equivoco terminologico e scomposizione delle azioni:* le molle elicoidali dette "di trazione" o "di compressione" lavorano localmente a *torsione* (con contributo secondario di taglio), non a sforzo assiale puro. Saper motivare — tramite la scomposizione della forza $F$ con l'angolo d'elica $alpha$ — perché $M_t tilde.eq F r$ e $T tilde.eq F$ dominano mentre $M_f$ e $N$ sono trascurabili per $alpha$ piccolo costituisce una frequente domanda d'esame.
]

I principali parametri geometrici e progettuali della molla sono:
- *Lunghezza equivalente* ($l_(e q)$): sviluppo totale del filo attivo, pari alla circonferenza $2 pi r$ divisa per $cos alpha$ e moltiplicata per le spire efficaci $i$:
$ l_(e q) = frac(2 pi r, cos alpha) i tilde.eq pi D i $
- *Rapporto caratteristico* ($c$): rapporto di scala tra diametro dell'elica e diametro del filo:
$ c = frac(D, d) $
In progettazione si adotta l'*intervallo ottimale* $c = 7 div 12$ (in analogia al proporzionamento tra larghezza di fascia e modulo nelle ruote dentate).
- *Numero di spire efficaci* ($i$): spire che partecipano effettivamente alla deformazione elastica, escludendo le *spire morte* (incomplete, ancorate o bloccate agli attacchi, incapaci di ruotare a torsione); per questo $i$ può differire dal numero di spire contate visivamente.

=== Calcolo della tensione massima e della freccia (Coefficiente di Wahl)
Nella barra di torsione rettilinea (De Saint-Venant), tensione tangenziale massima e freccia valgono:
$ tau_"max" = frac(M_t, W_t) = frac(F r, pi d^3 / 16) $
$ f = theta r = frac(32 F r^2 l, pi d^4 G) $

Per la molla ad elica cilindrica, invece di usare formule analitiche separate per travi curve, si conserva il modello di De Saint-Venant introducendo i *coefficienti correttivi* $lambda'$ e $lambda''$:
$ tau_"max" = lambda' frac(F r, pi d^3 / 16) = lambda' frac(8 F D, pi d^3) = lambda' frac(8 F c, pi d^2) $
$ f = lambda'' frac(F r^2 l_(e q), pi d^4 G / 32) = lambda'' frac(8 F D^3 i, G d^4) = lambda'' frac(8 F c^3 i, G d) $

Nell'intervallo progettuale $c = 7 div 12$, i coefficienti assumono le espressioni (con $lambda'$ *coefficiente di Wahl*):
$ lambda' = frac(4c - 1, 4c - 4) + frac(0.615, c) quad "(Wahl)" $
$ lambda'' = 1 $

In $lambda'$, il primo termine $frac(4c - 1, 4c - 4)$ modella l'*effetto di curvatura* sulla torsione e il secondo $frac(0.615, c)$ l'*effetto tagliante*. Il rapporto $c = D/d$ governa direttamente la rigidezza:
- $c < 7$ (spira stretta, filo grosso): molla *molto rigida* e fortemente sollecitata.
- $c > 12$ (spira ampia, filo sottile): molla *molto flessibile*, con frecce pronunciate e scarso impiego pratico.

#nota[
  *Nota d'esame — Formule di Wahl e curvatura vs intaglio:* le espressioni di $tau_"max" = lambda' frac(8 F D, pi d^3) = lambda' frac(8 F c, pi d^2)$, $f = lambda'' frac(8 F c^3 i, G d)$ e il coefficiente di Wahl $lambda' = frac(4c - 1, 4c - 4) + frac(0.615, c)$ (con $lambda'' = 1$ per $c = 7 div 12$) vanno conosciute a memoria. A differenza dell'effetto di intaglio, l'effetto di curvatura interessa un'ampia porzione della sezione resistente e *non* beneficia del _recovering_ (ridistribuzione plastica locale): va quindi sempre incluso nel calcolo.
]

=== Effetto della curvatura, taglio e confronto con l'effetto di intaglio
#grid(
  columns: (1fr, 1fr),
  rows: 2,
  column-gutter: 02em,
  row-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [Nella barra ad asse rettilineo (a), secondo De Saint-Venant, l'*asse neutro* coincide con l'asse geometrico della sezione, generando un gradiente lineare e simmetrico delle tensioni tangenziali. Nella *trave curva* (sia a flessione sia a torsione), una curvatura accentuata sposta invece l'asse neutro (luogo dei punti a tensione e deformazione nulla) verso l'interno del raggio di curvatura.],
  [
#include "figs/molle/molle-fig07.typ"
  ],
  [Di conseguenza, nella barra ad asse curvo (b) la distribuzione delle tensioni tangenziali lungo il diametro della sezione non è più lineare e simmetrica (con valori $tau = frac(T c, J)$ agli estremi, dove nella notazione anglosassone $T = M_t$ è il momento torcente, $c = d/2$ il raggio esterno del filo e $J = I_p$ il momento d'inerzia polare), ma diventa *non lineare e sbilanciata*: sulle *fibre interne* si sviluppa un picco $tau > frac(T c, J)$, mentre sulle fibre esterne si raggiunge un valore inferiore $tau < frac(T c, J)$.],
  [
#include "figs/molle/molle-fig08.typ"
  ],
)

Scorporando i due contributi della tensione tangenziale massima si ottiene:
- *Effetto della curvatura:*
$ tau_("max,tors") = frac(4c - 1, 4c - 4) frac(F r, pi d^3 / 16) $
- *Effetto del taglio:* proporzionale a $F / (pi d^2 / 4)$ con fattore $1.23$ per sezione circolare; espresso in funzione di $c$, fornisce il secondo addendo di Wahl:
$ tau_("max,taglio") = 1.23 frac(F, pi d^2 / 4) = frac(0.615, c) frac(F r, pi d^3 / 16) $

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  row-gutter: 1em,
  rows: 2,
  align: (left + top, center + horizon),
  [Nonostante la somiglianza formale con il fattore di concentrazione delle tensioni $K_t = frac(sigma_"peak", sigma_"nominal")$ dell'*effetto di intaglio*, i due fenomeni sono fisicamente molto diversi. Nell'intaglio il picco tensionale resta confinato in una fascia superficiale sottilissima, rendendo applicabili nei materiali duttili *plasticizzazione locale* e ridistribuzione delle tensioni (_recovering_).],
  [#include "figs/molle/molle-fig09.typ"],
  [Nell'*effetto di curvatura*, invece, lo spostamento dell'asse neutro verso il raggio interno (come nelle molle o nel gancio di un moschettone) altera il gradiente su una porzione ampia e percentualmente dominante della sezione resistente. Di conseguenza la curvatura è molto dannosa: *non* consente di affidarsi al _recovering_ e l'intensificazione della tensione va sempre inclusa nel calcolo.],
  [#include "figs/molle/molle-fig10.typ"],
)

=== Determinazione delle spire efficaci, lunghezza libera e lunghezza a pacco
Nota la rigidezza $k$, il *numero di spire efficaci* $i$ si ricava dalla freccia ($lambda'' = 1$ per $c = 7 div 12$):
$ f = lambda'' frac(8 F c^3 i, G d) = frac(F, k) arrow.r.double i = frac(G d, 8 c^3 k) $

Il legame tra spire efficaci $i$, spire totali $n$, lunghezza libera $L_0$ (in funzione del passo $p$, distanza assiale tra punti omologhi di spire successive come nelle filettature) e *lunghezza a pacco* $L_b$ dipende dalla lavorazione delle estremità (in figura da sinistra a destra, (1)–(4)):
1. *Estremità semplice (1):* anelli completi lasciati nella posizione di avvolgimento e debolmente vincolati (es. dinamometri); tutte le spire lavorano a torsione ($n = i$).
2. *Estremità semplice e molata (2):* molatura piana delle estremità per creare appoggio; l'incastro irrigidisce le porzioni terminali, sottraendo una spira efficace ($n = i + 1$).
3. *Estremità troncata (3):* spire terminali piegate (mini-plasticizzazione locale) in battuta piana; il vincolo esteso blocca due spire ($n = i + 2$).
4. *Estremità troncata e molata (4):* spire terminali sia piegate sia molate, con vincolo esteso analogo al caso precedente ($n = i + 2$).

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Le relazioni analitiche per le quattro configurazioni (1)–(4) (da sinistra a destra in figura) sono riassunte nella seguente tabella:

#table(
  columns: 4,
  align: (left, center, center, center),
  [*Tipo di estremità*], [$n$], [$L_0$], [$L_b$],
  [*Semplice (1)*], [$i$], [$i p + d$], [$(i + 1) d$],
  [*Semplice e Molata (2)*], [$i + 1$], [$p(i + 1)$], [$d(i + 1)$],
  [*Troncata (3)*], [$i + 2$], [$i p + 3d$], [$(i + 3) d$],
  [*Troncata e Molata (4)*], [$i + 2$], [$i p + 2d$], [$(i + 2) d$],
)],
  [
#include "figs/molle/molle-fig11.typ"
  ],
)

=== Gioco residuo sotto carico massimo

#grid(
  columns: (1fr, 1fr),
  column-gutter: 0em,
  align: (left + horizon, center + horizon),
  [La *lunghezza a pacco* $L_b$ si raggiunge quando, comprimendo la molla, tutte le spire vanno perfettamente a contatto tra loro. In questa condizione di *impacchettamento* il comportamento meccanico si altera del tutto: le spire non lavorano più come barre di torsione libere di ruotare elasticamente, ma trasmettono una pressione di contatto diretta comportandosi come un blocco o tubo rigido di metallo.],
  [#include "figs/molle/molle-fig12.typ"],
)
Per mantenere la funzione elastica anche sotto il carico massimo di esercizio $F_"max"$, la molla non deve mai andare completamente a pacco. Si impone quindi la *condizione anti-impacchettamento* sulla lunghezza $L_(F "max")$:
$ L_(F "max") gt.eq L_b + g_"res" i $
dove $g_"res"$ è il *gioco residuo* (luce minima tra spire efficaci adiacenti), stimato indicativamente (secondo applicazione e norma) come:
$ g_"res" tilde.eq frac(d, 4) $
Note $L_(F "max")$ e la freccia massima $f_"max"$, restano determinati la lunghezza libera $L_0$ e il passo $p$.
#grid(
  columns: (0.6fr, 1fr),
  column-gutter: 0em,
  align: (left + horizon, center + horizon),
  [Il funzionamento complessivo della molla nell'intervallo di missione tra $F_"min"$ e $F_"max"$ (noti i dati di progetto $d$, $i$ e $k$) si sintetizza nello *schema classico di officina*, che mette in relazione le diverse lunghezze caratteristiche e le relative frecce:],
  [
#include "figs/molle/molle-fig13.typ"
  ],
)
- *Carico nullo:* altezza pari alla lunghezza libera $L_0$.
- *Carico minimo* ($F_"min"$): prima freccia e riduzione alla lunghezza $L_(F "min") < L_0$.
- *Carico massimo* ($F_"max"$): freccia massima e riduzione alla lunghezza $L_(F "max") < L_(F "min")$.
- *Limite di impacchettamento* ($L_b$): altezza minima, rispetto alla quale $L_(F "max")$ deve conservare almeno il margine complessivo $i dot g_"res"$.

#nota[
  *Nota d'esame — Schema d'officina delle lunghezze caratteristiche:* saper tracciare correttamente la sequenza delle altezze $L_0 > L_(F "min") > L_(F "max") > L_b$ e imporre la condizione anti-impacchettamento $L_(F "max") gt.eq L_b + i dot g_"res"$ (con $g_"res" tilde.eq d/4$) è esplicitamente richiesto all'esame per collegare i vincoli geometrici di ingombro alla scelta del passo $p$.
]

== Processi di lavorazione, Verifiche di resistenza e Complessi di molle

=== Processi di lavorazione delle molle a elica
Le molle elicoidali si fabbricano mediante *formatura a caldo* oppure *formatura a freddo*:
- *Formatura a caldo:* il filo viene riscaldato a $900 degree "C"$ e avvolto su tornio ad alta temperatura, facilitando la deformazione plastica per ottenere diametro e passo desiderati; seguono tempra in olio e rinvenimento.
- *Formatura a freddo:* si parte da filo già bonificato, avvolto a freddo e guidato alla troncatura di uscita; segue un trattamento termico di distensione a $400 degree "C"$ per $30$ minuti.

Entrambi i cicli si concludono con le stesse operazioni di finitura e collaudo: assestamento a pacco, *pallinatura* superficiale, verniciatura a polvere con riscaldamento in forno (protezione anticorrosione) e *taratura* finale per rilevare la caratteristica elastica forza–freccia effettiva. Poiché le condizioni metallurgiche e tecnologiche dei due processi differiscono sensibilmente, la normativa adotta criteri e formule di verifica distinti.

=== Resistenza statica in esercizio: molle formate a freddo e a caldo
La *verifica statica* confronta la tensione tangenziale nominale in esercizio $tau_("nom")$ (calcolata col modello barra di torsione corretto dal coefficiente di Wahl $lambda'$) con la tensione tangenziale ammissibile $tau_("amm")$:

$ tau_("nom") = lambda' frac(8 F D, pi d^3) lt.eq tau_("amm") $

La formula di $tau_("nom")$ è identica nei due processi; varia invece la definizione di $tau_("amm")$.

Per le *molle formate a freddo* (norma *DIN 17223*) si assume come riferimento il carico unitario di rottura $R_m$, poiché questi fili hanno resistenze elevatissime, comportamento tendenzialmente fragile e un calo di resistenza al crescere del diametro $d$ dovuto all'*effetto scala*. La norma distingue tre classi — (1) acciai non legati per alte sollecitazioni, (2) acciai per molle bonificati, (3) acciai per molle da valvola — con $R_m$ che scende da $1668 div 2266 "MPa"$ ($d = 1 "mm"$) a $1256 div 1324 "MPa"$ ($d = 10 "mm"$; in ambito automotive si impiegano tipicamente fili $d = 7 div 10 "mm"$):

$ tau_("amm") = 0.5 R_m $

Il fattore $0.5$ converte la tensione normale in tangenziale (analogia del *cerchio di Mohr*); sebbene manchi un coefficiente di sicurezza esplicito, le incertezze di materiale e processo sono già assorbite in modo cautelativo nei valori puntuali di $R_m$ tabulati.

Per le *molle formate a caldo* (acciai temprati e rinvenuti secondo *DIN 2076*, es. acciai al carbonio C40–C100 e legati a Si, Cr, V, Ni come 50Si7, 55Si8, 60SiCr8, 50CrV4, 52SiCrNi8, con $R_m = 1200 div 1850 "MPa"$, $R_(p 0.2) = 1050 div 1350 "MPa"$ e $A_"%" = 4 div 8%$), si adotta invece il carico di snervamento $R_(p 0.2)$, molto vicino a $R_m$ e conservativo rispetto all'insorgenza dei fenomeni plastici:

$ tau_("amm") = 0.9 frac(R_(p 0.2), sqrt(3)) $

I due coefficienti hanno significati precisi:
1. Il *margine di sicurezza* $0.9$ compensa le incertezze del materiale, poiché le tabelle non declinano $R_(p 0.2)$ puntualmente sul diametro $d$.
2. Il divisore $sqrt(3)$ converte la tensione normale in tangenziale secondo il *criterio di Von Mises* per materiali duttili ($sigma_("id") = sqrt(sigma^2 + 3 tau^2)$).

#nota[
  *Nota d'esame — Verifica statica a freddo vs a caldo:* entrambe le espressioni di $tau_"amm"$ sono richieste a memoria. A *freddo* (DIN 17223): $tau_"amm" = 0.5 R_m$ (riferimento a rottura + Mohr, effetto scala già inglobato in tabella). A *caldo* (DIN 2076): $tau_"amm" = 0.9 R_(p 0.2) / sqrt(3)$ (riferimento a snervamento + margine di sicurezza $0.9$ + criterio di Von Mises).
]

=== Acciaio per molle
#grid(
  columns: (1fr, 1.2fr),
  column-gutter: 0em,
  align: (left + horizon, center + horizon),
  [Gli *acciai per molle* uniscono altissima resistenza e *campo elastico lineare* molto esteso. Rispetto a un acciaio comune da costruzione (dove il pianerotto di snervamento è basso rispetto a $R_m$, limitando l'energia elastica assorbibile), un acciaio per molle secondo *UNI-EN 10270-2* (_Filo di acciaio per molle meccaniche_, es. VDSiCrV, FDSiCrV) raggiunge $R_m = 1500 div 2400 "MPa"$ con $R_(p 0.2)$ molto prossimo a $R_m$ — grazie anche al *silicio (Si)* — offrendo un'ampia area elastica a fronte di un ridotto allungamento a rottura $A_"%"$.],
  [
#include "figs/molle/molle-fig14.typ"
  ],
)

=== Verifica a fatica: caratterizzazione sperimentale e diagramma di Haigh
La caratterizzazione a fatica si esegue direttamente sulla molla tramite prove cicliche di trazione–compressione o sola compressione. Le macchine di prova variano anche la frequenza di carico (per valutare sensibilità e smorzamento interno) e riproducono profili di missione riconducibili a curve cumulate (*regola di Miner*).

Dai dati sperimentali si costruisce un *diagramma di Haigh stimato* adimensionalizzato, con tensione media $tau_m / R_m$ in ascissa e alternata $tau_a / R_m$ in ordinata. Le *rette di Goodman* per diversi livelli di vita ($10^3, 10^4, 10^5, 10^6$ cicli, quest'ultima pari alla vita illimitata) intercettano l'asse verticale ai valori:
- *Vita illimitata* ($10^6$ cicli): $tau_a / R_m = 0.29$, coerente con $tau_(D-1) tilde.eq 0.58 sigma_(D-1)$ e $sigma_(D-1) tilde.eq 0.5 R_m$ (*criterio di Bach*), da cui $tau_(D-1) tilde.eq 0.29 R_m$;
- *Vite a termine* ($10^5$, $10^4$, $10^3$ cicli): risalendo la zona 2 della curva di Wöhler verso il limite statico $0.9 R_m$, le intercette salgono a $0.39$, $0.54$ e $0.72$.

#grid(
  columns: (1fr, 1.5fr),
  column-gutter: -3em,
  align: (left + horizon, center + horizon),
  [Contrariamente al *criterio di Sines* (che escluderebbe l'effetto della tensione media per sole tensioni tangenziali), nelle molle emerge sperimentalmente una netta dipendenza da $tau_m$: tutte le rette convergono sull'ascissa a $tau_m / R_m = 0.8$ (fattore $0.8$ cautelativo rispetto a $1$ per incertezze su $R_m$). È tracciata inoltre la bisettrice di parità ($tau_a / R_m = tau_m / R_m$), corrispondente al *carico pulsante dallo zero*.],
  [#include "figs/molle/molle-fig15.typ"],
)

=== Processo ed effetto della pallinatura (_shot peening_)
La resistenza a fatica dipende fortemente dai trattamenti superficiali. La *pallinatura* (_shot peening_) proietta un getto calibrato di micropallini sulla superficie del filo tramite turbine centrifughe (es. macchina *Pangborn PNE-2M* a 2 turbine in linea, produttività $tilde.eq 900 "pezzi/h"$), mentre le molle avanzano su una guida spinte da pulsori.

Ogni impatto genera un microcratere con deformazione plastica localissima, inducendo *tensioni residue di compressione* in superficie. Poiché nella torsione la $tau$ è massima proprio sulla superficie esterna del filo, il carico applicato deve prima vincere tale stato compressivo residuo prima di raggiungere valori critici. Sul diagramma a vita infinita ($tau_"min"$ vs $tau_"max"$, $> 2 dot 10^6$ cicli), il limite di fatica cresce nettamente (nell'esempio sperimentale visto a lezione passa da $510 "MPa"$ a $689 "MPa"$).

#nota[
  *Nota d'esame — Pallinatura come trattamento meccanico anti-fatica:* il trattamento di pallinatura sulle molle elicoidali rappresenta l'esempio applicativo di riferimento per la domanda aperta sui trattamenti meccanici che incrementano la resistenza a fatica: le micro-indentazioni superficiali inducono tensioni residue di compressione in grado di innalzare sensibilmente il limite a vita infinita (es. da $510 "MPa"$ a $689 "MPa"$).
]

=== Verifica a fatica secondo le normative DIN
Le norme tedesche confrontano l'*escursione tensionale nominale* $Delta tau_("nom")$ (legata a $Delta F = F_"max" - F_"min"$) con l'escursione ammissibile $Delta tau_("amm")$.

Per le *molle formate a freddo* (*DIN 17223*):

$ Delta tau_("nom") = lambda' Delta F frac(8 D, pi d^3) lt.eq Delta tau_("amm") $

$ Delta tau_("amm") = b_d Delta tau_0 - b_tau tau_"min" $

dove $lambda'$ è il coefficiente di Wahl, $Delta tau_0$, $b_d$ (effetto scala sul diametro $d$) e $b_tau$ (peso della tensione minima/media) sono coefficienti tabulati, mentre $tau_"min"$ include il fattore correttivo di taglio $lambda'''$:

$ tau_"min" = lambda''' frac(8 F_"min" D, pi d^3), quad quad lambda''' = 1 + frac(0.5, c) $

La norma distingue le tre classi — (1) non legati per alte sollecitazioni, (2) bonificati, (3) da valvola — separando molle non pallinate ($Delta tau_0 = 315 div 450 "MPa"$, $b_tau = 0.20 div 0.27$) da pallinate ($Delta tau_0 = 410 div 570 "MPa"$, $b_tau = 0.18 div 0.26$), con $b_d = 1$ per $d = 1 div 5 "mm"$ e decrescente fino a $0.69$ per diametri superiori (valori puntuali da tabella).

Per le *molle formate a caldo* (*DIN 17221*), l'espressione di $Delta tau_("nom")$ resta identica:

$ Delta tau_("nom") = lambda' Delta F frac(8 D, pi d^3) lt.eq Delta tau_("amm") $

con $Delta F = F_"max" - F_"min"$ e $lambda'$ coefficiente di Wahl, ma $Delta tau_("amm")$ è tabulato direttamente per *fatica all'origine* ($F_"min" = 0$) in funzione del diametro $d = 10 div 50 "mm"$ (decrescente per effetto scala) e della finitura superficiale:
- *Acciaio laminato:* $Delta tau_("amm") = 80 div 120 "MPa"$;
- *Acciaio rettificato:* $Delta tau_("amm") = 200 div 320 "MPa"$;
- *Acciaio rettificato e pallinato:* $Delta tau_("amm") = 240 div 380 "MPa"$.

Poiché la fatica all'origine ($tau_m eq.not 0$) è più gravosa sul diagramma di Haigh della sollecitazione puramente alternata ($tau_m = 0$), tale limite è utilizzabile in via cautelativa anche in regime alternato (es. attuatori).

=== Fenomeni secondari: ingobbamento e sfarfallamento
#grid(
  columns: (1.1fr, 1fr),
  column-gutter: -1em,
  align: (left + horizon, center + horizon),
  [Nelle molle di compressione snelle ($L_0$ elevata rispetto a $D$) e non guidate può insorgere instabilità elastica per carico di punta, detta *ingobbamento* (_buckling_). Il *carico critico* vale:

$ F_("crit") = k L_0 K_L $

dove $k$ è la rigidezza, $L_0$ la lunghezza libera e $K_L$ un coefficiente adimensionale tabulato in funzione del *rapporto di snellezza* $L_0 / D$ e dei vincoli terminali (estremi incernierati, liberi di ruotare, oppure estremi incastrati, saldamente ancorati).],
  [#include "figs/molle/molle-fig16.typ"],
)

Per evitare l'instabilità occorre $F_"max" < F_("crit")$: al crescere di $L_0 / D$ (da $1$ a $8$), $K_L$ crolla da $0.72$ a $0.04$ con *estremi incernierati* e da $0.72$ a $0.19$ con *estremi incastrati*. Costruttivamente il fenomeno si previene anche guidando la molla entro pareti o sedi laterali.

Sotto carichi dinamici alternati con frequenza vicina alla frequenza propria si manifesta la risonanza (*sfarfallamento* delle spire): alcune spire oscillano violentemente mentre altre restano ferme ai nodi modali, portando a sovrasollecitazione e rottura. Per scongiurarlo si impone che la *prima frequenza propria* della molla sia almeno $20$ volte la frequenza del carico:

$ lambda_(1, "molla") = frac(d, D l_(e q)) sqrt(frac(G, 8 rho)), quad quad l_(e q) = pi D i $

$ lambda_(1, "molla") gt.eq 20 dot lambda_("carico") $

dove $G$ è il modulo tangenziale e $rho$ la densità (qualitativamente $lambda_1 prop sqrt(k/m)$, quindi ci si allontana dalla risonanza agendo sulla rigidezza $k$).

=== Procedura di calcolo per molle di torsione (ad elica cilindrica)
Il dimensionamento di una molla ad elica cilindrica (filo lavorante a torsione) è un *calcolo iterativo di verifica*. Sono in genere noti l'ingombro disponibile ($tilde.eq D$), carico e freccia massimi (o $k$ e uno dei due, con $k = frac(Delta F, Delta f) = frac(F_"max", f_"max")$), e talvolta $L_(F "max")$ per vincoli di ingombro e anti-interferenza.

La sequenza operativa in 11 passi prevede:
1. Scelta di un diametro unificato di tentativo $d = D/7 div D/12$ (affinché il rapporto $c$ risulti proporzionato), del materiale ($R_m$, $R_(p 0.2)$) e della formatura (a freddo o a caldo).
2. Calcolo del rapporto caratteristico $c = D/d$.
3. Calcolo della tensione statica massima:
   $ tau_"max" = lambda' frac(8 F_"max" D, pi d^3) = lambda' frac(8 F_"max" c, pi d^2) $
4. *Verifica statica* (a freddo o a caldo): se fallisce, aumentare *prima* il diametro $d$ e cambiare materiale solo se si esce dai limiti geometrici, tornando al passo 2.
5. *Verifica a fatica* (se richiesta): in caso negativo, intervenire analogamente su $d$ o materiale e tornare al passo 2.
6. Calcolo delle spire efficaci:
   $ i = frac(G d, 8 c^3 k) $
7. Calcolo della lunghezza a pacco $L_b$ (dalla tabella delle estremità).
8. Verifica della lunghezza sotto carico massimo (con gioco residuo $g_"res" = d/4$ o da specifica):
   $ L_(F "max") gt.eq L_b + g_"res" i $
9. Calcolo della lunghezza libera a riposo:
   $ L_0 = L_(F "max") + f_"max" $
10. Eventuale verifica a *sfarfallamento* (agendo eventualmente sulla rigidezza $k$).
11. Eventuale verifica a *ingobbamento* ($F_"max" < F_("crit")$).

Un'applicazione automobilistica classica è la *sospensione MacPherson*, in cui la molla elicoidale è coassiale all'ammortizzatore tra telaio e mozzo ruota (con cerniere al telaio).

#nota[
  *Nota d'esame — Procedura iterativa di progetto e criterio sfarfallamento:* la sequenza iterativa in 11 passi è una tipica domanda aperta dello scritto d'esame. Da sottolineare la logica decisionale ai passi 4–5 (aumentare prima il diametro $d$ del filo e cambiare materiale solo se si esce dai limiti geometrici) e, per la verifica a sfarfallamento, il requisito essenziale $lambda_(1,"molla") gt.eq 20 dot lambda_"carico"$ (molto più importante della memorizzazione dell'espressione esplicita di $lambda_(1,"molla")$).
]

=== Complessi di molle: collegamento in parallelo e in serie
#grid(
  columns: (1.1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Quando più molle operano insieme, la rigidezza equivalente dipende dal tipo di collegamento.

Nel collegamento *in parallelo* (es. molle concentriche tra gli stessi piani d'appoggio), le molle hanno uguale freccia e il carico totale è la somma delle forze:

$ f = f_1 = f_2, quad quad F = F_1 + F_2 $

$ F = k f = (k_1 + k_2) f arrow.r.double k = k_1 + k_2 $

Per $N$ molle in parallelo:

$ k = sum_(i=1)^N k_i $],
  [
#include "figs/molle/molle-fig17.typ"
  ],
)

#v(1em)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Nel collegamento *in serie* (molle in sequenza lungo l'asse con piattello intermedio), le molle sopportano lo stesso carico e la freccia totale è la somma delle frecce:

$ F = F_1 = F_2, quad quad f = f_1 + f_2 $

$ f = frac(F, k) = frac(F_1, k_1) + frac(F_2, k_2) = F (frac(1, k_1) + frac(1, k_2)) $

Introducendo la *deformabilità* $delta = frac(1, k)$, si ottiene per $2$ e per $N$ molle in serie:

$ frac(1, k) = sum_(i=1)^N frac(1, k_i), quad quad delta = sum_(i=1)^N delta_i $

],
  [
#include "figs/molle/molle-fig18.typ"
  ],
)
Nell'*analogia elettromeccanica*, la deformabilità $delta$ si comporta esattamente come una resistenza elettrica $R$, mentre la rigidezza $k = 1/delta$ segue le regole duali.
La corrispondenza tra deformabilità $delta = 1/k$, rigidezza $k$ e resistenza elettrica $R$ è sintetizzata nella tabella:

#table(
  columns: 3,
  align: (left, center, center),
  [*Configurazione*], [*Molle* (rigidezza $k$, deformabilità $delta = 1/k$)], [*Resistenze elettriche* ($R$)],
  [*In serie*], [$frac(1, k) = sum_(i=1)^N frac(1, k_i), quad delta = sum_(i=1)^N delta_i$], [$R = sum_(i=1)^N R_i$],
  [*In parallelo*], [$frac(1, delta) = sum_(i=1)^N frac(1, delta_i), quad k = sum_(i=1)^N k_i$], [$frac(1, R) = sum_(i=1)^N frac(1, R_i)$],
)

=== Molle a elica cilindrica "in trazione"
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Nelle *molle elicoidali di trazione* il punto critico è l'*anello terminale* (gancio di collegamento). Ruotato di $90 degree$ rispetto alle spire e caricato assialmente da $F$, il gancio lavora come trave curva sotto azione combinata di sforzo normale, momento flettente (prodotto dal braccio di $F$) ed effetto di intaglio dovuto ai piccoli raggi di curvatura ($r_1, r_2, r_3, r_4$). La verifica critica si concentra sulle sezioni di massimo momento flettente (*sezione A-A* o B-B).],
  [
#include "figs/molle/molle-fig19.typ"
  ],
)

Avvolte con spire a contatto, le molle di trazione richiedono un *precarico iniziale* $F_0$ prima di aprirsi, legato alla tensione iniziale $tau_i$:

$ tau_i = (0.4 div 0.8) dot frac(d, D) dot R_m, quad quad F_0 = frac(pi dot d^2, 8 c) tau_i = frac(pi dot d^3, 8 D) tau_i $

La lunghezza libera all'interno degli occhielli (con diametro interno $D_i = D - d$) e la forza per ottenere una freccia $f$ valgono:

$ L_0 = (i + 1) d + 2 dot 0.8 dot D_i, quad quad F = frac(G dot d dot f, 8 dot c^3 dot i) + F_0 $

(usando la relazione nominale senza Wahl $tau_"max" = frac(8 F c, pi d^2)$, ovvero $F = frac(pi d^2, 8 c) dot tau_"max"$). Ai fini d'esame, più delle formule da manuale contano i due principi fisici: la *criticità a flessione* nella sezione A-A del gancio e il *precarico iniziale* $F_0$ sommato al carico elastico.

=== Molle a passo variabile e molle coniche
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Le molle a passo variabile e le *molle coniche* (ad elica tronco-conica, usate ad esempio nei vani batterie di dispositivi domestici) producono *caratteristiche forza-spostamento non lineari* di tipo _hardening_ (irrigidimento progressivo). Sotto carico si deformano per prime le spire di diametro maggiore, più docili e cedevoli; quando queste arrivano a contatto o si impacchettano, entrano progressivamente in gioco le spire più piccole e rigide, aumentando la rigidezza globale. La geometria conica riduce inoltre drasticamente l'*ingobbamento* (_buckling_) e consente talvolta l'annidamento quasi concentrico delle spire.],
  [
#include "figs/molle/molle-fig20.typ"
  ],
)

== Molle a lamina
=== Generalità, applicazioni e confronto con le molle a elica cilindrica
#grid(
  columns: (0.95fr, 1.35fr),
  column-gutter: 1.4em,
  align: (left + horizon, right + horizon),
  [
    Le *molle a lamina* costituiscono una diffusa alternativa alle molle ad elica cilindrica: impiegano lamine (singole o impacchettate) vincolate alle estremità che si inflettono sotto carichi dinamici. Nella configurazione *a balestra* (più foglie serrate da dispositivi di fissaggio) trovano largo impiego nei convogli merci ferroviari, nei *veicoli industriali pesanti* e negli autocarri, presentando precisi vantaggi e svantaggi rispetto alle sospensioni elicoidali con ammortizzatore.
  ],
  [#include "figs/molle/molle-fig21.typ"],
)

*Vantaggi:*
- *Semplicità e costi contenuti:* costruzione economica; nella versione più semplice (molla monolama o parabolica) un'unica lamina rastremata dal centro verso le estremità distribuisce il carico verticale.
- *Elevati carichi verticali:* la struttura compatta multistrato tra ruote, assi e telaio regge carichi molto elevati (motivo della diffusione sui veicoli pesanti).
- *Carico distribuito:* ripartisce l'azione verticale lungo l'estensione della balestra, evitando concentrazioni localizzate sulla sospensione.
- *Ridotto ingombro verticale:* a parità di carico elevato, sviluppa l'ingombro longitudinalmente anziché in altezza come una molla elicoidale.

*Svantaggi:*
- *Scarsa regolabilità:* gli attacchi fissi al telaio non consentono di variare facilmente lunghezza o taratura (si agisce quasi solo su materiale e flessibilità), rendendole inadatte ad auto ad alte prestazioni.
- *Gradi di libertà limitati:* lavorano essenzialmente in direzione verticale, a differenza del gruppo molla elicoidale–ammortizzatore.
- *Usura su giunti e bulloni:* severa a causa del serraggio rigido al telaio.
- *Ingombro longitudinale:* richiedono punti di ancoraggio distribuiti e distanti lungo l'asse o il telaio.

Nonostante il profilo montato spesso semi-ellittico, le molle a lamina lavorano tipicamente *a flessione*: si impiegano in spazi verticali ridotti, si schematizzano come lamine incastrate e presentano diversi *fattori di utilizzazione* al variare della pianta (rettangolare, triangolare, trapezia).

=== Fattore di utilizzazione
#align(center, grid(
  columns: 2,
  column-gutter: 0.6cm,
  align: center + horizon,
  include "figs/molle/molle-fig22.typ",
  include "figs/molle/molle-fig23.typ"
))

Il *fattore di utilizzazione* $U$ misura l'efficienza nell'uso del materiale: è il rapporto tra l'energia elastica immagazzinabile dalla molla e quella di una barra in trazione di pari volume e pari tensione massima $overline(sigma)$.

L'energia di deformazione elastica sul volume $V$ vale (con $E, E^t, E^f$ energie elastiche ed $E$ al denominatore modulo di Young):

$ E = integral_V frac(1, 2) dot sigma dot epsilon.alt dot d V $

In *trazione o compressione* pura su una barra di sezione costante ($V = h dot b dot l$), la tensione è uniforme ($sigma = overline(sigma)$, $epsilon.alt = overline(epsilon.alt)$), quindi:

$ E^t = integral_V frac(1, 2) dot sigma dot epsilon.alt dot d V = frac(1, 2) dot overline(sigma) dot overline(epsilon.alt) dot h dot b dot l = frac(1, 2) dot frac(overline(sigma)^2, E) dot h dot b dot l $

In *flessione uniforme* (momento flettente $M$ costante), la tensione varia linearmente con la distanza $y$ dall'asse neutro fino ai lembi esterni ($y = plus.minus h/2$):

$ sigma = frac(overline(sigma), h/2) dot y $

Integrando sullo spessore tra $-h/2$ e $+h/2$ si ricava l'energia a flessione $E^f$:

$ E^f = integral_V frac(1, 2) dot frac(sigma^2, E) dot d V = integral_V frac(1, 2) dot frac(1, E) dot (frac(overline(sigma), h/2) dot y)^2 d x dot d y dot d z $

$ E^f = frac(1, 2) dot frac(overline(sigma)^2, E) dot b dot l dot frac(4, h^2) integral_(-h/2)^(h/2) y^2 d y = frac(1, 2) dot frac(overline(sigma)^2, E) dot b dot l dot frac(4, h^2) dot 2 dot frac(1, 3) dot frac(h^3, 8) = frac(1, 6) dot frac(overline(sigma)^2, E) dot b dot l dot h $

A parità di volume e tensione massima $overline(sigma)$, il fattore di utilizzazione a flessione uniforme risulta:

$ U = frac(E^f, E^t) = frac(1, 3) $

Il fattore $1/3$ riflette lo sfruttamento parziale delle fibre interne, poiché solo i lembi esterni raggiungono $overline(sigma)$.

=== Molla a lamina con pianta rettangolare
#grid(
  columns: (1fr, 1fr),
  column-gutter: 0em,
  align: (left + horizon, center + horizon),
  [Considerando una *trave a mensola* incastrata a un'estremità e caricata all'estremo libero da una forza verticale $F$, avente *pianta rettangolare* di larghezza costante $b_0$, spessore $h$ e lunghezza $l$, la tensione normale varia lungo l'asse in funzione dell'ascissa $x$ misurata dalla punta libera. Poiché il momento flettente $M_f = F x$ ha *andamento triangolare* (nullo all'estremo libero e massimo all'incastro), la tensione normale e la rotazione elementare $d alpha$ risultano:],
  [#include "figs/molle/molle-fig24.typ"],
)

$ sigma = frac(M_f, W_f) = frac(F x, b_0 h^2 / 6), quad quad d alpha = frac(M_f, E I) d x = frac(F x, E I) d x $

Integrando lungo $l$ si ottengono freccia $f$, rigidezza $k$ e momento d'inerzia $I$:

$ f = integral_0^l x frac(F x, E I) d x = frac(F l^3, 3 E I), quad quad k = frac(3 E I, l^3), quad quad I = frac(b_0 h^3, 12) $

Il fattore di utilizzazione scende ulteriormente a:

$ U = frac(E^f, E^t) = frac(1, 9) $

Il valore $1/9 = (1/3) dot (1/3)$ nasce da due penalizzazioni simultanee:
1. La distribuzione lineare della tensione nello spessore della sezione dovuta alla flessione (primo $1/3$).
2. L'andamento triangolare di $M_f$ lungo l'asse, per cui il picco si raggiunge solo all'incastro ($x = l$, secondo $1/3$):

$ sigma_"max" = frac(F l, b_0 h^2 / 6) $

Per eliminare la perdita lungo l'asse si progetta una *molla di uniforme resistenza* ($sigma_"max" = "cost"$ ovunque).

=== Solidi di uniforme resistenza: alternative progettuali
Imponendo tensione massima costante lungo la mensola:

$ sigma = frac(F x, b h^2 / 6) = "cost" $

(a $F$ e $l$ assegnati) esistono due alternative geometriche:
1. *Variare lo spessore (molla parabolica)* a larghezza costante: $h^2 prop x$, ovvero $h(x) = h_0 sqrt(x / l)$ (sintetizzato come $h^2 = x$), con profilo laterale parabolico crescente verso l'incastro.
2. *Variare la larghezza in pianta (pianta triangolare)* a spessore costante: $b prop x$, ovvero $b(x) = b_0 x / l$ (sintetizzato come $b = x$).

La pianta triangolare è tecnologicamente preferita perché molto più semplice da realizzare di una variazione parabolica dello spessore.

=== Molla a lamina con pianta triangolare
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + top, center + horizon),
  [Adottando una *pianta triangolare* di larghezza $b_0$ all'incastro, larghezza nulla al punto di applicazione della forza $F$ e spessore costante $h$, la larghezza locale varia linearmente con l'ascissa $x$ misurata dalla punta:

$ b = b_0 frac(x, l) $

Sostituendo tale legge nella formula della tensione si verifica che la *tensione rimane costante* in ogni sezione lungo tutta la lunghezza della molla:],
  [#include "figs/molle/molle-fig25.typ"],
)

$ sigma = frac(F x, b h^2 / 6) = frac(F x, b_0 frac(x, l) h^2 / 6) = frac(F l, b_0 h^2 / 6) = "cost" = sigma_"max" $

Con $I(x) = frac(1, 12) b(x) h^3$, anche la curvatura $1/r$ risulta rigorosamente costante lungo l'asse:

$ frac(1, r) = frac(M, E I) = frac(F x, E dot b_0 frac(x, l) h^3 / 12) = frac(12 dot F dot l, E dot b_0 dot h^3) = "cost" $

La deformata è dunque un *arco di circonferenza*. In funzione dell'inerzia all'incastro $I = b_0 h^3 / 12$, freccia e rigidezza valgono:

$ f = frac(F l^3, 2 E I), quad quad k = frac(2 E I, l^3), quad quad I = frac(b_0 h^3, 12) $

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + top),
  [Recuperata la penalizzazione dovuta alla variazione del momento flettente lungo l'asse, la molla sfrutta meglio il materiale e il fattore di utilizzazione risale a:

$ U = frac(1, 3) $

Dal punto di vista pratico, tuttavia, un'*estremità appuntita* non permette un'agevole applicazione del carico né un comodo collegamento con gli altri organi della macchina.],
  [#include "figs/molle/molle-fig26.typ"],
)
Lo stesso limite ricorre nei *recuperatori di energia piezoelettrici* (lamine in alluminio rivestite da strati piezoceramici con elettrodi per convertire vibrazioni in energia elettrica), dove una punta acuta impedisce di sfruttare fino in fondo il materiale attivo. Si adotta quindi il compromesso della *molla con pianta trapezia*.

=== Molla a lamina con pianta trapezia
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    Nella *molla a pianta trapezia* la larghezza varia linearmente dalla base maggiore $b_0$ all'incastro alla base minore finita $b'_0$ all'estremo libero, consentendo vincolo e applicazione del carico.

    La rastremazione è governata dal *fattore adimensionale* $alpha$:
    $ alpha = frac(3, 2 + b'_0 / b_0) = frac(3 b_0, 2 b_0 + b'_0) $

    Tensione locale e tensione massima all'incastro valgono:
    $ sigma = frac(F x, b h^2 / 6), quad sigma_"max" = frac(F l, b_0 h^2 / 6) $
  ],
  [#include "figs/molle/molle-fig27.typ"],
)

Freccia $f$, rigidezza $k$ e fattore di utilizzazione $U$ risultano:

$ f = alpha frac(F l^3, 3 E I), quad quad k = frac(3 E I, alpha l^3), quad quad I = frac(b_0 h^3, 12) $

$ U = frac(2 alpha b_0, 9(b_0 + b'_0)) $

Ai limiti geometrici: per $b'_0 arrow.r 0$ (pianta triangolare) si ha $alpha arrow.r 3/2$ e $U arrow.r 1/3$; per $b'_0 arrow.r b_0$ (pianta rettangolare) si torna a $U arrow.r 1/9$.

=== Molla a balestra
#grid(
  columns: (1fr, 1fr),
  column-gutter: 2em,
  align: (left + top, center + horizon),
  [Per realizzare una molla completa con punti di ancoraggio alle due estremità e carico applicato nella sezione centrale (che per simmetria si comporta come un incastro per ciascuna delle due metà), occorrerebbe unire due molle a pianta trapezia per la base maggiore. Una foglia unica a doppio trapezio presenterebbe però un *ingombro trasversale* eccessivo sotto il telaio di un veicolo. La *molla a balestra* risolve il problema sezionando longitudinalmente il doppio trapezio in *listelle sovrapposte* le une alle altre anziché affiancate sullo stesso piano.],
  [#include "figs/molle/molle-fig28.typ"],
)

Principali caratteristiche costruttive della molla a balestra:
- Equivale all'unione di 2 molle a pianta trapezia unite per la base maggiore.
- Composta da *foglie* sovrapposte di diversa lunghezza e uguale larghezza $b'_0$ (ciascuna unione di due mezze foglie simmetriche, eccetto la lamina centrale).
- La foglia più lunga ($2 l$), munita di occhielli di ancoraggio al telaio, è la *foglia madre*.
- Le foglie non sono incollate, ma serrate da fasce o cavallotti (attacchi a U o fascette) e da un perno centrale, così da flettersi e scorrere moderatamente tra loro.

Lo *strisciamento tra lamina e lamina* durante la flessione induce attrito e usura, ridotti impiegando *lubrificante a base di grafite*.

=== Equivalenza tra molla a balestra e molla trapezia
Poiché la linea elastica della pianta triangolare è un arco di circonferenza, le foglie della balestra — mantenute a contatto dai cavallotti — assumono approssimativamente la stessa linea elastica lavorando come nella molla trapezia equivalente. Trascurando l'attrito e ripartendo equamente momento e carico all'incastro fra le $n$ foglie di larghezza $b_0 / n$:

$ M = F dot l, quad quad M_("foglia") = frac(M, n) $

$ sigma = frac(M_("foglia"), W_("foglia")) = frac((M / n) dot 6, (b_0 / n) dot h^2) = frac(F dot l dot 6, b_0 dot h^2) $

La tensione all'incastro di ogni foglia coincide quindi con quella della *molla trapezia equivalente*. Sussistono tuttavia due differenze fisiche reali:
1. *Attrito interfogliare* dovuto allo scorrimento relativo tra lamine compresse dalle fascette, con dissipazione di energia.
2. *Piani di inflessione distinti:* le foglie non giacciono nello stesso piano della trapezia originale (ciascuna ha il proprio asse neutro).

In prima approssimazione, l'esperienza conferma l'affidabilità del modello a molla trapezia equivalente (con $n$ numero di foglie):

$ alpha = frac(3, 2 + b'_0 / b_0), quad frac(b'_0, b_0) = frac(1, n) arrow.r b_0 = n b'_0, quad I = frac(b_0 h^3, 12) $

$ f = alpha frac(F l^3, 3 E I), quad sigma_"max" = frac(F l, b_0 h^2 / 6), quad k = frac(3 E I, alpha l^3) $

L'approssimazione è *a favore di sicurezza*: sovrastima sia la freccia (cautelativa contro interferenze con telaio o suolo) sia la tensione massima.

#nota[
  *Nota d'esame — Fattori di utilizzazione ed equivalenza balestra–trapezia:* la progressione del fattore di utilizzazione $U$ riassume l'efficienza nell'uso del materiale: trazione ($1$) $arrow.r$ flessione uniforme / pianta triangolare ($1/3$) $arrow.r$ pianta trapezia ($frac(2 alpha b_0, 9(b_0 + b'_0))$) $arrow.r$ pianta rettangolare ($1/9$). L'equivalenza tra balestra e molla a pianta trapezia è un'approssimazione *a favore di sicurezza* perché sovrastima sia la freccia $f$ sia la tensione massima $sigma_"max"$.
]

=== Molla a balestra a profilo parabolico
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Per ottenere un solido di uniforme resistenza ($sigma_"max" = "cost"$), in alternativa alla variazione di larghezza ($b = b_0 dot frac(x, l)$) si varia lo spessore a larghezza $b$ costante (*molla a profilo parabolico*):

$ h = sqrt(frac(x, L)) dot h_0 $

dove $h_0$ è lo spessore all'incastro (sezione centrale) e $L = l$ la semilunghezza (indicata con $L$ in figura).],
  [#include "figs/molle/molle-fig29.typ"],
)

Il *profilo parabolico* permette di mantenere in ogni sezione trasversale la stessa tensione massima di flessione presente all'incastro, ottimizzando l'impiego del materiale lungo l'asse. Pur richiedendo processi tecnologici più complessi rispetto alla sagomatura in pianta, trova applicazione pratica sia in versione monolama (spessore decrescente dal centro verso gli occhielli) sia bilama; oggi risulta particolarmente agevole nei *materiali compositi*, dove la stratificazione consente naturalmente di variare lo spessore secondo il profilo desiderato.

#block(breakable: false)[
Un'applicazione industriale reale della molla a balestra a profilo parabolico è la sospensione posteriore del veicolo commerciale *«Ducato» medio*:

#align(center, table(
  columns: 4,
  align: (center, center, center, left),
  [*Carico sull'asse [kg]*], [*Carico su ogni balestra [kg]*], [*Freccia [mm]*], [*Tipo di carico*],
  [100], [50], [9], [A vuoto],
  [2094], [1047], [178], [Dinamico],
  [2906], [1453], [247], [Statico massimo],
))
]
#pagebreak()
== Altre tipologie e assorbimento degli urti
=== Panoramica delle tipologie di molle
Nella costruzione di macchine, oltre alle elicoidali cilindriche, si impiegano molteplici architetture: molle elicoidali di compressione e di estensione, coniche, a serpentina, di torsione, a balestra (laminate), a disco (*Belleville*) e molle ricavate di macchina.

=== Uso delle molle per l'assorbimento degli urti
#grid(
  columns: (1.2fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Un impiego tipico delle molle è l'*assorbimento degli urti*. Per arrestare un corpo di massa $m$ e velocità d'impatto $v$, occorre convertire la sua *energia cinetica*:

$ W_s = frac(1, 2) dot m dot v^2 $

in *energia di deformazione* elastica e/o plastica ($W$) entro uno spazio contenuto, azzerandone la velocità. Il dimensionamento si basa quindi sul bilancio energetico, tarando forza massima e freccia $f$. L'energia assorbita coincide con l'*area sottesa* alla curva caratteristica forza–spostamento:

$ W = integral F dot d f $

In *campo elastico lineare*, essa corrisponde all'area del triangolo sotteso alla retta caratteristica:

$ W = frac(1, 2) F f = frac(1, 2) k f^2 $

Maggiore è l'area, maggiore è la capacità di assorbimento: a parità di energia (triangoli di uguale area in basso a destra) si possono scegliere diversi compromessi tra forza massima e freccia.],
  [#include "figs/molle/molle-fig30.typ"],
)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Un secondo caso riguarda la *caduta di un grave* (massa $m$, accelerazione di gravità $g$, sulla Terra o in ambienti spaziali) su una molla che deve arrestarne l'impatto al suolo. L'*energia potenziale gravitazionale* lungo il percorso totale — somma dell'altezza di caduta libera $h$ e della freccia $f$ sviluppata dalla molla fino all'arresto ($v = 0$) — si eguaglia direttamente all'energia elastica immagazzinata:],
  [#include "figs/molle/molle-fig31.typ"],
)
$ W_p = m dot g dot (h + f) = W = frac(1, 2) F dot f = frac(1, 2) k dot f^2 arrow.r.double f $

Il bilancio energetico diretto evita il passaggio per velocità d'impatto ed energia cinetica, fornendo subito la freccia $f$ e i requisiti di rigidezza $k$, esattamente come nel confronto per aree sulla caratteristica; nota la freccia, la forza corrispondente segue dalla relazione lineare $F = k dot f$.

=== Molle Belleville (a disco conico, a tazza)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Le molle a disco conico o a tazza, note come *molle Belleville*, sono costituite da un corpo troncoconico definito dal diametro esterno $D$, dal diametro interno $d$, dallo spessore $t$ e dall'altezza conica $h$. Caricate lungo l'asse, subiscono una flessione della sezione trasversale.],
  [#include "figs/molle/molle-fig32.typ"],
)
Come nelle molle coniche, la geometria conferisce una *curva caratteristica non lineare* (spesso approssimata come lineare nel primo tratto). Una singola molla Belleville è molto rigida ed è indicata quando occorre sviluppare una reazione elevata in uno *spazio assiale ridottissimo*. Per renderla più cedevole e modularne la rigidezza si praticano *intagli radiali* (riducendo il contenimento trasversale) oppure si combinano più molle in serie e/o in parallelo.

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Impilando più molle *in parallelo* (stesso verso, facce superiori a contatto) le rigidezze si sommano; disponendole *in serie* (speculari rispetto al piano medio) si sommano i reciproci (deformabilità).],
  [#include "figs/molle/molle-fig33.typ"],
)

Le Belleville senza intagli operano singolarmente o impilate, mentre le versioni con intagli sono spesso impiegate per ottenere *effetto antisvitamento*, antiscorrimento o blocco della rotazione relativa su elementi sotto tiro.

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Assemblando più molle Belleville in *pacchi o colonne* mediante un perno guida centrale è possibile ottenere le caratteristiche elastiche desiderate, combinando disposizioni in serie (facce speculari rispetto al piano medio) e in parallelo (facce concordi a contatto).],
  [#include "figs/molle/molle-fig34.typ"],
)

=== Tensioni nelle molle Belleville e molle con intagli radiali
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Il calcolo tensionale delle molle a tazza ricorre alla *teoria dei gusci* e dei solidi assialsimmetrici (o a soluzioni numeriche, specie in presenza di intagli), poiché la distribuzione nella sezione troncoconica è fortemente non lineare. La componente dominante è la *tensione circonferenziale* ($sigma_c$), espressione complessa funzione di $D, d, t, f, E$ e $nu$.],
  [#include "figs/molle/molle-fig35.typ"],
)
Isolando un settore di sezione di vertici I-II-III-IV, il lato I-IV è compresso con picco massimo nel *punto I*, mentre tra II e III la tensione di trazione resta quasi uniforme; sull'elemento agiscono forze circonferenziali di azione e reazione scambiate con il resto dell'anello.

#grid(
  columns: (1.2fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Praticando *intagli radiali parziali* sulla superficie troncoconica si riduce la capacità di cerchiamento e contenimento laterale reciproco. Poiché le tensioni circonferenziali sono dominanti, tale alleggerimento fa lavorare le porzioni sporgenti soprattutto a *flessione* senza richiamo circonferenziale, rendendo la molla più cedevole con una curva caratteristica molto appiattita. Nella curva sperimentale vista a lezione, al crescere della freccia da $2 "mm"$ a $7.5 "mm"$, la forza subisce una variazione molto ridotta mantenendosi prossima a $600 "N"$.],
  [#include "figs/molle/molle-fig36.typ"],
)

=== Molla per frizione
#grid(
  columns: (1.2fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Estremizzando gli intagli radiali fin quasi alla circonferenza esterna si ottiene la *molla per frizione* (molla a diaframma): il tronco di cono non agisce più come corpo unico con richiamo elastico circonferenziale, ma diventa un fascio di lamine incastrate a un'estremità che lavorano singolarmente a *flessione*.],
  [
#include "figs/molle/molle-fig37.typ"
  ],
)
La rigidezza molto inferiore assicura un disinnesto rapido e agevole; questa architettura ha sostituito le molle elicoidali negli innesti a frizione automobilistici, rendendo il sistema più robusto e semplificando il montaggio.

=== Molle a elica di torsione
#grid(
  columns: (0.95fr, 1.25fr),
  column-gutter: 1.2em,
  align: (left + horizon, right + horizon),
  [Diffuse in elettrodomestici e apparecchiature domestiche, le *molle a elica di torsione* hanno configurazione simile alle elicoidali cilindriche ma lavorano macroscopicamente a torsione per controllare l'angolo relativo $phi.alt$ tra due leve o perni terminali caricati nel piano. Localmente nella sezione del filo lavorano però a *flessione* (comportamento duale rispetto alle elicoidali di trazione/compressione, che lavorano assialmente ma localmente a torsione).],
  [#include "figs/molle/molle-fig38.typ"],
)
Durante il montaggio possono inflettersi lateralmente; per evitarlo si inserisce un perno assiale con adeguato *gioco radiale*, poiché sotto carico la molla si avvolge riducendo il proprio diametro interno.

Trascurando attriti e flessibilità dei bracci $a$ e $b$, per l'equilibrio il momento flettente sulle spire vale:

$ M = F_1 dot a = F_2 dot b $

La tensione normale di flessione $sigma$ si calcola dalla trave diritta introducendo il *fattore di forma di curvatura* $K_i$ (analogo al fattore di Wahl):
- Sezione circolare di diametro $d$:
  $ sigma = K_i frac(32 M, pi d^3) $
- Sezione rettangolare di lati $b$ e $h$:
  $ sigma = K_i frac(6 M, b h^2) $

L'angolo di rotazione relativo $phi.alt$ tra le due estremità è proporzionale al momento $M$ e alla lunghezza sviluppata $L$ del filo ($n$ spire), e inversamente proporzionale alla rigidezza flessionale $E dot J$:

$ phi.alt = frac(M, E dot J) dot L quad "con" quad L = n pi D $

=== Molle ad anelli a forza normale
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + top, center + horizon),
  [La *molla ad anelli a forza normale* accoppia lungo superfici coniche due serie concentriche di anelli:
1. *Anelli interni:* superficie interna cilindrica ed esterna formata da due tronchi di cono;
2. *Anelli esterni:* superficie esterna cilindrica e interna formata da due tronchi di cono.],
  [#include "figs/molle/molle-fig39.typ"],
)

#grid(
  columns: (1.1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Sotto compressione assiale $F$, lo scorrimento lungo le conicità crea un *effetto cuneo* (come in un accoppiamento albero–mozzo troncoconico) generando una forte pressione di contatto normale: essa dilata gli anelli esterni (azione cerchiante) e contrae quelli interni. Le piccole corse assiali di ogni coppia si sommano dando la freccia totale del pacco. Strutturalmente ciascun anello si modella come coppia di tronchi di cono speculari (solidi assialsimmetrici) con *tensione circonferenziale* dominante.],
  [#include "figs/molle/molle-fig40.typ"],
)
Lo strisciamento sulle superfici coniche genera intenso *attrito*, affiancando all'accumulo elastico una significativa dissipazione di energia: compressa lungo $O A$, la molla non rilascia subito allo scarico ma resta serrata finché $F$ non scende al punto $B$. Perché gli anelli possano rilasciarsi (evitando l'autobloccaggio) occorre che l'angolo di conicità $alpha$ superi l'*angolo di attrito* $phi.alt$ (qui distinto dalla rotazione precedente, definito da $tan phi.alt = mu$):

$ alpha > phi.alt $

Sul diagramma forza–spostamento in figura (dove $O E$ indica l'andamento elastico ideale senza attrito), le aree rappresentano:
- Triangolo $O A C$: lavoro complessivo fornito durante il carico.
- Triangolo $O B C$: energia elastica restituita nella fase di scarico.
- Triangolo $O A B$ (tratteggiato): *ciclo di isteresi*, pari all'energia dissipata per attrito.

#block(breakable: false)[
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Grazie all'elevata capacità di dissipare energia, queste molle eccellono come respingenti sotto forze impulsive (es. *respingenti ferroviari* o supporti di grandi ganci soggetti a carico e scarico di pesi elevati). Come illustrato tra configurazione scarica (_unloaded_) e carica (_loaded_), sotto carico gli anelli si avvicinano fino al possibile impacchettamento.],
  [#include "figs/molle/molle-fig41.typ"],
)
Oltre alla configurazione cilindrica (anelli di pari diametro), esiste una *configurazione a doppia conicità* con anelli di diametro decrescente uno rispetto all'altro, affiancando alla conicità di contatto una geometria globale conica.

#nota[
  *Nota d'esame — Molle speciali e ciclo di isteresi:* ricordare la distinzione meccanica tra le principali molle speciali:
  - *Molle a tazza (Belleville):* altissima rigidezza in poco spazio assiale, tensione circonferenziale dominante; gli intagli radiali abbattono il cerchiamento fino alla molla a diaframma (frizione) lavorante a flessione; impilabili in serie/parallelo.
  - *Molle a elica di torsione / spirale:* duali rispetto alle elicoidali assiali — lavorano macroscopicamente a torsione ma localmente nel filo a flessione ($sigma = K_i frac(32 M, pi d^3)$ o $K_i frac(6 M, b h^2)$).
  - *Molle ad anelli con isteresi:* effetto cuneo con tensione circonferenziale e forte dissipazione per attrito; condizione di rilascio $alpha > phi.alt$; saper leggere le aree del diagramma $F$–$delta$: $O A C$ = lavoro di carico, $O B C$ = energia elastica restituita, $O A B$ = *energia dissipata per attrito* (ciclo di isteresi).
]
]

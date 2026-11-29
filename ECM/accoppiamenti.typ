#import "@preview/cetz:0.3.4": canvas, draw
#set page(margin: 1.5cm)
#set text(lang: "it", size: 11pt)
#set par(justify: true)
#let nota(body) = block(
  width: 100%,
  fill: luma(245),
  stroke: (left: 2.5pt + luma(110)),
  inset: 8pt,
  radius: 3pt,
  breakable: false,
  body,
)

#set heading(numbering: "1.")
= *Accoppiamenti*

== Introduzione ai collegamenti mozzo-albero
La naturale estensione dell'analisi dei collegamenti albero-mozzo prevede lo studio di geometrie di forzamento diverse da quella puramente cilindrica, oppure l'impiego di corpi aggiuntivi interposti tra le parti. I collegamenti possono essere suddivisi in tre macro-categorie principali:
- *Collegamenti ad attrito:* la trasmissione del momento torcente è affidata all'attrito generato da una pressione di contatto. Vi rientrano l'accoppiamento conico, il serraggio tramite bulloni e l'utilizzo di chiavette.
- *Collegamenti di forma:* la trasmissione avviene per ostacolo cinematico (interferenza geometrica) nel movimento relativo tra albero e mozzo. Vi rientrano le linguette, i profili scanalati e le spine.
- *Calettatori industriali:* dispositivi specifici che permettono un calettamento automatico e standardizzato.

== Collegamenti per accoppiamento conico
#grid(
  columns: (1.15fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    In questa configurazione, la geometria troncoconica del codolo dell'albero (la parte terminale) permette di calibrare la pressione di forzamento in base alla *forza assiale* $F_a$ esercitata durante l'inserimento nel mozzo (ad esempio tramite ghiera filettata di bloccaggio; conicità tipica 1:10). È necessario adottare una conicità sufficientemente elevata da permettere l'accoppiamento, ma non eccessiva, per evitare che costituisca un ostacolo al bloccaggio. Il corpo si impegna lungo una superficie troncoconica caratterizzata da un *diametro maggiore* $d_1$ e un *diametro minore* $d_2$. Si definiscono il diametro medio $D_m$ e il semi-angolo di conicità $alpha$:
    $ D_m = frac(d_1 + d_2, 2), quad tan alpha = frac(d_1 - d_2, 2 L) $
    dove $L$ è la lunghezza assiale dell'accoppiamento.
  ],
  [
    #include "figs/accoppiamenti/accoppiamenti-fig01.typ"
  ],
)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    La determinazione della pressione di contatto $p$ in funzione della forza assiale $F_a$ impressa al sistema si fonda sull'equilibrio vettoriale. In direzione normale alla superficie agisce una forza di forzamento $F_N$, data dal prodotto tra la pressione e l'area della superficie laterale troncoconica:
    $ F_N = p dot A_l = p pi D_m L $
    L'azione di pressione genera una forza di attrito in direzione tangenziale (lungo la generatrice del cono). La forza totale risultante $F$ è legata alla forza normale tramite l'angolo di attrito $phi$, con coefficiente di attrito assiale $f = tan phi$:
    $ F = frac(F_N, cos phi) $
  ],
  [
    #include "figs/accoppiamenti/accoppiamenti-fig02.typ"
  ],
)

Questa forza totale $F$ viene scomposta nel sistema di riferimento globale solidale all'asse dell'albero in una componente radiale $F_r$ e una componente assiale $F_a$, proiettando lungo l'angolo complessivo $(alpha + phi)$ che somma l'inclinazione geometrica e l'effetto dell'attrito:
$ F_a = F sin(alpha + phi), quad F_r = F cos(alpha + phi) $

#block(breakable: false)[
  Sostituendo $F_N$ nelle equazioni precedenti, si ottiene la relazione esatta che lega la pressione di contatto alla forza assiale:
  $ p = frac(F_a cos phi, pi D_m L sin(alpha + phi)) $
]
Per angoli piccoli si ha $cos phi tilde.eq cos(alpha + phi)$ (ovvero $cos phi tilde.eq 1$ e $sin(alpha + phi) tilde.eq tan(alpha + phi)$), ottenendo l'espressione approssimata di uso pratico nella manualistica:
$ p tilde.eq frac(F_a, pi D_m L tan(alpha + phi)) $

Il momento torcente $M_T$ trasmissibile è proporzionale alla superficie laterale, alla pressione, al coefficiente di attrito circonferenziale $mu$ e al braccio medio $D_m / 2$. Si dimostra che il momento trasmesso equivale a quello di un accoppiamento cilindrico di diametro $D_m$ e lunghezza $L$:
$ M_T = (pi dot D_m dot L) dot mu dot p dot frac(D_m, 2) $
Affinché il collegamento sia sicuro, la pressione di contatto non deve superare la *pressione ammissibile* $p_("amm")$ dei materiali accoppiati (50÷90 MPa per acciaio su acciaio, 30÷50 MPa per ghisa grigia su acciaio). Pertanto, il momento massimo trasmissibile vale:
$ M_T lt.eq (pi dot D_m dot L) dot mu dot p_("amm") dot frac(D_m, 2) $

#nota[
  *Nota d'esame — Attrito $f$ vs $mu$ e formula pratica:* in letteratura il simbolo $mu$ è alternativo a $f$, ma nella verifica dell'accoppiamento conico viene distinto per evidenziare che il coefficiente di attrito può discostarsi nei due moti relativi perpendicolari: la _traslazione assiale_ di montaggio ($f = tan phi$) e la _rotazione circonferenziale_ di trasmissione della coppia ($mu$). Per conicità modeste, la formula semplificata $p tilde.eq F_a \/ [pi D_m L tan(alpha + phi)]$ consente di stimare rapidamente la forza assiale di serraggio richiesta alla ghiera.
]

=== Collegamenti per serraggio con bulloni

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    #block(below: 0.45em)[*Mozzo realizzato in due metà (Semigusci)*]
    Un'alternativa al forzamento diretto consiste nell'impiegare elementi filettati per generare la pressione di contatto necessaria, soluzione apprezzata per la facilità di smontaggio in manutenzione (es. testa di biella nei motori a combustione interna). Il mozzo è diviso in due semigusci serrati attorno all'albero, di *diametro di calettamento* $D_c = 2r$, mediante *bulloni passanti* (vite e dado) oppure *viti di chiusura* avvitate direttamente nella madrevite ricavata nel semiguscio inferiore.
  ],
  [
    #include "figs/accoppiamenti/accoppiamenti-fig03.typ"
  ],
)

Supponendo una pressione uniforme sull'interfaccia di diametro $D_c = 2r$, il momento torcente trasmissibile si ricava integrando le forze tangenziali di attrito lungo l'intera circonferenza:
$ M_T = integral_0^(2 pi) d T dot r = 2 pi dot r^2 dot L dot f dot p = frac(pi dot D_c^2 dot L dot f dot p, 2) quad arrow.double quad p = frac(2 dot M_T, pi dot D_c^2 dot L dot f) $
La pressione di contatto nasce dalla forza risultante di serraggio $F_("tot,viti")$ esercitata complessivamente dalle viti o dai bulloni sull'area diametrale proiettata $D_c dot L$:
$ F = F_("tot,viti") = p dot D_c dot L gt.eq frac(2 dot M_T, pi dot D_c dot f) $
#block(breakable: false)[
  Nel rispetto della *pressione ammissibile* $p_("amm")$ (50÷90 MPa acciaio su acciaio; 30÷50 MPa ghisa grigia su acciaio), il momento massimo trasmissibile e la forza di serraggio corrispondente risultano:
  $ M_T lt.eq 2 pi dot r^2 dot L dot f dot p_("amm"), quad F = F_("tot,viti") = p_("amm") dot D_c dot L $
]
La forza di serraggio richiesta al singolo bullone (o vite) si ottiene dividendo $F_("tot,viti")$ per il numero di elementi filettati impiegati.

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    #block(below: 0.45em)[*Mozzo con fessura diametrale*]
    Per elementi semplici non soggetti a dinamiche inerziali gravose, si adotta un mozzo munito di una fessura diametrale, che lo rende simile a un morsetto elastico. Le due estremità flessibili vengono serrate tramite una o più viti (o bulloni passanti). L'equilibrio su ciascuna metà del mozzo si imposta ai momenti rispetto all'apice della fessura: il momento della forza totale delle viti $F_("tot,viti")$ con braccio $a$ bilancia quello della reazione $F$ sull'albero con braccio $b$:
  ],
  [
    #include "figs/accoppiamenti/accoppiamenti-fig04.typ"
  ],
)

$ F_("tot,viti") dot a = F dot b $
La forza $F$ genera tra mozzo e albero una pressione media sull'area proiettata $D_c dot L$ pari a:
$ p = frac(F, D_c dot L) $
Sostituendo l'equilibrio dei momenti, si verifica che la pressione di contatto resti inferiore alla pressione ammissibile:
$ p = frac(F_("tot,viti") dot a, D_c dot b dot L) lt.eq p_("amm") $
Calibrando la forza di serraggio delle viti si garantisce così la pressione necessaria a trasmettere il momento torcente senza superare i limiti di resistenza dei materiali.

#nota[
  *Indicazione d'esame — Serraggio con bulloni:* non è richiesto memorizzare meccanicamente le formule finali, bensì saper riconoscere le due architetture (_semigusci_ e _mozzo con fessura diametrale_), impostare gli equilibri statici ($F_("tot,viti") = p dot D_c dot L$ oppure $F_("tot,viti") dot a = F dot b$) e risalire alla forza sul singolo bullone o vite nel limite di $p_("amm")$.
]

=== Chiavette
Le chiavette prevedono l'interposizione di un terzo corpo (_key_) tra l'albero e il mozzo per generare un *forzamento in direzione radiale*. Ricavate le apposite cave in entrambi i corpi, la chiavetta lavora teoricamente sulle sole superfici superiore e inferiore (senza interagire con i fianchi del mozzo), grazie a una leggera *pendenza longitudinale* tipicamente pari a 1:100. La normativa UNI 6603 definisce i principali tipi unificati:
- *Incassate* (UNI 6607; UNI 6608 con nasello): a estremità diritte oppure arrotondate (per mitigare l'intaglio);
- *Ribassate* (UNI 7511; UNI 7512 con nasello) e *concave* (UNI 7513; UNI 7514 con nasello);
- *Tangenziali* (UNI 7515): disposte a 120°, forzano in direzione tangenziale anziché radiale e consentono di trasmettere momenti maggiori.

Il *nasello* facilita sia la regolazione della profondità di inserimento a battuta sia l'estrazione in smontaggio. In pratica, tuttavia, molte chiavette finiscono per lavorare anche sui fianchi comportandosi in parte come linguette. I principali vantaggi sono l'economicità, la facilità di montaggio in officina e il *bloccaggio assiale* del mozzo; a questi si contrappongono però difetti rilevanti:
- le cave indeboliscono sensibilmente albero e mozzo, introducendo un severo *effetto di intaglio*;
- la massa eccentrica della chiavetta sposta il baricentro rispetto all'asse di rotazione, provocando *squilibri dinamici*, forze centrifughe periodiche, vibrazioni e possibili eccitazioni delle velocità critiche del rotore (risonanza).

Per tali motivi l'uso delle chiavette è oggi limitato ad applicazioni a basse velocità di rotazione e momenti torcenti modesti (tali da indurre tensioni tangenziali $tau$ nell'albero di circa 20÷30 MPa).

#grid(
  columns: (1.15fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    Il calcolo analitico del momento trasmissibile è complesso, poiché il forzamento radiale di un corpo discreto rende la pressione *non assialsimmetrica*:
    - *Al montaggio* (sinistra): pressione pressoché uniforme al centro della chiavetta con picchi locali di bordo, mentre l'albero è spinto contro il lato opposto del mozzo.
    - *Sotto carico $M_T$* (destra): la chiavetta tende a ruotare in sede, assumendo una distribuzione lineare/triangolare, e l'arco di contatto sull'albero ruota di conseguenza.
  ],
  [
    #include "figs/accoppiamenti/accoppiamenti-fig05.typ"
  ],
)

Non essendo nota a priori l'esatta distribuzione delle forze di attrito, si ricorre a una formula empirica di letteratura confermata da analisi agli elementi finiti (FEM):
$ M_T tilde.eq 0.04 dot (2.28 dot d + h) dot b dot L dot p_("amm") $
dove $d$ è il diametro dell'albero, $h$ e $b$ sono le dimensioni unificate della chiavetta e $L$ è la sua lunghezza.

=== Linguette
A differenza delle chiavette, le linguette lavorano *esclusivamente sui fianchi*: interpongono un ostacolo cinematico che impedisce la rotazione relativa tra albero e mozzo lasciando però libero lo *spostamento assiale* del mozzo (collegamenti scorrevoli). Le norme di riferimento sono UNI 6603 (prospetto), UNI 6604 (dimensioni e applicazioni), UNI 6605 (esecuzioni: _Forma A_ diritta e _Forma B_ arrotondata per ridurre l'intaglio), UNI 7510 (linguette ribassate) e UNI 6606-69 (linguette a disco). Nei collegamenti scorrevoli si impiegano anche *linguette con fori per il fissaggio tramite viti all'albero*, così da evitare l'uscita della linguetta dalla propria sede durante il moto assiale del mozzo.

Le dimensioni trasversali $b times h$ sono unificate in funzione del diametro dell'albero, mentre la lunghezza $L$ viene calibrata dal progettista. Anche le cave per linguette introducono un severo effetto di intaglio: in questo caso particolare i *coefficienti di intaglio a fatica* $K_f$ non vengono ricavati dal fattore teorico $K_t$ e dalla sensibilità $q$, ma sono forniti direttamente dalla letteratura tecnica ($K_f = 1.6 div 2$ a flessione; $K_f = 1.3 div 1.6$ a torsione). Le *linguette a disco* (o a mezzaluna) consentono un lieve basculamento di adattamento e collegamenti scorrevoli, ma richiedono una cava molto profonda nell'albero con forte intaglio: si riservano perciò a piccole potenze su alberi ampiamente sovradimensionati.

#grid(
  columns: (1.2fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    Il dimensionamento della linguetta consiste nel calcolo della *lunghezza utile* $L$. La forza tangenziale $F$ scambiata sul fianco vale il momento torcente diviso per il raggio dell'albero:
    $ F = frac(2 dot M_T, d) $
    La pressione si esercita sulle altezze di contatto laterali $t_1$ (sede nell'albero) e $t_2$ (sede nel mozzo). Poiché la cava nell'albero è normalmente più profonda per assicurare un solido alloggiamento ($t_2 < t_1$), a parità di forza $F$ la condizione critica si verifica sulla superficie minore, ossia sul *fianco del mozzo* di altezza $t_2$.
  ],
  [
    #include "figs/accoppiamenti/accoppiamenti-fig06.typ"
  ],
)

Limitando la pressione sul fianco critico del mozzo alla *pressione ammissibile* $p_("amm")$ dei materiali accoppiati (45÷65 MPa acciaio-ghisa; 75÷115 MPa acciaio-acciaio), si impone:
$ p = frac(F, t_2 dot L) = frac(2 dot M_T, d dot t_2 dot L) lt.eq p_("amm") quad arrow.double quad L gt.eq frac(2 dot M_T, d dot t_2 dot p_("amm")) $

#nota[
  *Sintesi d'esame — Chiavette vs Linguette:* le _chiavette_ lavorano per attrito radiale (pendenza 1:100), bloccano assialmente il mozzo ma causano squilibrio dinamico; della formula FEM non va memorizzata la costante numerica, ma occorre saper descrivere l'evoluzione della pressione al montaggio e sotto $M_T$. Le _linguette_ lavorano invece per ostacolo sui fianchi (permettendo scorrimento assiale), usano valori di $K_f$ diretti da letteratura (senza passare per $K_t$ e $q$) e si verificano sempre sul fianco più ridotto del mozzo ($t_2 < t_1$).
]

== Profili Scanalati: Caratteristiche e Produzione
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    Un'alternativa all'impiego di chiavette o linguette consiste nel ricavare gli elementi del collegamento di forma direttamente sulla superficie laterale dell'albero. Distribuendo gli appoggi sull'intera circonferenza, questa soluzione mitiga sensibilmente lo squilibrio dinamico tipico della linguetta singola e migliora il comportamento in rotazione ad alte velocità. Dal punto di vista produttivo, la geometria dello scanalato (_spline_) è ottenuta mediante lavorazioni per asportazione di truciolo che ricavano sedi e risalti coniugati sull'albero e nel mozzo.
  ],
  [
    #include "figs/accoppiamenti/accoppiamenti-fig07.typ"
  ],
)

Sebbene la forma richiami le ruote dentate, il principio di funzionamento è opposto: non vi è rotazione relativa con profili coniugati in ingranamento, bensì i due corpi vengono resi mutuamente solidali. Proprio per evidenziare tale differenza, gli elementi vengono definiti *_risalti_* (e non _denti_). La geometria è individuata dal diametro interno $d$, dal diametro esterno massimo $D$, dal numero di risalti $z$ e dalla larghezza del risalto $b$, con *gole di scarico* alla base e *smussi* $c$ in testa per facilitare l'imbocco.

=== Classificazione e Tipi di Centraggio
Gli accoppiamenti scanalati introducono un marcato effetto di intaglio, caratterizzato da un *fattore di intaglio a fatica* $K_f = 2.5 div 3.5$; le superfici di contatto vengono di norma *cementate e temprate* per garantire resistenza all'usura e alle pressioni locali. La classificazione normativa si basa sul tipo di centraggio e sul parametro geometrico adimensionale $lambda$:
$ lambda = frac((D - d) dot z, 2 dot d) $

Le serie unificate distinguono due modalità di centraggio:
1. *Centraggio interno* (il più preciso): il posizionamento radiale è determinato dal contatto tra il diametro interno dell'albero e quello del mozzo. Comprende le serie:
   - *UNI 220* (_appoggio stretto_, $lambda = 0.7 div 1$): dimensionata per $M_T < M_(T,"albero")$;
   - *UNI 221* (_appoggio medio_, $lambda = 1.15 div 1.5$, riportato con refuso tipografico "1.15-5" sulle slide): $M_T = M_(T,"albero")$, collegamento scorrevole non sotto carico.
2. *Centraggio sui fianchi:* le superfici cilindriche interne ed esterne non sono necessariamente a contatto; posizionamento e trasmissione del carico dipendono unicamente dalla battuta tra i fianchi dei risalti. Comprende le serie:
   - *UNI 222* (_appoggio medio_, $lambda = 1.15 div 1.5$): $M_T = M_(T,"albero")$, collegamento scorrevole non sotto carico;
   - *UNI 223* (_appoggio ampio_, $lambda = 2.3 div 2.5$): $M_T = M_(T,"albero")$, collegamento scorrevole sotto carico.

La superficie di contatto utile $S$ di un singolo risalto dipende dalla lunghezza assiale $L$ e dall'altezza efficace del risalto, al netto degli smussi $c$ presenti sia sull'albero sia sul mozzo:
$ S = L dot (h - 2 dot c) quad "con" quad h = frac(D - d, 2) $

=== Calcolo del Momento Trasmissibile
A causa di errori tecnologici di lavorazione e deformazioni elastiche locali, il momento torcente non si ripartisce perfettamente in modo uniforme su tutti gli $z$ risalti; se ne tiene conto tramite un *coefficiente di utilizzazione* $Phi < 1$. Assumendo pressione uniforme $p_("amm")$ sulle facce utili $S$ al braccio medio $d_m / 2$, il momento trasmissibile vale:
$ M_T = z dot p_("amm") dot Phi dot S dot frac(d_m, 2) quad "con" quad d_m = frac(D + d, 2) $
Parallelamente, il momento torcente massimo ammissibile per il corpo dell'albero (con $tau_("amm")$ già ridotta a fatica tramite $K_f$) è dato dalla teoria della trave:
$ M_(T,"albero") = frac(pi dot d^3, 16) dot tau_("amm") $
Eguagliando la capacità del collegamento e la resistenza torsionale dell'albero:
$ z dot p_("amm") dot Phi dot S dot frac(d_m, 2) = frac(pi dot d^3, 16) dot tau_("amm") $
si ricava il rapporto adimensionale di progetto $L / d$:
$ frac(L, d) = frac("funzione della geometria", k) quad "con" quad k = frac(p_("amm"), tau_("amm")) = 0.2 div 1.25 $
dove $k$ assume valori bassi per accoppiamenti scorrevoli sotto carico e valori elevati per accoppiamenti fissi sotto carico o scorrevoli non sotto carico.

Nella pratica progettuale il dimensionamento viene svolto tramite le *tabelle normative UNI* (distinte per _appoggio stretto_, _medio_ e _ampio_), che in funzione di $d, D, b, z$ forniscono il *momento trasmissibile per unità di lunghezza* $M'_T$ espresso in N·mm/mm. Lo scanalato deve lavorare sull'intera superficie disponibile evitando picchi di pressione in caso di scorrimento assiale; per questo la lunghezza minima $L$ viene modulata secondo le tre condizioni di esercizio:

#align(center)[
  #table(
    columns: (auto, auto, auto, 1fr),
    align: (left + horizon, center + horizon, center + horizon, left + horizon),
    inset: (x: 6pt, y: 7pt),
    stroke: 0.5pt + luma(160),
    fill: (_, row) => if row == 0 { luma(240) },
    [*Condizione di esercizio*], [*Formula lunghezza*], [*Vincolo minimo*], [*Motivazione progettuale*],
    [Accoppiamenti fissi], [$display(L = frac(M_T, M'_T))$], [$L > d$], [Nessun rischio di scorrimento assiale.],
    [Scorrevoli non sotto carico], [$display(L = frac(M_T, 0.85 dot M'_T))$], [$L > 1.5 dot d$], [Margine contro scorrimenti da azioni di disturbo.],
    [Scorrevoli sotto carico], [$display(L = frac(M_T, 0.25 dot M'_T))$], [$L gt.eq 3 dot d$], [Lunghezza quadruplicata per limitare usura e pressioni locali.],
  )
]

=== Profili Scanalati ad Evolvente e a Trapezio
Oltre ai classici profili a fianchi diritti, esistono geometrie sagomate che attenuano drasticamente l'effetto di intaglio, portando il fattore $K_f$ nell'intervallo 1.5÷2 (comparabile alle cave per linguette e chiavette). I coefficienti 0.75 e 0.5 al denominatore riflettono la diversa efficienza di ripartizione del carico ($Phi$) sui fianchi rispetto al contatto teorico:
1. *Innesti dentati CUNA (NC 008-01) ad evolvente di cerchio:* profilo analogo a quello delle ruote dentate, con lunghezza utile $l$ data da:
   $ l = frac(2 dot M_T, 0.75 dot h dot d dot z dot p_("amm")) $
   dove $z$ è il numero di denti, $h$ è l'altezza radiale della zona di contatto e $p_("amm") = 75 div 115$ MPa.
2. *Innesti con profilo a trapezio* (con $p_("amm") = 75 div 115$ MPa):
   $ l = frac(2 dot M_T, 0.5 dot h dot d dot z dot p_("amm")) $

#nota[
  *Sintesi d'esame — Profili scanalati:* la serie (UNI 220–223) si sceglie mediante il parametro $lambda$ e il tipo di centraggio; il dimensionamento pratico da tabella sfrutta $M'_T$ (in N·mm/mm) con fattori di sicurezza crescenti (1, 0.85, 0.25) e vincoli su $L/d$ per preservare il contatto pieno sotto scorrimento. I profili ad evolvente e a trapezio riducono l'intaglio a fatica da $K_f = 2.5 div 3.5$ fino a $1.5 div 2$.
]

=== Collegamenti Tramite Spine
#grid(
  columns: (1.5fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    Le spine costituiscono un collegamento di forma estremamente semplice ed economico, realizzato inserendo un perno cilindrico in un foro diametrale passante attraverso mozzo e albero. Oltre alla trasmissione del moto in sistemi a bassa dinamica (es. bracci meccanici o prolunghe di attrezzature manuali), le spine sono impiegate come _elementi fusibili di protezione_: in presenza di un sovraccarico torcente anomalo la spina si trancia di netto, disconnettendo l'utenza dall'albero motore e salvaguardando i componenti più costosi dell'impianto. Il sistema va però confinato in zone protette, poiché la rottura può provocare la proiezione radiale di frammenti metallici.
  ],
  [
    #include "figs/accoppiamenti/accoppiamenti-fig08.typ"
  ],
)

Il principio resistente si basa sull'equilibrio a taglio. Poiché la spina è passante, essa è sollecitata su *due sezioni resistenti* diametralmente opposte (ciascuna di area $A = pi d^2 / 4$): sulle due interfacce tra albero e mozzo agiscono due forze di taglio uguali e opposte $T$ che formano una coppia di braccio pari al diametro esterno dell'albero $D$:
$ M_T = T dot D = 2 dot T dot frac(D, 2) $
Su ciascuna sezione agisce quindi la forza $T = M_T / D$, da cui la tensione tangenziale media:
$ tau = frac(T, A) = frac(M_T, D) dot frac(4, pi dot d^2) $
Il momento massimo trasmissibile in esercizio (oppure il *momento di tranciatura* sostituendo $tau_("amm")$ con la tensione di rottura a taglio $tau_R$ nel dimensionamento come fusibile) risulta:
$ M_(T,"max") = tau_("amm") dot frac(pi dot d^2 dot D, 4) $

#nota[
  *Sintesi d'esame — Spine e doppio taglio:* attenzione all'apparente paradosso delle due sezioni resistenti: ciascuna sezione porta $T$ a braccio $D/2$, quindi complessivamente $M_T = 2 dot T dot (D/2) = T dot D$ e su ogni sezione la tensione è esattamente $tau = T / A$ con $A = pi d^2 / 4$. Per tarare la spina come _fusibile meccanico_ si sostituisce $tau_("amm")$ con $tau_R$, operando sempre in ambienti protetti.
]

=== Calettatori Commerciali e Industriali
Quando occorre accoppiare un albero e un mozzo perfettamente cilindrici senza eseguire lavorazioni di cave o scanalature, si impiegano i *calettatori commerciali ad attrito*: dispositivi interposti che, deformandosi o scorrendo su piani conici interni, generano una forte pressione radiale di forzamento.

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    #block(below: 0.4em)[*1. Sistema a dischi a stella (Ringspann)*]
    Costituito da dischi sagomati con profilo a greca sulla circonferenza, meccanicamente assimilabili a molle elastiche troncoconiche cedevoli. Sotto una forza assiale il disco si inflette tendendo ad appiattirsi: il diametro interno si riduce e quello esterno aumenta, generando un'azione di impuntamento radiale tra albero e mozzo. La flessibilità elastica è calcolabile analiticamente (come per le molle troncoconiche), rendendo il sistema economico, di facile inserimento e calibrabile impacchettando più dischi in serie (fino a un massimo di 16).
  ],
  [
    #include "figs/accoppiamenti/accoppiamenti-fig09.typ"
  ],
)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    #block(below: 0.4em)[*2. Anelli compensatori (Star)*]
    Anelli ondulati ottenuti per stampaggio da nastro di acciaio temprato per molle, con rilievi (bugne) vuoti simili a un "blister" svuotato. Inseriti in cava tra albero e mozzo, le bugne subiscono uno schiacciamento elastico che sviluppa la pressione di contatto necessaria alla trasmissione per attrito. Sono disponibili in due versioni costruttive: con *bordi piatti sul diametro esterno* per sistemi _albero base_, oppure con *bordi piatti sul diametro interno* per sistemi _foro base_.
  ],
  [
    #image("images/accoppiamenti/fig_accoppiamenti_3133.png", width: 65%)
  ],
)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1.5em,
  align: (left + horizon, center + horizon),
  [
    #block(below: 0.4em)[*3. Accoppiamento con anelli conici*]
    Impiega una serie di *coppie di anelli coassiali* (anello interno ed anello esterno) dotati di superficie troncoconica coniugata. Un coperchio flangiato, serrato assialmente con chiave dinamometrica per controllare con precisione il precarico, fa scorrere gli anelli lungo i piani inclinati trasformando la spinta assiale in pressione radiale. Lo svantaggio principale risiede nelle *perdite per attrito* lungo la serie: gli anelli progressivamente più lontani dalle viti ricevono una forza assiale decrescente, generando una pressione radiale non uniforme lungo l'albero.
  ],
  [
    #include "figs/accoppiamenti/accoppiamenti-fig10.typ"
  ],
)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    #block(below: 0.4em)[*4. Bussola conica (Taper-lock — Fenner)*]
    Accoppia un *adattatore/mozzo* con sede conica interna e una *bussola conica fessurata* dotata di piccola conicità autobloccante (nella vista frontale la quota 55° indica invece la posizione angolare della cava per linguetta $b, t_2$). La bussola presenta un *taglio longitudinale* che offre lo spazio di manovra elastico necessario a chiudersi radialmente sull'albero all'aumentare dell'affondamento assiale. Il serraggio avviene tramite *grani laterali* alloggiati in fori semi-filettati (metà sulla bussola e metà sull'adattatore): stringendoli si regola con precisione la pressione radiale, mentre l'apposito foro di estrazione ne agevola lo smontaggio.
  ],
  [
    #include "figs/accoppiamenti/accoppiamenti-fig11.typ"
  ],
)

#grid(
  columns: (1.05fr, 1fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    #block(below: 0.4em)[*5. Calettatori autocentranti (Tollok)*]
    Questi dispositivi compatti racchiudono integralmente le superfici coniche di serraggio al proprio interno, lasciando albero e mozzo perfettamente cilindrici senza alcuna lavorazione conica. Il Tollok è composto da due o più anelli conici contrapposti collegati da viti assiali: avvitandole, gli anelli scorrono sul piano inclinato interno e il calettatore si espande radialmente rendendo solidali albero e mozzo.
  ],
  [
    #include "figs/accoppiamenti/accoppiamenti-fig12.typ"
  ],
)

Il montaggio del Tollok prevede tre principali architetture del mozzo rispetto alla lunghezza $L_1$ dell'unità di bloccaggio: (i) *foro passante* (lunghezza mozzo $gt.eq L_1$); (ii) *sede con battuta* sul fondo per mozzi lunghi ($gt.eq 2 L_1$); (iii) *testa incassata a campana* ($gt.eq 2 L_1$) per alte velocità, in modo che in caso di rottura di una vite i frammenti impattino contro la campana venendo deviati assialmente anziché proiettati radialmente verso gli operatori.

La procedura di installazione avviene in configurazione completamente "scarica" (viti allentate). Il serraggio deve seguire rigorosamente due fasi: prima un *accostamento a croce* (agendo su viti diametralmente opposte) affinché gli anelli avanzino parallelamente senza basculare né indurre pericolose *sollecitazioni di flessione sulle viti*; solo una volta raggiunta la battuta uniforme si esegue la passata finale in *sequenza circonferenziale continua* per la calibrazione definitiva della coppia di serraggio.

Per il dimensionamento del mozzo (assimilato a un cilindro cavo di grosso spessore sottoposto alla pressione radiale dell'anello esterno), il diametro esterno minimo $"DM"$ deve verificare la relazione tabulata dal costruttore:
$ "DM" gt.eq D dot K $
dove $D$ è il diametro esterno di contatto del calettatore e $K$ è un coefficiente fornito dalle tabelle del catalogo Tollok in funzione di tre parametri: la tensione di snervamento del materiale del mozzo $R_(p 0.2)$ (in N/mm²), la pressione generata sul mozzo $p_n$ (in N/mm²) e il fattore geometrico di forma/larghezza del mozzo $C in {0.6, 0.8, 1.0}$ rispetto alla lunghezza $L_1$.

#nota[
  *Sintesi d'esame — Calettatori Tollok:* ricordare le due fasi di serraggio (prima *a croce* su diametri opposti per evitare il basculamento e la _flessione sulle viti_, poi *circonferenziale* di calibrazione finale) e la verifica del mozzo a cilindro di grosso spessore $"DM" gt.eq D dot K(R_(p 0.2), p_n, C)$ mediante le tabelle del catalogo costruttore.
]

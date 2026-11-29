#import "@preview/cetz:0.3.4": canvas, draw
#set page(margin: 1.5cm)
#set text(lang: "it", size: 11pt)
#set par(justify: true)
#let nota(body) = block(
  width: 100%, fill: luma(240), inset: 8pt, radius: 3pt, breakable: false, body,
)
#let circ = sym.degree

#set heading(numbering: "1.")
= *Solidi Assialsimmetrici e Recipienti in Pressione*

== Solidi assialsimmetrici

#grid(
  columns: (1.25fr, 1fr),
  column-gutter: 0.4cm,
  align: (left + horizon, center + horizon),
  [
    Un *solido assialsimmetrico* è generato dalla rivoluzione di una sezione piana attorno a un asse di simmetria. Questa geometria ricorre in numerosi componenti industriali: *dischi di turbina palettati*, *vele solari aerospaziali*, *recipienti in pressione*, *bombole* per gas e idrogeno (anche composite con _liner_ metallico e fibre avvolte), *silos* e *reattori* nucleari, chimici o metallurgici (alti fino a 100--150 m).
    Poiché le dimensioni della sezione trasversale non sono trascurabili rispetto allo sviluppo assiale, il paradigma della trave di De Saint-Venant decade: si adotta la terna principale $(r, c, z)$ — radiale, circonferenziale (con anomalia $theta$) e assiale — secondo la trattazione classica di Genta (1996).
  ],
  [#include "figs/solidi/solidi-fig01.typ"],
)

Affinché il modello risulti rigorosamente applicabile, devono essere soddisfatte *tre condizioni di assialsimmetria*:
1. *Assialsimmetria geometrica:* il volume è ottenuto per rivoluzione di una sezione piana attorno all'asse $z$ (es. un cilindro cavo generato da un rettangolo).
2. *Assialsimmetria dei carichi:* le azioni applicate (pressioni interne/esterne, forze centrifughe) sono uniformi lungo l'intera circonferenza. Carichi non uniformi (es. vento su una ciminiera) richiedono la sovrapposizione di più distribuzioni assialsimmetriche, non trattata in questo corso.
3. *Assialsimmetria del materiale:* le proprietà elastiche sono costanti lungo ogni circonferenza a raggio fissato. Si assume tipicamente materiale omogeneo, elastico lineare e isotropo (è tuttavia ammissibile l'ortotropia se allineata alle direzioni $r$ e $c$).

Soddisfatto questo triplice requisito, nessuna grandezza meccanica (tensioni $sigma$, deformazioni $epsilon$, spostamenti $u$) dipende dall'anomalia $theta$; lo stato tensionale dipende unicamente dalla coordinata radiale $r$:
$ sigma(r, theta, z) = sigma(r) $

=== Classificazione geometrica

#grid(
  columns: (1.75fr, 1fr),
  column-gutter: 0.4cm,
  align: (left + horizon, center + horizon),
  [
    In base alle proporzioni tra lunghezza assiale $L$, diametro $D$ e spessore radiale $s$, i solidi assialsimmetrici si classificano in:
    - *Tubi ($L >> D$):* lo sviluppo assiale è preponderante. In base al rapporto tra spessore radiale $s$ e raggio interno $r_i$ si distinguono in:
      - *Tubi sottili* ($s / r_i <= 0.1$): $sigma(r)$ uniforme nello spessore (*Teoria di Mariotte*).
      - *Tubi spessi* ($s / r_i > 0.1$): $sigma(r)$ variabile lungo il raggio (*Teoria di Lamé*).
    - *Dischi ($L << D$):* predomina lo sviluppo radiale (pieni o forati con piccolo foro centrale); possono essere radialmente spessi o sottili.
    - *Anelli:* elementi sottili sia in direzione assiale ($L << D$) sia in direzione radiale ($s / r_i <= 0.1$).
  ],
  [#include "figs/solidi/solidi-fig02.typ"],
)

#v(0.4em)
Alle tre categorie geometriche corrispondono regimi tensionali e deformativi distinti:
- *Dischi (stato di tensione piano):* poiché le facce anteriore e posteriore sono scariche e lo spessore assiale $L$ è esiguo, non si instaura un gradiente tensionale lungo $z$; si assume quindi uno *stato di tensione piano (biassiale)* con $sigma_z = 0$, mentre $sigma_r$ e $sigma_c$ sono tensioni principali.
- *Tubi (stato di deformazione piano o generalizzato):* la grande massa lungo l'asse oppone elevata rigidezza all'allungamento, instaurando uno *stato di deformazione piano* ($epsilon_z = 0$) oppure *piano generalizzato* ($epsilon_z = "cost"$), con stato tensionale *triassiale* ($sigma_r, sigma_c, sigma_z$ principali). La tensione $sigma_z$ dipende esclusivamente dalle *condizioni di vincolo* degli estremi, mentre $sigma_r$ e $sigma_c$ dipendono dalle *condizioni di carico* ($p_i, p_e$) e sono indipendenti dai vincoli d'estremità.

In ogni caso il problema elastico è risolto combinando le *equazioni di equilibrio*, di *congruenza* e *costitutive* (elasticità lineare del materiale).

=== Recipienti cilindrici in pressione

I recipienti cilindrici in pressione costituiscono l'applicazione paradigmatica dei solidi assialsimmetrici e presentano i seguenti aspetti strutturali:
- *Geometria e componenti:* sono formati da una superficie laterale cilindrica (*mantello*) chiusa alle estremità da *fondi* (o coperchi).
- *Condizioni vincolari d'estremità:* il solido può avere estremità libere/aperte (es. giunti di dilatazione a soffietto), rigidamente incastrate oppure chiuse da fondi saldati o imbullonati.
- *Analisi teorica dei fondi:* il comportamento dei fondi esula dal modello cilindrico e viene affrontato con la *teoria dei gusci (_shell_) e delle piastre*.
- *Effetti locali:* la giunzione rigida (saldatura) tra mantello e fondi introduce una discontinuità geometrica che genera *effetti di bordo*, da valutare separatamente in progettazione.

#nota[
  *Ambito di validità — Mariotte vs Lamé:* la *Teoria di Lamé* è generale e vale anche per pareti sottili, ma richiede una risoluzione più laboriosa; la *Teoria di Mariotte* fornisce formule algebriche immediate ed è valida *esclusivamente* per $s / r_i <= 0.1$. *Mai* applicare Mariotte ai tubi spessi ($s / r_i > 0.1$), poiché decade l'ipotesi di tensione uniforme nello spessore.
]

=== Tubo sottile con pressione interna (Mariotte)

#grid(
  columns: (0.75fr, 1fr),
  column-gutter: 0.2em,
  align: (center + horizon, center + horizon),
  [#include "figs/solidi/solidi-fig03.typ"],
  [#include "figs/solidi/solidi-fig04.typ"],
)

Nel caso di un tubo a parete sottile ($s / r_i <= 0.1$) soggetto a pressione interna $p_i$, si determinano direttamente le tensioni nel piano mediante equilibri macroscopici.

*Tensione radiale ($sigma_r$):* al bordo interno, l'equilibrio locale impone che la parete reagisca in compressione alla pressione del fluido. Sebbene al bordo esterno la pressione sia nulla o atmosferica (trascurabile rispetto a $p_i$), si assume in senso conservativo il valore dominante al bordo interno (punto più sollecitato):
$ sigma_(r i) = -p_i $

*Tensione circonferenziale ($sigma_c$):* sezionando il tubo con un piano diametrale longitudinale, la pressione interna tende a separare i due semigusci con una spinta risultante pari a $p_i dot D_i dot L$ sull'area diametrale proiettata. Tale azione è equilibrata dalle due "bretelle" laterali di parete (spessore $s$, lunghezza $L$), ciascuna sollecitata a trazione da $sigma_c$:
$ sigma_c dot s dot L dot 2 = p_i dot D_i dot L quad arrow.r.double quad sigma_c = p_i D_i / (2 s) = "cost" $
Poiché $D_i >> s$, la tensione circonferenziale è molto maggiore della pressione interna ed è definita *tensione membranale* (analoga a quella delle vele).

*Equazioni costitutive (Legge di Hooke generalizzata):* legano le deformazioni $epsilon$ alle tensioni principali $sigma$, includendo il modulo di Young $E$, l'effetto di richiamo trasversale (coefficiente di Poisson $nu$) e la dilatazione termica (con $alpha$ coefficiente di dilatazione termica lineare, espresso in $1 / (#circ "C") = #circ "C"^(-1)$ o $"K"^(-1)$):
$ epsilon_c &= 1/E [sigma_c - nu (sigma_r + sigma_z)] + alpha Delta T \
  epsilon_r &= 1/E [sigma_r - nu (sigma_c + sigma_z)] + alpha Delta T \
  epsilon_z &= underbrace(1/E [sigma_z - nu (sigma_r + sigma_c)], "dilatazione"\ "meccanica") + underbrace(alpha Delta T, "dilatazione"\ "termica") $

#grid(
  columns: (1.15fr, 1fr),
  column-gutter: 0.4cm,
  align: (left + horizon, center + horizon),
  [
    *Equazione di congruenza:* per assialsimmetria, l'unico spostamento radiale di interesse è $u$. Immaginando di tagliare e stendere in linea retta una fibra circolare di raggio iniziale $r$ (lunghezza $l_i = 2 pi r$), dopo la dilatazione radiale il raggio diventa $r + u$ (lunghezza $l_f = 2 pi (r + u)$). La deformazione circonferenziale è l'allungamento relativo:
    $ epsilon_c = (l_f - l_i) / l_i = (2 pi (r + u) - 2 pi r) / (2 pi r) = u / r $
    Invertendo la relazione si ottiene lo spostamento radiale:
    $ u = epsilon_c dot r = epsilon_c D / 2 $
    Sebbene per pareti sottili $r_i approx r_e$, lo spostamento progettuale d'interesse è quello al bordo interno $u_i$.
  ],
  [#include "figs/solidi/solidi-fig05.typ"],
)

=== Condizioni di vincolo assiale per il tubo sottile

La tensione assiale $sigma_z$ dipende esclusivamente dai vincoli alle estremità del tubo.

#grid(
  columns: (1.15fr, 1fr),
  column-gutter: 0.5cm,
  align: (left + horizon, center + horizon),
  [
    *1. Tubo sottile libero di dilatarsi, munito di fondi:* nei recipienti chiusi da coperchi o fondi (saldati o imbullonati), la pressione interna $p_i$ genera sul fondo una spinta assiale di distacco pari a $p_i (pi D_i^2) / 4$. L'equilibrio nel piano longitudinale impone che tale forza sia bilanciata dalla tensione $sigma_z$ sull'area della parete cilindrica ($pi D_m s approx pi D_i s$, essendo $D_m approx D_i$ per parete sottile):
    $ sigma_z dot pi D_i s = p_i (pi D_i^2) / 4 \
      arrow.r.double quad sigma_z = (p_i D_i) / (4 s) = sigma_c / 2 = "cost" $
    La tensione assiale vale dunque esattamente la metà di quella circonferenziale.
  ],
  [#include "figs/solidi/solidi-fig06.typ"],
)

#block(width: 100%, breakable: false)[
  Sostituendo le tre tensioni principali $sigma_r = -p_i$, $sigma_c$ e $sigma_z$ nelle equazioni costitutive e in quella di congruenza si ottengono $epsilon_c$ e lo spostamento radiale al bordo interno $u_i$:
  $ epsilon_c &= p_i / E [ D_i / (2 s) (1 - nu / 2) + nu ] + alpha Delta T \
    u_i &= D_i / 2 epsilon_c = D_i / 2 { p_i / E [ D_i / (2 s) (1 - nu / 2) + nu ] + alpha Delta T } $
]

*2. Tubo aperto o sconnesso (assialmente scarico):* se le estremità sono libere o collegate tramite giunti di dilatazione elastici (soffietti) che non trasmettono sforzi longitudinali, si ha $sigma_z = 0$. Dalle equazioni costitutive seguono:
$ epsilon_c &= p_i / E [ D_i / (2 s) + nu ] + alpha Delta T \
  u_i &= D_i / 2 epsilon_c = D_i / 2 { p_i / E [ D_i / (2 s) + nu ] + alpha Delta T } $

*3. Tubo incastrato agli estremi:* se le pareti d'estremità impediscono rigidamente l'allungamento longitudinale, vige il vincolo cinematico $epsilon_z = 0$. Dalla terza equazione di Hooke si ricava la tensione assiale indotta dall'effetto Poisson e dall'eventuale variazione termica impedita:
$ epsilon_z &= 1/E [sigma_z - nu (sigma_r + sigma_c)] + alpha Delta T = 0 \
  sigma_z &= nu (sigma_r + sigma_c) - E alpha Delta T = nu p_i ( D_i / (2 s) - 1 ) - E alpha Delta T $
Sostituendo $sigma_r, sigma_c, sigma_z$ nelle equazioni costitutive e in $u_i = epsilon_c D_i / 2$:
$ epsilon_c &= p_i / E (1 + nu) [ D_i / (2 s) (1 - nu) + nu ] + alpha Delta T (1 + nu) \
  u_i &= D_i / 2 { p_i / E (1 + nu) [ D_i / (2 s) (1 - nu) + nu ] + alpha Delta T (1 + nu) } $

#nota[
  *Strategia d'esame e tensioni termiche nel tubo sottile:* non occorre memorizzare le formule letterali espanse di $epsilon_c$ e $u_i$. È sufficiente ricordare $sigma_r = -p_i$, $sigma_c = p_i D_i / (2 s)$, le tre condizioni per $sigma_z$ (in particolare $sigma_z = nu (sigma_r + sigma_c) - E alpha Delta T$ nel caso incastrato), la Legge di Hooke e $u = epsilon_c r$, sostituendo direttamente i valori numerici. Nel tubo incastrato, *piccole variazioni uniformi di temperatura* generano *elevate tensioni assiali* ($-E alpha Delta T$).
]

== Tubo spesso: Teoria di Lamé

#grid(
  columns: (1.8fr, 1fr),
  column-gutter: 0.5cm,
  align: (left + horizon, center + horizon),
  [
    Quando decade l'ipotesi di parete sottile ($s / r_i > 0.1$), le tensioni variano radialmente nello spessore. In ipotesi di geometria, carichi e materiale (isotropo) a *simmetria circolare*, valgono tre postulati:
    1. nessuna variabile ($sigma, epsilon, u$) dipende dall'angolo al centro $theta$;
    2. le forze su un settore sono simmetriche rispetto alla sua bisettrice;
    3. le tensioni normali $sigma_r$ e $sigma_c$ (e $sigma_a equiv sigma_z$) sono *principali*.

    Si isola un concio elementare delimitato da $r$, $r + dif r$ e dall'angolo $dif theta$, mantenendo finita la profondità assiale $b$: tale convenzione è lecita poiché $b$ si semplifica nell'equilibrio sul piano della sezione.
  ],
  [#include "figs/solidi/solidi-fig07.typ"],
)

Delle 6 equazioni di equilibrio nello spazio tridimensionale, 5 sono identicamente soddisfatte per simmetria:
- l'equilibrio alla traslazione assiale secondo $a$, alla rotazione attorno al raggio $r$ e alla rotazione attorno all'asse $c$, *perché sono nulle le forze ortogonali al piano $r$–$c$*;
- l'equilibrio alla rotazione attorno all'asse $a$ e alla traslazione secondo $c$, *perché le forze nel piano $r$–$c$ sono simmetriche rispetto alla bisettrice*.

Rimane dunque utile una sola equazione: *l'equilibrio alla traslazione lungo il raggio $r$*.

=== Equazioni di equilibrio

#grid(
  columns: (1.3fr, 1.15fr),
  column-gutter: 0.5cm,
  align: (left + horizon, center + horizon),
  [
    Il settore circolare elementare svolge il ruolo del cubetto elementare della meccanica del continuo. Sulla faccia radiale inferiore (area $r dif theta dot b$) agisce la forza $sigma_r dot r dif theta dot b$; passando al raggio $r + dif r$ (faccia superiore), la forza varia del proprio gradiente radiale $dif / (dif r) (sigma_r dot r dif theta dot b) dif r$.

    Sulle due facce laterali di area $dif r dot b$ agiscono le forze circonferenziali $sigma_c dot dif r dot b$ (parallele all'asse $c$ locale): per assialsimmetria, a parità di $r$ esse hanno esattamente la *stessa intensità* sui due lati, senza gradiente in $theta$.
  ],
  [#include "figs/solidi/solidi-fig08.typ"],
)

#v(0.4em)
#grid(
  columns: (1.15fr, 1fr),
  column-gutter: 0.6cm,
  align: (left + horizon, center + horizon),
  [
    Poiché le facce laterali sono inclinate di $(dif theta) / 2$ rispetto alla bisettrice, *ciascuna* forza circonferenziale proietta lungo il raggio una componente rivolta verso il centro pari a:
    $ sigma_c dot dif r dot b dot sin((dif theta) / 2) approx sigma_c dot dif r dot b dot (dif theta) / 2 $
    Sommando entrambe le facce laterali si ottiene la risultante radiale $-sigma_c dot dif r dot b dot dif theta$. Inoltre, un eventuale carico per unità di volume $Phi_v$ (dovuto ad es. a campi termici, piezoelettrici o centrifughi) contribuisce con $+Phi_v dot r dif theta dot b dot dif r$. Nell'equilibrio radiale compaiono dunque tre contributi:
    $ sigma_r &arrow.r + dif / (dif r) (sigma_r dot r dot dif theta dot b) dif r \
      Phi_v &arrow.r + Phi_v dot r dot dif theta dot b dot dif r \
      sigma_c &arrow.r - sigma_c dot dif r dot b dot dif theta $
  ],
  [#include "figs/solidi/solidi-fig09.typ"],
)

Per spessore $b$ costante rispetto a $r$ e in assenza di carichi di volume ($Phi_v = 0$), l'equilibrio si semplifica in:
$ cancel(b dot dif theta) dif / (dif r) (sigma_r dot r) cancel(dif r) - sigma_c cancel(dot b dot dif theta dot dif r) = 0 $

L'equazione differenziale di equilibrio radiale si esprime quindi in due forme equivalenti:
$ dif / (dif r) (sigma_r dot r) - sigma_c &= 0 quad & (1^a " forma") \
  r (dif sigma_r) / (dif r) + (sigma_r - sigma_c) &= 0 quad & (2^a " forma") $

=== Equazioni di congruenza

Per risolvere il problema iperstatico, le deformazioni nel piano sono espresse in funzione dell'unico spostamento radiale $u(r)$:
$ cases(
    epsilon_r = (dif u) / (dif r),
    epsilon_c = u / r,
  ) quad arrow.r.double quad epsilon_r = dif / (dif r) (epsilon_c dot r) $
Sviluppando la derivata del prodotto, si ottengono le due forme equivalenti dell'*equazione di compatibilità cinematica (congruenza)*:
$ dif / (dif r) (epsilon_c dot r) - epsilon_r &= 0 quad & (1^a " forma") \
  r (dif epsilon_c) / (dif r) - (epsilon_r - epsilon_c) &= 0 quad & (2^a " forma") $
Si osservi la *dualità strutturale* con l'equazione di equilibrio: sostituendo $sigma$ con $epsilon$, si scambiano i pedici $r arrow.l.r c$ nella prima forma e si inverte il segno del termine differenziale nella seconda.

=== Equazioni costitutive del materiale

A titolo esemplificativo si considera il caso del disco in stato di *tensione piana* ($sigma_a = 0$, trascurando il termine termico):

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1.5em,
  align: center + horizon,
  [
    *Prima forma*
    $ epsilon_r = 1 / E (sigma_r - nu sigma_c) $
    $ epsilon_c = 1 / E (sigma_c - nu sigma_r) $
  ],
  [
    *Seconda forma*
    $ sigma_r = E / (1 - nu^2) (epsilon_r + nu epsilon_c) $
    $ sigma_c = E / (1 - nu^2) (epsilon_c + nu epsilon_r) $
  ],
)

*N.B.:* la condizione $sigma_a = 0$ implica comunque una deformazione assiale non nulla per effetto Poisson: $epsilon_a = -nu / E (sigma_r + sigma_c)$.

Per sottrazione diretta delle coppie di equazioni si ottengono le relazioni differenziali accoppiate:

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1.5em,
  align: center + horizon,
  block(width: 100%, fill: luma(245), stroke: 0.6pt + luma(180), inset: 8pt, radius: 3pt, breakable: false)[
    $ (epsilon_c - epsilon_r) = 1 / E (1 + nu) (sigma_c - sigma_r) $
  ],
  block(width: 100%, fill: luma(245), stroke: 0.6pt + luma(180), inset: 8pt, radius: 3pt, breakable: false)[
    $ (sigma_r - sigma_c) = E / (1 - nu^2) (1 - nu) (epsilon_r - epsilon_c) $
  ],
)

=== Soluzione generale delle equazioni di Lamé

Combinando equilibrio, congruenza e legame costitutivo il sistema differenziale ammette una soluzione analitica chiusa lungo due vie duali:
- *In termini di spostamenti:* eliminando le tensioni dall'equilibrio si ottiene $epsilon_r + epsilon_c = "cost"$, la cui integrazione conduce alla legge generale dello spostamento radiale:
  $ u(r) = M r + N / r $
- *In termini di tensioni:* eliminando le deformazioni dalla congruenza si ottiene $sigma_r + sigma_c = 2 A = "cost"$, da cui discendono le *equazioni generali di Lamé* (nella convenzione standard di letteratura):
  $ cases(
      sigma_r = A - B / r^2,
      sigma_c = A + B / r^2,
    ) quad arrow.r.double quad sigma_r + sigma_c = 2 A = "cost" $

Le costanti di integrazione $A$ e $B$ si determinano imponendo le condizioni al contorno sulla tensione radiale ai bordi interno ($r_i = D_i / 2$) ed esterno ($r_e = D_e / 2$), mentre $sigma_z$ viene ricavata separatamente in base ai vincoli assiali.

#nota[
  *Dualità e convenzione di segno di $B$ in Lamé:* grazie alla dualità tra equilibrio ($r arrow.l.r c$) e congruenza si ricordano rapidamente le equazioni differenziali. Nella derivazione teorica compare talvolta $sigma_r = A + B / r^2$ e $sigma_c = A - B / r^2$, mentre nella forma applicativa standard si adotta $sigma_r = A - B / r^2$ e $sigma_c = A + B / r^2$: scambiare il segno davanti a $B / r^2$ (purché resti opposto tra $sigma_r$ e $sigma_c$) cambia solo il segno della costante $B$, lasciando invariati i risultati fisici.
]

=== Tubo spesso con pressione interna ed esterna

#grid(
  columns: (1.1fr, 1fr),
  column-gutter: 0.6cm,
  align: (left + top, center + horizon),
  [
    Nel caso generale il solido è soggetto simultaneamente a una pressione interna $p_i$ e a una pressione esterna $p_e$ (es. gasdotti con fluido interno e pressione atmosferica esterna, oppure mozzi soggetti a forzamento).

    Nei *dischi da turbina* con palette collegate tramite _pin_ rovesci, l'azione centrifuga delle palette sul bordo esterno genera una *trazione verso l'esterno*: il modello resta identico, ma il segno della condizione al contorno esterna si inverte in $sigma_(r e) = +p_e$ (invece di $-p_e$ per compressione).

    Operativamente conviene impostare il sistema lineare #box[$2 times 2$] nelle incognite $A$ e $B$ e risolverlo numericamente, senza memorizzare le espressioni letterali dei manuali.
  ],
  [#include "figs/solidi/solidi-fig10.typ"],
)

Imponendo le condizioni al contorno di compressione ai bordi interno ed esterno:
$ cases(
    sigma_(r i) = -p_i = A - B / r_i^2,
    sigma_(r e) = -p_e = A - B / r_e^2,
  ) $
la soluzione letterale del sistema in funzione dei diametri $D_i = 2 r_i$ e $D_e = 2 r_e$ fornisce:
$ A = p_i D_i^2 / (D_e^2 - D_i^2) - p_e D_e^2 / (D_e^2 - D_i^2), quad
  B = ((p_i - p_e) D_i^2 D_e^2) / (4 (D_e^2 - D_i^2)) $
Sostituendo $A$ e $B$ nelle equazioni di Lamé si ricava l'andamento delle tensioni al generico diametro $D = 2 r$ (che rappresenta la variabile indipendente al denominatore):
$ sigma_r &= -p_i ((D_i / D)^2 - (D_i / D_e)^2) / (1 - (D_i / D_e)^2) - p_e (1 - (D_i / D)^2) / (1 - (D_i / D_e)^2) \
  sigma_c &= p_i ((D_i / D)^2 + (D_i / D_e)^2) / (1 - (D_i / D_e)^2) - p_e (1 + (D_i / D)^2) / (1 - (D_i / D_e)^2) $

=== Tubo spesso con sola pressione interna

Le condizioni al contorno sono:
$ cases(
    sigma_(r i) = -p_i,
    sigma_(r e) = 0,
  ) quad arrow.r.double quad A = p_i D_i^2 / (D_e^2 - D_i^2), quad sigma_r + sigma_c = 2 A = "cost" $

#grid(
  columns: (1.05fr, 1fr),
  column-gutter: 0.6cm,
  align: (left + horizon, center + horizon),
  [
    Nel diagramma in funzione del raggio $r$, la tensione radiale $sigma_r$ parte da $-p_i$ al bordo interno e cresce con andamento iperbolico fino ad annullarsi al bordo esterno ($r_e = D_e / 2$), dove si verifica quindi $A = B / r_e^2$.

    Poiché $sigma_c = A + B / r^2$ e $sigma_r = A - B / r^2$, le due curve sono simmetriche rispetto alla retta orizzontale $sigma = A$: ribaltando $sigma_r$ rispetto a tale asse di simmetria si ottiene $sigma_c$, che passa dal massimo $sigma_(c i) = 2 A + p_i$ al bordo interno fino a $sigma_(c e) = 2 A$ al bordo esterno.

    La differenza massima $|sigma_c - sigma_r|$ (criterio di Tresca) si verifica sempre al *bordo interno* ($r_i$), che è il punto più sollecitato. In sede d'esame conviene incrociare il tracciamento grafico con il calcolo analitico ai due bordi $r_i$ e $r_e$.
  ],
  [#include "figs/solidi/solidi-fig11.typ"],
)

=== Tubo spesso con sola pressione esterna

In caso di schiacciamento idrostatico esterno o interferenza sul bordo esterno (mentre per il disco di turbina palettato si avrebbe trazione esterna $+p_e$), le condizioni al contorno sono:
$ cases(
    sigma_(r i) = 0,
    sigma_(r e) = -p_e,
  ) quad arrow.r.double quad A = -p_e D_e^2 / (D_e^2 - D_i^2), quad sigma_r + sigma_c = 2 A = "cost" $

#grid(
  columns: (1.05fr, 1fr),
  column-gutter: 0.6cm,
  align: (left + horizon, center + horizon),
  [
    La curva $sigma_r$ parte da $0$ al bordo interno e scende fino a $-p_e$ al bordo esterno con profilo "a ugello" rivolto verso il basso. L'asse di simmetria $sigma = A$ giace ora nel semipiano negativo: ribaltando $sigma_r$ rispetto ad $A$ si ottiene $sigma_c$ (tutta di compressione, fino a $sigma_(c i) = 2 A$). Nonostante il carico agisca dall'esterno, il *punto critico rimane il bordo interno*, dove la curvatura è maggiore e la tensione si concentra.

    Se non si calcola analiticamente il segno di $A$, il grafico in $r$ induce facilmente *tre errori tipici*: (1) collocare l'asse $A$ nel semipiano positivo anziché negativo; (2) disegnare concavità e convessità invertite per simmetria; (3) attribuire la massima differenza tensionale al bordo esterno anziché a quello interno.
  ],
  [#include "figs/solidi/solidi-fig12.typ"],
)
t
=== Regola del Biliardo (Metodo Grafico di Strozzi)

Per evitare gli errori di concavità propri delle iperboli in $r$, il metodo grafico di Strozzi introduce in ascissa la variabile $1 / r^2$: le leggi di $sigma_r$ e $sigma_c$ diventano *rette*. Nel caso di sola pressione esterna ($sigma_(r i) = 0$, $sigma_(r e) = -p_e$), i *7 passi* della costruzione corrispondono esattamente ai numeri blu in figura:

#grid(
  columns: (1.05fr, 1fr),
  column-gutter: 0.6cm,
  align: (left + horizon, center + horizon),
  [
    *1.* Si segna il punto al bordo interno $(1 / r_i^2, 0)$: poiché $r_i < r_e$, l'ascissa $1 / r_i^2$ (etichettata $D_i / 2$) sta più lontano dall'origine rispetto a $1 / r_e^2$. \
    *2.* Si segna il punto al bordo esterno $(1 / r_e^2, -p_e)$ (etichettato $D_e / 2$). \
    *3.* Si traccia la retta passante per *1* e *2*: essa descrive l'andamento esatto di $sigma_r$. \
    *4.* Si prolunga la retta fino all'asse delle ordinate ($1 / r^2 = 0$): l'intercetta fornisce direttamente la costante $A$. \
    *5.* Immaginando l'asse verticale come la sponda di un biliardo, la retta "rimbalza" specularmente rispetto a $sigma = A$, generando la retta di $sigma_c$. \
    *6.* L'intersezione di $sigma_c$ con la verticale del bordo esterno fornisce $sigma_(c e)$. \
    *7.* L'intersezione di $sigma_c$ con la verticale del bordo interno fornisce $sigma_(c i) = 2 A$ (bordo più sollecitato).
  ],
  [#include "figs/solidi/solidi-fig13.typ"],
)

Questo diagramma lineare si costruisce rapidamente anche su un foglio a quadretti senza incertezze sulle pendenze, costituendo un controllo immediato del classico grafico in $r$ (adottato nei testi come Genta).

#nota[
  *Consiglio pratico d'esame:* risolvere il sistema $2 times 2$ in $A$ e $B$ numericamente (anche tramite la funzione lineare della calcolatrice), calcolare $sigma_r$ e $sigma_c$ ai due bordi e verificare sempre il segno di $A$ e la concavità del diagramma in $r$ tramite la *Regola del Biliardo* in $1 / r^2$.
]

=== Condizioni di vincolo assiale per il tubo spesso

Come per il tubo sottile, la tensione assiale $sigma_z$ dipende dalle condizioni di vincolo alle estremità:

#grid(
  columns: (1.15fr, 1fr),
  column-gutter: 0.5cm,
  align: (left + horizon, center + horizon),
  [
    - *Tubo spesso con fondi (libero di dilatarsi):* la pressione interna $p_i$ spinge sui fondi con forza $p_i (pi D_i^2) / 4$, equilibrata da $sigma_z$ sull'intera sezione resistente della corona circolare. A differenza del tubo sottile, non è più lecito approssimare l'area con $pi D_i s$, ma occorre la differenza esatta delle aree:
      $ sigma_z (pi (D_e^2 - D_i^2)) / 4 = p_i (pi D_i^2) / 4 \
        arrow.r.double quad sigma_z = (p_i D_i^2) / (D_e^2 - D_i^2) = A = "cost" $
  ],
  [#include "figs/solidi/solidi-fig14.typ"],
)

- *Tubo spesso aperto (assialmente scarico):* non vi sono vincoli longitudinali, quindi $sigma_z = 0$. La deformazione assiale risulta costante e non nulla (stato di deformazione piano generalizzato; le sezioni restano piane):
  $ epsilon_z = -1 / E [nu (sigma_r + sigma_c)] + alpha Delta T = -(2 nu A) / E + alpha Delta T = "cost" $

- *Tubo spesso con estremi incastrati:* l'allungamento longitudinale è impedito ($epsilon_z = 0$). Dalla legge di Hooke si ottiene:
  $ epsilon_z = 1 / E [sigma_z - nu (sigma_r + sigma_c)] + alpha Delta T = 1 / E [sigma_z - 2 nu A] + alpha Delta T = 0 $
  #block(width: 100%, breakable: false)[
    La tensione assiale risulta quindi:
    $ sigma_z = 2 nu A - E alpha Delta T $
  ]
  In assenza di gradiente termico ($Delta T = 0$), si ha $sigma_z = 2 nu A$. Poiché per i materiali metallici $nu approx 0.2$--$0.3$, risulta $2 nu approx 0.4$--$0.6$ (sempre $0 < 2 nu < 1$): graficamente $sigma_z$ si colloca tra l'asse zero (tubo aperto) e la retta $A$ (tubo con fondi), rimanendo compresa tra $sigma_r$ e $sigma_c$. Diversamente, nel *tubo aperto* ($sigma_z = 0$) quando $sigma_r$ e $sigma_c$ hanno lo stesso segno (es. sola pressione esterna), $sigma_z = 0$ esce dall'intervallo $[sigma_r, sigma_c]$ e può entrare nella differenza massima di Tresca.

#nota[
  *Tensioni termiche e trappola di Tresca nel tubo spesso:* nel caso incastrato, *piccole variazioni uniformi di temperatura* producono *elevate tensioni assiali* ($-E alpha Delta T$). Per il criterio di Tresca occorre controllare sempre *tutte e tre le differenze* $|sigma_c - sigma_r|$, $|sigma_c - sigma_z|$ e $|sigma_r - sigma_z|$: mentre $sigma_z = A$ e $sigma_z = 2 nu A$ cadono dentro la forcella $[sigma_r, sigma_c]$, nel tubo aperto ($sigma_z = 0$) con $sigma_r, sigma_c$ concordi la tensione $sigma_z = 0$ può risultare determinante.
]

=== Spostamento radiale

Dall'equazione di congruenza $u = r epsilon_c$, combinando la legge di Hooke con le soluzioni di Lamé ($sigma_r = A - B / r^2$, $sigma_c = A + B / r^2$), si ricava l'espressione generale dello spostamento radiale:
$ u &= r / E [sigma_c - nu (sigma_r + sigma_z)] + r alpha Delta T \
  u &= r / E [A (1 - nu) + B / r^2 (1 + nu) - nu sigma_z] + r alpha Delta T $

Nel caso di un *tratto di tubo spesso aperto* ($sigma_z = 0$), essa si semplifica in:
$ u = r / E [A (1 - nu) + B / r^2 (1 + nu)] + r alpha Delta T $
Sostituendo le costanti $A$ e $B$ nei due casi di carico fondamentali (al generico diametro $D = 2 r$), si ottengono le espressioni chiuse di riferimento:
- *Sola pressione interna $p_i$* ($sigma_(r i) = -p_i$, $sigma_(r e) = 0$):
  $ u = p_i D / (2 E) ((D_i / D_e)^2) / (1 - (D_i / D_e)^2) [ (1 - nu) + (D_e / D)^2 (1 + nu) ] + D / 2 alpha Delta T quad (1) $
- *Sola pressione esterna $p_e$* ($sigma_(r i) = 0$, $sigma_(r e) = -p_e$):
  $ u = -p_e D / (2 E) 1 / (1 - (D_i / D_e)^2) [ (1 - nu) + (D_i / D)^2 (1 + nu) ] + D / 2 alpha Delta T quad (2) $

=== Caso dell'albero pieno

Un caso limite fondamentale riguarda l'*albero pieno* (tubo con foro centrale nullo, $D_i = 0$ ovvero $r_i = 0$) soggetto a una pressione esterna $p_e$ (tipica del forzamento col mozzo). Affinché le tensioni restino finite per $r arrow.r 0$ evitando la singolarità del termine $B / r^2$, si deve imporre $B = 0$:
$ B = 0 quad arrow.r.double quad sigma_r = sigma_c = A = -p_e = "cost" $
Lo stato tensionale nel piano è dunque uniforme in tutto l'albero e lo spostamento radiale al diametro $D$ assume la forma compatta:
$ u = -p_e D / (2 E) (1 - nu) + D / 2 alpha Delta T quad (3) $
Le espressioni (1)--(3) costituiscono la base analitica per lo studio del *collegamento forzato albero–mozzo*.

=== Tubo spesso: formula di progetto

Si consideri un *tratto di tubo spesso aperto* ($sigma_z = 0$) soggetto a *sola pressione interna* $p_i = p$. Introducendo il rapporto geometrico adimensionale $beta = D_i / D_e$, il punto di progetto è il *bordo interno* ($r = r_i$), dove le tensioni principali valgono:
#block(width: 100%, breakable: false)[
  $ sigma_r = -p_i = -p, quad sigma_z = 0, quad sigma_c = p_i (1 + (D_i / D_e)^2) / (1 - (D_i / D_e)^2) = p (1 + beta^2) / (1 - beta^2) $
]

Secondo l'ipotesi di *Von Mises*, la tensione ideale generale tridimensionale è:
$ sigma_"id" = 1 / sqrt(2) sqrt((sigma_c - sigma_r)^2 + (sigma_c - sigma_z)^2 + (sigma_r - sigma_z)^2) $
Nel caso biassiale considerato ($sigma_z = 0$) essa si riduce alla forma:
$ sigma_"id" = sqrt(sigma_c^2 + sigma_r^2 - sigma_r sigma_c) $
Sostituendo $sigma_r$ e $sigma_c$ in funzione di $p$ e $beta$ e semplificando si ottiene la *formula di progetto*:
$ sigma_"id" = p sqrt(((1 + beta^2) / (1 - beta^2))^2 + 1 + (1 + beta^2) / (1 - beta^2)) quad arrow.r.double quad sigma_"id" = p sqrt(3 + beta^4) / (1 - beta^2) $
Imponendo la condizione limite $sigma_"id" = sigma_"amm"$, la relazione si utilizza in due modi:
- dati $p$ e $beta$, si ricava la *tensione ammissibile* richiesta al materiale ($sigma_"amm"$);
- dati il materiale ($sigma_"amm"$) e la geometria ($beta$), si determina la *massima pressione interna ammissibile*:
  $ p_"amm" = sigma_"amm" (1 - beta^2) / sqrt(3 + beta^4) $

#nota[
  *Uso d'esame delle formule in $beta$ e collegamento al forzamento:* le espressioni (1)--(3) dello spostamento radiale si ritroveranno direttamente nei collegamenti forzati albero–mozzo. Le formule compatte in $beta = D_i / D_e$ servono a riconoscere e leggere i formulari normativi; all'esame è più sicuro calcolare numericamente $sigma_r, sigma_c, sigma_z$ al bordo critico e applicare direttamente Von Mises o Tresca.
]

== Anello sottile rotante

#grid(
  columns: (1.05fr, 1fr),
  column-gutter: 0.6cm,
  align: (left + horizon, center + horizon),
  [
    L'*anello sottile rotante* è una degenerazione geometrica del tubo a parete sottile caratterizzata da dimensioni ridotte sia assialmente sia radialmente ($L << D$, $s / r_i <= 0.1$).

    È il modello tipico dell'*anello interno di un cuscinetto* calettato su un albero rotante a velocità angolare $omega$ costante: l'azione sollecitante non è una pressione statica, bensì la forza centrifuga generata dall'inerzia del corpo in rotazione.
  ],
  [#include "figs/solidi/solidi-fig15.typ"],
)

#v(0.4em)
#grid(
  columns: (1.05fr, 1fr),
  column-gutter: 0.6cm,
  align: (left + horizon, center + horizon),
  [
    Analogamente all'impostazione a parete sottile di Mariotte, si isola un settore elementare di spessore radiale $s$, profondità assiale $B$ (notazione analoga alla fascia delle ruote dentate) e sviluppo d'arco $r dif phi$, avente volume infinitesimo:
    $ dif V = s B dot r dif phi $
    Essendo la massa elementare $dif m = rho dif V$ (con $rho$ densità del materiale), su tale porzione agisce una *forza centrifuga inerziale* diretta radialmente verso l'esterno:
    $ dif F = dif m omega^2 r = rho dif V omega^2 r = rho s B omega^2 r^2 dif phi $
  ],
  [#include "figs/solidi/solidi-fig16.typ"],
)

#v(0.4em)
#grid(
  columns: (1.2fr, 1fr),
  column-gutter: 0.6cm,
  align: (left + horizon, center + horizon),
  [
    A differenza di una pressione idrostatica, la forza centrifuga è una *forza inerziale* la cui direzione varia radialmente da punto a punto: la risultante di distacco $F^omega$ sul semianello non si calcola per semplice proiezione idraulica, ma integrando le componenti verticali $dif F sin phi$ lungo $[0, pi]$:
    $ F^omega = integral_0^pi dif F sin phi = 2 rho omega^2 r^2 s B $
    L'equilibrio radiale è assicurato dalle due reazioni circonferenziali $T = sigma_c^omega s B$ sulle sezioni di taglio:
    $ 2 T = F^omega &arrow.r.double 2 sigma_c^omega s B = 2 rho omega^2 r^2 s B \
      &arrow.r.double sigma_c^omega = rho omega^2 r^2 $
  ],
  [#include "figs/solidi/solidi-fig17.typ"],
)

#v(0.4em)
Dato che lo spessore radiale è esiguo, si approssima in senso conservativo $r approx D_e / 2$, ottenendo una tensione circonferenziale centrifuga uniforme:
$ sigma_c^omega approx rho omega^2 D_e^2 / 4 = sigma_0 = "cost" $
Le tensioni radiale e assiale dovute alla sola centrifugazione sono invece nulle ($sigma_r^omega = sigma_z^omega = 0$).

*Problema del calettamento (_scalettamento_):* durante la rotazione, la forza centrifuga dilata radialmente l'anello interno del cuscinetto; se l'allargamento al bordo interno supera l'interferenza di montaggio, l'anello perde aderenza e ruota rispetto all'albero (*_scalettamento_*). Poiché $sigma_r^omega = sigma_z^omega = 0$, la deformazione circonferenziale è data semplicemente da $epsilon_c = sigma_c^omega / E$, e lo spostamento radiale al bordo interno ($r_i = D_i / 2$) vale:
$ u_i^omega = D_i / 2 epsilon_c = D_i / 2 sigma_c^omega / E = (D_i rho omega^2 D_e^2) / (8 E) $
Nella formula convivono entrambi i diametri: il diametro interno $D_i$ indica la sede di contatto dove si misura la perdita di interferenza, mentre il diametro esterno $D_e$ è impiegato in senso conservativo nel calcolo di $sigma_c^omega$, essendo il raggio più distante dall'asse di rotazione e quindi soggetto alla massima accelerazione e forza centrifuga ($omega^2 r$).

#nota[
  *Formula chiave d'esame — Scalettamento:* ricordare l'espressione $u_i^omega = (D_i rho omega^2 D_e^2) / (8 E)$ (o saperla ricavare rapidamente da $2 T = F^omega$), tenendo ben distinto il ruolo di $D_i$ (sede di aderenza) e $D_e$ (massima azione centrifuga), fondamentale nel calcolo della perdita di interferenza dei collegamenti forzati albero–cuscinetto.
]
#pagebreak(weak: true)

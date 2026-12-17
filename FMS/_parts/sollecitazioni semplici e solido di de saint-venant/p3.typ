#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

#block(breakable: false)[== Equilibrio interno e vettore tensione

Per descrivere lo stato di sollecitazione all'interno di un corpo deformabile mediante la teoria dell'elasticità, si adottano quattro ipotesi di lavoro sul continuo materiale:
- *continuità*: il corpo riempie in modo continuo l'intero volume occupato, trascurando la struttura discreta della materia così da poter applicare il calcolo infinitesimale;
- *perfetta elasticità*: al cessare delle azioni esterne il corpo recupera integralmente la configurazione indeformata iniziale;
- *omogeneità*: le proprietà meccaniche del materiale non dipendono dal punto né dalle dimensioni dell'elemento di volume considerato;
- *isotropia*: le proprietà meccaniche sono identiche lungo tutte le direzioni uscenti da un punto.

Consideriamo un corpo in equilibrio statico sotto un sistema generico di forze esterne e sezioniamolo idealmente con un piano. Ciascuna delle due parti separate resta in equilibrio sotto l'azione dei carichi e delle reazioni vincolari esterni applicati su di essa e delle *forze generalizzate interne* (le caratteristiche di sollecitazione) che l'altra parte esercita in modo continuo sulla sezione trasversale.]

#fig-safe(include "../../figs/sollecitazioni-semplici-e-solido-di-de-saint-venant/sollecitazioni-semplici-e-solido-di-de-saint-venant-fig04.typ", max-h: 5.4cm) /* figura materiale-c6-p3-01, pagina 4: Mostrare il corpo cilindrico sezionato con la terna destra $x$, $y$, $z$ e le sei caratter */

Dalle equazioni di equilibrio statico si ricavano la forza risultante $bold(R)$ e il momento risultante $bold(M)$ della distribuzione continua di forze interne agenti su un'area infinitesima $dif A$ centrata nel generico punto $P$ della sezione, di versore normale $bold(n)$. Per passare a grandezze puntuali, si fa tendere a zero l'area $dif A$ sotto l'ipotesi di assenza di coppie distribuite, cioè $lim_(dif A arrow.r 0) bold(M) \/ dif A = bold(0)$, e si definisce il *vettore tensione* in $P$:
$ bold(t) (bold(n), P) = lim_(dif A arrow.r 0) bold(R) / (dif A) $
In generale il vettore tensione non è parallelo alla normale $bold(n)$ e dipende sia dal punto $P$ sia dalla giacitura della superficie. Su ogni elemento d'area $dif A$ passante per $P$ esso si scompone in una *tensione normale* $sigma$, diretta lungo la normale $bold(n)$, e in due *tensioni tangenziali* $tau$, giacenti nel piano della superficie e perpendicolari a $bold(n)$.

L'equilibrio globale della sezione trasversale di area $A$ si esprime integrando il vettore tensione sulla sezione stessa:
$ integral_A bold(t) dif A = bold(R), quad integral_A bold(r) times bold(t) dif A = bold(M) $
dove $bold(r)$ è il vettore posizione del punto $P$ rispetto al polo di riduzione dei momenti.

Lo stato di tensione in $P$ è completamente determinato quando si conoscono le componenti del vettore tensione su tre superfici infinitesime mutuamente ortogonali passanti per $P$, che individuano un _cubetto elementare_ con facce perpendicolari agli assi $x$, $y$, $z$. Ciascuna delle nove componenti di tensione è contraddistinta da due pedici: il primo indica la giacitura della faccia (tramite la direzione della sua normale $x$, $y$ o $z$), mentre il secondo indica la direzione lungo la quale agisce la componente.

#domanda-esame(numero: 8)[Descrivere le ipotesi del solido di De Saint-Venant e il metodo inverso.]
== Solido di De Saint-Venant e metodo inverso

La teoria tecnica delle travi deriva dagli studi sull'elasticità sviluppati da De Saint-Venant, che individuò un insieme di ipotesi semplificative capaci di rendere trattabile il problema elastico tridimensionale mantenendo validità ingegneristica. Il modello così definito prende il nome di *solido di De Saint-Venant*.

#figrid(
  [
    Il solido è definito dalle seguenti ipotesi fondamentali:
    - #ipotesi[materiale lineare elastico, omogeneo e isotropo]\;
    - geometria cilindrica retta a sezione trasversale costante, con dimensioni della sezione molto minori rispetto alla lunghezza del cilindro;
    - solido libero ed equilibrato sotto il sistema di carichi esterni;
    - #ipotesi[forze di volume nulle e forze di superficie applicate esclusivamente sulle basi], con superficie laterale scarica.
  ],
  [
    #include "../../figs/sollecitazioni-semplici-e-solido-di-de-saint-venant/sollecitazioni-semplici-e-solido-di-de-saint-venant-fig05.typ" /* figura materiale-c6-p3-02, pagina 12: Tenere solo il cilindro inferiore del ritaglio (scartare il cilindro superiore duplicato); */
  ],
)

Allineando l'asse longitudinale del cilindro all'asse $x$ e disponendo la sezione trasversale nel piano $y$-$z$, l'assenza di carichi sulla superficie laterale del solido implica che le componenti di tensione nel piano trasversale siano nulle:
$ sigma_(y y) = 0, quad sigma_(z z) = 0, quad tau_(y z) = tau_(z y) = 0 $
Sulla generica sezione trasversale del solido di De Saint-Venant agiscono pertanto unicamente tre componenti di tensione: la tensione normale $sigma_(x x)$ e le due tensioni tangenziali $tau_(x y)$ e $tau_(x z)$.

In virtù di tali ipotesi (forze di volume nulle e $sigma_(y y) = sigma_(z z) = tau_(y z) = 0$), le equazioni indefinite di equilibrio del continuo e le leggi costitutive di Hooke si semplificano notevolmente:
- *equazioni indefinite di equilibrio*:
  $ (partial sigma_(x x)) / (partial x) + (partial tau_(x y)) / (partial y) + (partial tau_(x z)) / (partial z) = 0, quad (partial tau_(x y)) / (partial x) = 0, quad (partial tau_(x z)) / (partial x) = 0 $
  le tensioni tangenziali $tau_(x y)$ e $tau_(x z)$ risultano indipendenti dalla coordinata assiale $x$ e la tensione normale $sigma_(x x)$ varia al più linearmente con $x$;
- *leggi costitutive (Hooke)*:
  $ epsilon_(x x) = sigma_(x x) / E, quad epsilon_(y y) = epsilon_(z z) = - nu / E sigma_(x x), quad gamma_(x y) = tau_(x y) / G, quad gamma_(x z) = tau_(x z) / G, quad gamma_(y z) = 0 $

=== Metodo inverso e principio di De Saint-Venant

Per determinare lo stato di tensione e di deformazione associato a ciascuna sollecitazione semplice, De Saint-Venant evita la risoluzione diretta delle equazioni differenziali dell'elasticità con condizioni al contorno puntuali sulle basi e ricorre al *metodo inverso* (o _semi-inverso_).

_Integrazione (non presente nelle slide):_ nel metodo inverso si ipotizza a priori una forma plausibile del campo di tensione (assumendo $sigma_(y y) = sigma_(z z) = tau_(y z) = 0$) o del campo di spostamento, lasciando indeterminate alcune costanti o funzioni; si impongono poi le equazioni indefinite di equilibrio, il legame costitutivo elastico lineare e le condizioni di congruenza, e si determinano infine le incognite residue mediante le relazioni di equivalenza sulle basi. La generalità della soluzione ottenuta è garantita dal *principio di De Saint-Venant*: due sistemi di carichi applicati sulle basi che siano staticamente equivalenti (stessa risultante $bold(R)$ e stesso momento risultante $bold(M)$) producono il medesimo stato di tensione e deformazione a una distanza dalle basi confrontabile con la dimensione caratteristica della sezione trasversale.

#nota-attenzione(titolo: "Attenzione — Validità della soluzione vicino alle basi")[
  La soluzione di De Saint-Venant non dipende dalla distribuzione puntuale dei carichi sulle basi solo lontano da esse. In prossimità delle sezioni estreme, dei vincoli o di carichi concentrati si manifestano effetti locali che alterano il campo di tensione rispetto alle formule delle sollecitazioni semplici.
]

== Relazioni di equivalenza tra caratteristiche di sollecitazione e tensioni

Su ogni sezione trasversale di area $A$ del solido di De Saint-Venant, le tre componenti di tensione $sigma_(x x)$, $tau_(x y)$ e $tau_(x z)$ devono risultare staticamente equivalenti alle sei caratteristiche di sollecitazione interne. Proiettando le equazioni integrali di equilibrio lungo gli assi della terna destra $(x, y, z)$, ciascuna caratteristica risulta generata dalle sole componenti dotate di proiezione o di braccio opportuno:
- lo *sforzo normale* $N$ e i *momenti flettenti* $M_(f y)$ e $M_(f z)$ sono generati unicamente dalla tensione normale $sigma_(x x)$, rispettivamente per integrazione diretta sulla sezione e tramite i bracci $z$ (intorno all'asse $y$) e $y$ (intorno all'asse $z$, con segno negativo per la regola della mano destra);
- gli *sforzi di taglio* $T_y$ e $T_z$ sono generati rispettivamente dalle componenti tangenziali $tau_(x y)$ e $tau_(x z)$ agenti nella stessa direzione;
- il *momento torcente* $M_t$ è generato congiuntamente dalle tensioni tangenziali $tau_(x z)$ (con braccio $y$) e $tau_(x y)$ (con braccio $z$ e contributo negativo intorno a $x$).

Raccogliendo le sei condizioni integrali in forma compatta, le *relazioni di equivalenza* tra caratteristiche di sollecitazione e componenti di tensione sono:
$
  N &= integral_A sigma_(x x) dif A, & quad M_t &= integral_A (tau_(x z) y - tau_(x y) z) dif A \
  T_y &= integral_A tau_(x y) dif A, & quad M_(f y) &= integral_A sigma_(x x) z dif A \
  T_z &= integral_A tau_(x z) dif A, & quad M_(f z) &= - integral_A sigma_(x x) y dif A
$
Queste sei equazioni stabiliscono il legame statico fondamentale tra la meccanica della trave (espressa in termini di caratteristiche di sollecitazione) e lo stato di tensione puntuale nel continuo.

#nota[
  Le relazioni di equivalenza impongono soltanto condizioni integrali sulla sezione e non bastano da sole a determinare la distribuzione puntuale di $sigma_(x x)$, $tau_(x y)$ e $tau_(x z)$: per ricavarla occorre affiancare a esse il legame costitutivo elastico e le condizioni di congruenza tramite il metodo inverso, risolvendo separatamente le singole sollecitazioni semplici e applicando poi la sovrapposizione degli effetti.
]

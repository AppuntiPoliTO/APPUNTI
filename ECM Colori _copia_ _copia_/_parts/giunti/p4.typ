#import "../../figs/comuni/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, mappa-decisionale, circ, varphi, varepsilon, fit-box

== Giunti articolati, di sicurezza e riepilogo

I *giunti articolati* collegano due alberi tramite un *cinematismo* di *componenti rigidi* (non elastici) accoppiati cinematicamente tra loro, consentendo spostamenti *paralleli* (trasversali), *angolari*, *assiali* o *combinati* di ampia entità anche durante il funzionamento. In base alla legge di trasmissione del moto si distinguono in:
- *Non omocinetici:* la velocità angolare uscente fluttua periodicamente rispetto a quella entrante durante il giro (es. *Cardano semplice*).
- *Omocinetici:* assicurano istante per istante la stessa velocità angolare ai due alberi ($Omega_2 = Omega_1$, es. *doppio Cardano* fasato, *Rzeppa*, *Weiss*, *tripode*).

=== Giunto di Oldham

#grid(
  columns: (0.95fr, 1.05fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Il *giunto di Oldham* trasmette il moto tra *assi paralleli non coincidenti* (eccentricità $e$). È formato da due mozzi dotati di guide prismatiche diametrali ortogonali e da un *disco centrale rigido* (giallo in sezione) che porta sulle due facce opposte due risalti prismatici a $90 degree$ (uno impegnato nella guida verticale posteriore e uno nella guida orizzontale anteriore).
  ],
  [
    #fig-safe(include "../../figs/giunti/ecm-c12-p4-02.typ", max-h: 4.8cm)
  ],
)

#v(0.4em)

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Lo scorrimento nelle guide ortogonali rende il giunto *autoadattativo* ai disallineamenti radiali in esercizio senza sovraccaricare i cuscinetti di supporto. Benché l'architettura a tre elementi ricordi lo *Steckflex*, la funzione è profondamente diversa: qui il disco centrale è *rigido*, consente ampi disassamenti e _non_ introduce smorzamento intenzionale. Tuttavia, lo spostamento del disco crea un'*eccentricità* $e$ che genera *forze centrifughe* e una *risposta dinamica allo squilibrio* con precessioni e vibrazioni sui supporti: per questo il giunto di Oldham _non può essere impiegato per alte velocità di rotazione_.
  ],
  [
    #fig-safe(include "../../figs/giunti/giunti-fig02.typ", max-h: 6cm)
  ],
)

=== Giunto di Cardano (o di Hooke)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Il *giunto di Cardano* (o *di Hooke*) è un *quadrilatero articolato spaziale* che collega *due alberi con assi concorrenti* inclinati di un angolo $beta$, anche variabile in esercizio. Due *forcelle* (motrice e condotta, in acciaio stampato per mantenere rigide e allineate le sedi) si articolano su una *crociera* tramite *bronzine* o *cuscinetti a rullini*.
  ],
  [
    #fig-safe(include "../../figs/giunti/giunti-fig03.typ", max-h: 4.4cm)
  ],
)

Con forcelle standard l'angolo di lavoro non supera $beta approx 35 degree$ in uso continuativo ($45 degree$ per brevi transitori).

#v(0.3em)

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    *Cinematica e non omocineticità.* Il giunto cardanico semplice _non è omocinetico_. Con riferimento allo schema a fianco (assi ortogonali $y$ e $z$ della crociera, inclinazione $beta$), dette $Omega_1$ e $Omega_2$ le velocità angolari dei due alberi e $theta_1$ la rotazione dell'albero $1$ attorno a $y$ rispetto alla posizione di zero (braccio forcella $1$ orizzontale), il rapporto di trasmissione istantaneo vale:

    $ frac(Omega_2, Omega_1) = frac(cos beta, 1 - sin^2 beta dot sin^2 theta_1) $
  ],
  [
    #fig-safe(include "../../figs/giunti/ecm-c12-p4-03.typ", max-h: 5cm)
  ],
)

Trascurando le perdite per attrito ($M_1 dot Omega_1 = M_2 dot Omega_2$), il momento torcente sull'albero condotto risulta:

$ M_2 = M_1 dot frac(Omega_1, Omega_2) = M_1 dot frac(1 - sin^2 beta dot sin^2 theta_1, cos beta) $

Anche a $M_1$ e $Omega_1$ costanti, sia $Omega_2$ sia $M_2$ oscillano periodicamente due volte per giro, inducendo vibrazioni torsionali crescenti con $beta$.

#v(0.4em)

*Doppio giunto cardanico e variante telescopica.* Collegando in serie *due giunti cardanici* tramite un albero intermedio con forcelle opportunamente fasate, le fluttuazioni dei due giunti si compensano reciprocamente e il sistema diventa *omocinetico* purché gli assi siano *complanari* con $beta_2 = plus.minus beta_1$ (*configurazioni a Z* e *a W*).

#grid(
  columns: (0.60fr, 1.40fr),
  column-gutter: 0.8em,
  align: (center + horizon, center + horizon),
  [
    #fig-safe(include "../../figs/giunti/giunti-fig04.typ", max-h: 7.2cm)
  ],
  [
    #fig-safe(include "../../figs/giunti/giunti-fig05.typ", max-h: 7.2cm)
  ],
)

#v(0.4em)

#grid(
  columns: (0.95fr, 1.05fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Mentre il *doppio giunto cardanico* classico ha lunghezza fissa, inserendo sull'albero intermedio un accoppiamento scanalato *telescopico* si ottiene l'*albero cardanico*, capace di agevolare il montaggio e compensare errori assiali, *dilatazioni termiche* e variazioni di distanza in esercizio (es. tra trattore e macchine operatrici agricole su terreni irregolari, oltre a impieghi industriali su nastri trasportatori e frese).
  ],
  [
    #fig-safe(include "../../figs/giunti/giunti-fig06.typ", max-h: 4.4cm)
  ],
)

#v(0.4em)



*Calcolo delle forze e verifiche strutturali.* Nella posizione di riferimento $theta_1 = 0$ (forcella $1$ orizzontale, forcella $2$ verticale), detta $h$ la distanza tra i centri dei vincoli della crociera, l'equilibrio alla rotazione della forcella $1$ fornisce $M_1 = F_1 dot h$ e l'equilibrio della crociera impone $P dot h = F_1 dot h$, da cui $P = F_1 = M_1 \/ h$.

#grid(
  columns: (0.8fr, 0.98fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Scomponendo $P$ secondo l'angolo $beta$ tra gli assi $1$ e $2$, si ottengono la componente tangenziale $F_2 = P dot cos beta$ (che genera $M_2 = F_2 dot h = P dot h dot cos beta$ sulla forcella $2$) e la componente assiale di compensazione $Q = P dot sin beta$. Le *forze agenti sui bracci delle forcelle e sulla crociera* sono quindi:

    $ F_1 = frac(M_1, h) , quad F_2 = frac(M_1, h) cos beta , quad Q = frac(M_1, h) sin beta $
  ],
  [
    #fig-safe(include "../../figs/giunti/ecm-c12-p4-06.typ", max-h: 5.2cm)
  ],
)

Fissate le dimensioni (la crociera è l'elemento più critico e può fungere da fusibile meccanico), occorre verificare:
- la *rigidezza flessionale* dei bracci delle forcelle (per mantenere allineate le sedi dei vincoli);
- la *resistenza a fatica* (e statica) dei bracci delle forcelle e dei perni della crociera;
- la *resistenza e durata a fatica* delle bronzine o dei cuscinetti a rullini.

#v(0.2em)

#nota-esame(titolo: [Da ricordare per l'esame — forze nel Cardano e convenzione di])[
  $theta_1$:
  - *Azioni sui vincoli e verifiche:* memorizzare le tre espressioni $F_1 = M_1 \/ h$, $F_2 = (M_1 \/ h) cos beta$, $Q = (M_1 \/ h) sin beta$ (forza di compensazione) e le tre verifiche sopra elencate (rigidezza forcelle, fatica forcelle/crociera, durata bronzine/rullini).
  - *Chiarimento sulla convenzione di* $theta_1 = 0$: la legge cinematica fornisce $M_2 = M_1 \/ cos beta$ per $theta_1 = 0$, mentre lo schema statico dà $M_2 = M_1 cos beta$. Le due trattazioni adottano semplicemente posizioni di zero sfasate di $90 degree$: lungo il giro completo $M_2$ oscilla infatti tra $M_1 cos beta$ e $M_1 \/ cos beta$ (così come $Omega_2 \/ Omega_1$ oscilla tra $cos beta$ e $1 \/ cos beta$).
]

=== Giunto omocinetico Rzeppa

Il *giunto Rzeppa* è un giunto sferico *omocinetico* compatto, formato da:
- una *campana* esterna con cavità sferica provvista di piste ad asse circolare eccentriche rispetto alla superficie sferica;
- un *anello (nucleo) interno* sferico con analoghe piste eccentriche;
- *sfere d'acciaio* che trasmettono la coppia;
- una *gabbia* che trattiene le sfere sul *piano omocinetico* (piano bisettore degli assi dei due alberi), assicurando l'omocineticità;
- una *cuffia conica in gomma* che protegge il giunto e trattiene il grasso lubrificante.

#v(0.4em)

#grid(
  columns: (1.02fr, 0.98fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    *Principio duale rispetto al cuscinetto volvente.* Le piste sono ricavate *longitudinalmente* anziché circonferenzialmente: in direzione assiale le sfere scorrono consentendo l'inclinazione relativa $alpha$ tra gli alberi (indicata con $beta$ nell'analisi delle sollecitazioni), mentre in direzione circonferenziale i fianchi delle piste le bloccano lateralmente trasmettendo la coppia per contatto hertziano. Nonostante la funzione opposta, le modalità di cedimento a *fatica da contatto* delle piste e dei corpi volventi sono analoghe a quelle dei cuscinetti.
  ],
  [
    #fig-safe(include "../../figs/giunti/ecm-c12-p4-08.typ", max-h: 5.2cm)
  ],
)

#v(0.3em)

Le piste possono avere sezione *circolare*, *ellittica* o ad *arco gotico* (cuspide centrale): come illustrato nello schema seguente, i profili ellittico e ad arco gotico realizzano *quattro punti di contatto* caricando una retta d'azione o quella opposta a seconda del verso del moto.

#v(0.2em)

#grid(
  columns: (1.25fr, 0.75fr),
  column-gutter: 1em,
  align: (center + horizon, center + horizon),
  [#fig-safe(include "../../figs/giunti/giunti-fig07.typ", max-h: 5.2cm)],
  [#image("../../images/giunti/ecm-c12-p4-rzeppa-3d.jpg", width: 50%)],
)

*Verifica del momento trasmissibile.* La verifica a fatica è *più complessa* di quella dei cuscinetti perché il moto delle sfere _non è di puro rotolamento_, ma presenta anche strisciamento. Assumendo che _tutte le sfere partecipino_ alla trasmissione, il momento trasmissibile vale:

$ M = z dot k dot d^2 dot R_m $

dove $z$ è il numero di sfere, $d$ è il diametro della sfera, $k$ è il coefficiente delle formule di Hertz legato alla pressione ammissibile e alla geometria del contatto (cosicché $k dot d^2$ rappresenta la forza di contatto hertziana sulla singola sfera) e $R_m$ è la posizione radiale (braccio medio) dei centri delle sfere.

#v(0.3em)

#grid(
  columns: (1.02fr, 0.98fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    *Sollecitazioni sugli alberi.* Essendo omocinetico, i momenti entrante e uscente hanno pari modulo ($M_1 = M_2 = M$), ma sono inclinati dell'angolo $beta$. Per l'equilibrio vettoriale nasce un *momento di compensazione* $M_Q$:

    $ M_Q = 2 dot M dot sin(beta / 2) $
  ],
  [
    #fig-safe(include "../../figs/giunti/ecm-c12-p4-09.typ", max-h: 4.8cm)
  ],
)

#block(breakable: false)[
  Tale carico accessorio $M_Q$ sollecita a flessione _anche il giunto stesso_ oltre agli alberi e ai relativi supporti: decomponendolo perpendicolarmente ai due assi ($2 overline(M) dot cos(beta \/ 2) = M_Q$), si ottengono due *momenti flettenti* di pari entità:

  $ overline(M) = M dot tan(beta / 2) $

  #v(0.3em)

  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1.2em,
    align: (center + horizon, center + horizon),
    [
      #fig-safe(include "../../figs/giunti/ecm-c12-p4-10.typ", max-h: 4.2cm)
    ],
    [
      #fig-safe(include "../../figs/giunti/ecm-c12-p4-11.typ", max-h: 4.2cm)
    ],
  )
]

#v(0.4em)

*Applicazioni:* compatto e adatto a elevati angoli di lavoro, è impiegato tipicamente nei *semiassi* degli autoveicoli a trazione anteriore (lato *mozzo ruota* sterzante e spesso lato *differenziale*) per assecondare sterzata ed escursione delle sospensioni.

=== Giunto a tripode

#grid(
  columns: (0.95fr, 1.05fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Il *giunto a tripode* è una soluzione omocinetica *più economica e compatta* rispetto alla campana semisferica dello Rzeppa, impiegata per *angoli di lavoro più piccoli* tra gli assi. *Tre perni* solidali all'albero motore (mozzo scanalato trattenuto da un anello _Seeger_), disposti simmetricamente a $120 degree$, sostengono *rulli sferici* montati su cuscinetti a rullini che scorrono entro *tre scanalature cilindriche longitudinali* nella campana dell'albero condotto.
  ],
  [
    #fig-safe(include "../../figs/giunti/ecm-c12-p4-13.typ", max-h: 5.2cm)
  ],
)

#v(0.4em)

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    La rotazione dei rulli attorno ai tre assi a $120 degree$ consente l'inclinazione angolare relativa, mentre il loro scorrimento longitudinale lungo le piste permette anche moderati spostamenti assiali, riducendo l'ingombro radiale rispetto allo Rzeppa. È impiegato tipicamente in uscita dal *differenziale* automobilistico: l'insieme è protetto da una *cuffia elastomerica* di tenuta del lubrificante (olio del cambio/grasso), la cui manutenzione richiede la rimozione del semiasse e dell'anello _Seeger_ di ritegno del tripode.
  ],
  [
    #fig-safe(image("../../images/giunti/ecm-c12-p4-14.jpg"), max-h: 4.0cm)
  ],
)

#v(0.2em)

#nota[
  *Esempio svolto della traccia A–E (giunto a tripode):*
  - *A) Tipologia:* giunto di collegamento tra alberi.
  - *B) Tipo:* giunto articolato omocinetico a tripode.
  - *C) Funzione:* collegare due alberi consentendo inclinazioni angolari relative e moderati spostamenti assiali in esercizio con pari velocità angolare ($Omega_2 = Omega_1$).
  - *D) Meccanismo di funzionamento:* tre rulli sferici su cuscinetti a rullini, solidali a un albero tramite tre perni a $120 degree$, ruotano attorno ai propri assi e scorrono entro tre scanalature cilindriche longitudinali nella campana dell'altro albero.
  - *E) Particolarità costruttive:* più economico e compatto dello Rzeppa per angoli minori; mozzo scanalato con anello _Seeger_ e cuffia elastomerica di protezione e tenuta del lubrificante.
]

=== Giunti di sicurezza

#grid(
  columns: (0.98fr, 1.02fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Il *giunto di sicurezza* (limitatore di coppia) impedisce la trasmissione di coppie superiori a un valore di taratura prefissato. Lo schema tipico ricalca una *frizione multidisco*: una *campana a profilo scanalato interno* (gialla in sezione) ospita dischi sottili a dentatura esterna, alternati a dischi a dentatura interna montati su un *albero scanalato* (verde). Una *molla* precaricata da una *ghiera filettata* spinge uno *spingidisco* che compatta il pacco dischi.
  ],
  [
    #fig-safe(include "../../figs/giunti/ecm-c12-p4-15.typ", max-h: 5.4cm)
  ],
)

In esercizio normale la coppia si trasmette *per attrito* attraverso tutte le interfacce anulari tra i dischi. Superata la coppia limite, i dischi *slittano* vincendo l'azione della molla e disaccoppiando i due alberi; al rientro del carico nei limiti ammissibili, la molla richiude automaticamente il collegamento. La coppia di taratura si regola a macchina ferma tramite la *ghiera di precarico* (esistono diverse varianti per tipologia e disposizione della molla).

#v(0.2em)

#nota[
  *Natura ibrida e criticità termica:* tarato a macchina ferma e privo di comando esterno volontario (quindi *giunto*), si apre e richiude in moto sotto sovraccarico (avvicinandosi agli *innesti di sicurezza*). Durante lo slittamento l'attrito genera intensa *dissipazione termica* e usura, con rischio di *deformazioni termiche* degli elementi e *riduzione della resistenza* del materiale: richiede quindi elevata capacità termica e deve intervenire _solo_ in eventi eccezionali e rari (negli *innesti*, azionati frequentemente, occorrono invece apposite vie di fuga per smaltire il calore).
]

=== Riepilogo delle diverse tipologie di giunti

I giunti collegano due alberi per *trasmettere potenza* ($P = M dot Omega$) e si suddividono in quattro macro-classi:
- *Giunti rigidi:* solo per alberi _perfettamente_ allineati (manicotto, gusci, dischi/flange); forzamenti di montaggio generano sovrasollecitazioni dannose. Protezione affidata a un elemento sacrificale.
- *Giunti elastici metallici:* nastri o pacchi di lamine (*Bibby* torsionalmente elastico, *Arpex* torsionalmente rigido con elasticità flessionale). Compensano piccoli disallineamenti in esercizio (ma _non_ sono adatti a disposizioni stabilmente angolate o non allineate), sopportano alte temperature, richiedono lubrificazione e offrono smorzamento minore.
- *Giunti elastici ad elastomeri:* elementi polimerici (*Norton*, *Steckflex*, *Periflex*). Elevato smorzamento interno, nessuna lubrificazione, limiti termici inferiori e caratterizzazione sperimentale. In tutti i giunti elastici occorre considerare sovraccarichi nei transitori e *instabilità dinamica da smorzamento rotante*: a differenza della *velocità critica* di risonanza (attraversabile rapidamente verso il campo supercritico), la *velocità limite di instabilità dinamica non deve mai essere raggiunta*, poiché oltre essa il moto a spirale divergente si manifesta sempre.
- *Giunti articolati:* spostamenti assiali, radiali o angolari di ampia entità tramite *cinematismo rigido*; si distinguono in *non omocinetici* (*Cardano semplice*) e *omocinetici* (*doppio Cardano* con $beta_2 = plus.minus beta_1$, *Rzeppa*, *tripode*).
- *Giunti di sicurezza:* limitano la coppia massima tramite attrito e precarico elastico tarabile, aprendosi e richiudendosi autonomamente senza comando esterno.

Questo quadro d'insieme funge da riferimento diretto sia per l'eventuale domanda aperta di classificazione generale dei giunti, sia per inquadrare rapidamente i punti *A–C* della traccia costruttiva davanti a un disegno in sezione.

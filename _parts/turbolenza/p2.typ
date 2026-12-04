#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Determinismo e sensibilità alle condizioni iniziali

Un sistema fisico o matematico si dice *deterministico* quando alle sue equazioni di governo, corredate dalle condizioni iniziali e al contorno, corrisponde una e una sola soluzione. Le equazioni di Navier-Stokes appartengono a questa categoria: fissati i dati di ingresso e il dominio, l'evoluzione del campo di moto è univocamente determinata dalle leggi della meccanica. Per circa due secoli il determinismo ha rappresentato il paradigma dominante della fisica classica, espresso nella celebre formulazione di Laplace: note esattamente le condizioni iniziali di un sistema e le leggi che ne governano la dinamica, sarebbe possibile calcolarne in modo esatto tanto l'evoluzione futura quanto lo stato passato.

Questo paradigma è entrato in crisi nel corso del Novecento per due ragioni distinte:
- la meccanica quantistica, che ha rivelato come alla scala microscopica il comportamento della materia sia intrinsecamente statistico e non deterministico;
- la scoperta dei *sistemi deterministici caotici*, sistemi governati da equazioni perfettamente deterministiche ma patologicamente sensibili alle condizioni iniziali e al contorno.

Sebbene questa sensibilità estrema fosse già stata intuita da Poincaré all'inizio del Novecento, il suo studio sistematico si è affermato alla fine degli anni Sessanta grazie ai lavori del meteorologo statunitense Edward Lorenz. In tali sistemi una variazione arbitrariamente piccola nelle condizioni iniziali porta, dopo un certo intervallo di tempo, a un'evoluzione completamente diversa e imprevedibile rispetto a quella originaria.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Un esempio elementare è fornito da un tavolo da biliardo ideale privo di attrito, governato unicamente dal secondo principio di Newton ($arrow(F) = m arrow(a)$) e da leggi di urto elastiche esatte. Il sistema è integralmente deterministico: ripetendo la simulazione numerica a partire dalle stesse condizioni iniziali si ottiene sempre la medesima traiettoria della pallina bianca. Tuttavia, in un tavolo contenente circa un centinaio di palline, è sufficiente spostare di una frazione minima una singola pallina in un angolo (lasciando immutato il colpo iniziale) affinché, dopo una sequenza iniziale identica, una collisione mancata faccia divergere radicalmente le due traiettorie.
  ],
  [
    #fig-safe(include "../../figs/meccanica_dei_fluidi-c10-p2-01.typ") /* figura meccanica_dei_fluidi-c10-p2-01: 1. Scopo: mostrare la sensibilità alle condizioni iniziali in un sistema puramente determi */
  ],
)

Se la perturbazione iniziale viene resa ancora più piccola, la divergenza tra le due evoluzioni non scompare: si allunga soltanto il tempo di attesa prima che le due traiettorie si biforchino. Poiché in qualunque sistema reale è impossibile conoscere lo stato iniziale con precisione infinita, la caoticità e l'imprevedibilità del sistema possono essere indotte anche dalla sola inevitabile incertezza sulle condizioni iniziali.

== Il sistema di Lorenz, lo spazio delle fasi e l'attrattore strano

Questo fenomeno fu messo in luce da Edward Lorenz nello studio dei moti convettivi in atmosfera. A partire dalle equazioni di Navier-Stokes (includendo le variazioni di densità che guidano la convezione), Lorenz operò opportune medie spaziali riducendo il problema a un sistema semplificato di tre equazioni differenziali ordinarie nel solo tempo per tre variabili di stato $x(t)$, $y(t)$ e $z(t)$, che non rappresentano le coordinate dello spazio fisico ma descrivono sinteticamente lo stato meteorologico del sistema idealizzato (concettualmente associate alla velocità del vento, all'umidità e alla temperatura). Nel sistema compaiono inoltre tre parametri caratteristici $a$, $b$ e $c$, analoghi ai parametri fisici quali densità e viscosità.

Nonostante la sua estrema semplicità rispetto alle equazioni di Navier-Stokes complete, integrando numericamente il sistema Lorenz osservò soluzioni temporali $x(t)$, $y(t)$ e $z(t)$ dall'andamento irregolare e non periodico. Nel corso di una simulazione lunga, re-inizializzando il calcolo a un istante intermedio con valori troncati a un minor numero di cifre decimali, Lorenz constatò che la nuova soluzione rimaneva inizialmente vicina a quella originaria ma ben presto se ne discostava completamente, evolvendo in modo del tutto distinto.

Per analizzare la struttura geometrica di questa dinamica si introduce lo *spazio delle fasi*: uno spazio astratto avente per assi le variabili fisiche di stato $(x, y, z)$ del sistema. A ogni istante la soluzione definisce un punto in tale spazio, e l'evoluzione temporale del sistema è rappresentata da una traiettoria continua.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Consideriamo due realizzazioni inizializzate in due punti vicinissimi dello spazio delle fasi: per un certo intervallo di tempo le due traiettorie procedono affiancate, compiendo le stesse evoluzioni, finché divergono bruscamente e finiscono in regioni opposte dello spazio (fenomeno reso celebre come *effetto farfalla*). Se tuttavia si conserva la traccia delle traiettorie su tempi lunghi, oppure si lascia evolvere simultaneamente un grande insieme di condizioni iniziali disperse, si osserva che il sistema non esplora l'intero spazio $(x, y, z)$, ma viene attratto verso una porzione limitata a forma di doppia ala di farfalla, detta *attrattore strano*.
  ],
  [
    #fig-safe(include "../../figs/meccanica_dei_fluidi-c10-p2-02.typ") /* figura meccanica_dei_fluidi-c10-p2-02: 1. Scopo: rappresentare lo spazio delle fasi (x, y, z) del sistema di Lorenz con l'attratt */
  ],
)

L'attrattore strano mostra in forma geometrica il legame tra medie temporali e medie d'insieme introdotto in precedenza: lo stesso oggetto nello spazio delle fasi può essere costruito sia seguendo una singola realizzazione per un tempo molto lungo (media temporale), sia osservando simultaneamente l'evoluzione di migliaia di realizzazioni indipendenti (media d'insieme).

#nota[
  *Vincolo di causalità nell'attrattore strano.* Poiché il sistema è puramente deterministico, lo stato all'istante successivo è univocamente determinato dallo stato presente. Di conseguenza le traiettorie nello spazio delle fasi *non possono mai incrociarsi*: se due traiettorie occupassero esattamente lo stesso punto, coinciderebbero per ogni istante successivo. Gli stati possibili sull'attrattore sono quindi infiniti ma confinati in un volume finito, molto più ristretto dell'intero spazio delle fasi.
]

== Prevedibilità statistica e analogia meccanica

Sebbene la singola traiettoria nello spazio delle fasi sia imprevedibile oltre un certo tempo, il sistema caotico conserva una piena *prevedibilità statistica*. Fissiamo nello spazio delle fasi un piccolo volume di controllo $Delta V$, che identifica una determinata configurazione di stato (nell'esempio meteorologico, una specifica combinazione di temperatura, umidità e vento), e misuriamo la frazione di tempo che il sistema trascorre all'interno di $Delta V$ al crescere del tempo totale di osservazione $T$.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Osservando l'evoluzione su tempi sufficientemente lunghi, la percentuale di tempo trascorsa in $Delta V$ si stabilizza verso un valore limite costante. Ripetendo l'integrazione a partire da condizioni iniziali completamente diverse, le singole storie temporali non mostrano alcuna somiglianza, ma la frazione di tempo accumulata all'interno di $Delta V$ converge esattamente allo stesso valore asintotico. Lo stesso comportamento si osserva scegliendo qualunque altro sottovolume dello spazio delle fasi.
  ],
  [
    #fig-safe(include "../../figs/meccanica_dei_fluidi-c10-p2-03.typ") /* figura meccanica_dei_fluidi-c10-p2-03: 1. Scopo: illustrare la convergenza statistica di lungo periodo nel sistema di Lorenz most */
  ],
)

Questo risultato concilia due aspetti solo apparentemente contraddittori: l'*imprevedibilità delle condizioni istantanee* (il meteo a una data precisa) e la *prevedibilità delle statistiche di lungo periodo* (il clima, finché i parametri complessivi del sistema restano stazionari). Non è possibile predire in quale stato si troverà il sistema a un dato istante futuro, ma è possibile stabilire con precisione quale percentuale di tempo esso trascorrerà in ciascuna regione dello spazio delle fasi.

=== La ruota ad acqua di Lorenz

Per verificare come un comportamento caotico identico a quello del sistema di Lorenz possa emergere anche da un dispositivo meccanico elementare, consideriamo una *ruota ad acqua*. La ruota è dotata lungo la circonferenza di una serie di imbuti forati sul fondo, alimentati dall'alto da un getto d'acqua continuo. Mentre gli imbuti che transitano sotto la fontana si riempiono, tutti gli imbuti si svuotano attraverso il foro inferiore con una velocità di efflusso dipendente dal battente idrico $h$ secondo la legge torricelliana $v prop sqrt(2 g h)$.

Anche se il getto alimenta la ruota simmetricamente sulla verticale del perno, il sistema perde ben presto equilibrio e inizia a ruotare in senso orario o antiorario; con l'evolvere del riempimento e dello svuotamento degli imbuti, la velocità di rotazione varia e il verso si inverte in modo del tutto imprevedibile. Lo stato meccanico del sistema può essere descritto da sole tre variabili: le due coordinate $(x_G, y_G)$ del centro di massa della ruota nel piano verticale (che può spostarsi all'interno del cerchio in base alla distribuzione dell'acqua negli imbuti) e la velocità angolare $omega$.

Rappresentando l'evoluzione del sistema nello spazio delle fasi $(x_G, y_G, omega)$, la traiettoria disegna esattamente lo stesso attrattore a farfalla del sistema di Lorenz. Anche in questo caso, due ruote inizializzate con una minima differenza evolvono inizialmente in modo identico e poi divergono completamente, ruotando in versi opposti. Tuttavia, raccogliendo i valori assunti dalla velocità angolare $omega$ (positivi e negativi) in un istogramma di frequenza, dopo una fase transitoria dipendente dallo stato iniziale la distribuzione statistica raggiunge una forma stazionaria perfettamente identica per qualunque scelta delle condizioni iniziali.

#fig-safe(include "../../figs/meccanica_dei_fluidi-c10-p2-04.typ", caption: [Schema della ruota ad acqua di Lorenz con coordinate del centro di massa $(x_G, y_G)$ e velocità angolare $omega$ (a sinistra) e istogramma stazionario della velocità angolare indipendente dalle condizioni iniziali (a destra).]) /* figura meccanica_dei_fluidi-c10-p2-04: 1. Scopo: illustrare la ruota ad acqua di Lorenz come sistema meccanico semplice con dinam */

=== Diffusione del caos e orizzonte di prevedibilità

I sistemi dotati di dinamica caotica sono molto più diffusi di quelli non caotici: il caos compare nei sistemi meccanici, nei circuiti elettrici, nei flussi fluidi e persino nei sistemi socio-economici. In ognuno di questi casi è possibile effettuare previsioni deterministiche soltanto per un *orizzonte temporale limitato*. Oltre tale intervallo, l'inevitabile imprecisione delle condizioni iniziali — aggravata nelle simulazioni numeriche dagli errori di approssimazione introdotti dalla discretizzazione delle equazioni continue — viene amplificata fino a far divergere completamente la soluzione calcolata da quella reale.

L'esempio tipico è costituito dalle previsioni meteorologiche, la cui affidabilità deterministica si arresta intorno a un orizzonte di circa $7$ giorni. Oltre tale limite la previsione puntuale perde significato, ma resta pienamente valida la descrizione statistica del sistema.

== Equazioni di Navier-Stokes mediate alla Reynolds

Torniamo ora al problema fluidodinamico. Poiché i flussi turbolenti sono sistemi caotici retti dalle equazioni di Navier-Stokes, rinunciamo a calcolare il campo istantaneo imprevedibile e ricaviamo le equazioni che governano l'evoluzione del *campo medio*, applicando la scomposizione di Reynolds e l'operatore di media introdotti nella parte precedente.

Consideriamo un fluido newtoniano incomprimibile ($rho = "cost"$) in assenza di forze di volume (o con il potenziale gravitazionale inglobato nella pressione). Le equazioni di continuità e di bilancio della quantità di moto istantanee si scrivono:

$
(partial u_j) / (partial x_j) &= 0 \
rho (partial u_i) / (partial t) + rho u_j (partial u_i) / (partial x_j) &= - (partial p) / (partial x_i) + (partial tau_(i j)) / (partial x_j)
$

dove il tensore degli sforzi viscosi è legato linearmente al tensore velocità di deformazione $D_(i j)$ dalla legge costitutiva newtoniana:

$
tau_(i j) = 2 mu D_(i j) = mu ( (partial u_i) / (partial x_j) + (partial u_j) / (partial x_i) )
$

Prima di mediare l'equazione della quantità di moto, riscriviamo il termine convettivo in *forma conservativa* sfruttando la regola di derivazione del prodotto e l'equazione di continuità:

$
u_j (partial u_i) / (partial x_j) = partial / (partial x_j) (u_i u_j) - u_i underbrace((partial u_j) / (partial x_j), = 0) = partial / (partial x_j) (u_i u_j)
$

Sostituendo nell'equazione del moto otteniamo la forma conservativa di partenza:

$
rho (partial u_i) / (partial t) + rho partial / (partial x_j) (u_i u_j) = - (partial p) / (partial x_i) + (partial tau_(i j)) / (partial x_j)
$

Applichiamo ora la *scomposizione di Reynolds* a tutte le grandezze istantanee — velocità, pressione e tensore degli sforzi viscosi:

$
u_i = overline(u)_i + u'_i, quad p = overline(p) + p', quad tau_(i j) = overline(tau)_(i j) + tau'_(i j)
$

Poiché la legge costitutiva di un fluido newtoniano è lineare nei gradienti di velocità, la parte media e la parte fluttuante del tensore degli sforzi viscosi dipendono separatamente dal campo medio e dal campo fluttuante:

$
overline(tau)_(i j) &= 2 mu overline(D)_(i j) = mu ( (partial overline(u)_i) / (partial x_j) + (partial overline(u)_j) / (partial x_i) ) \
tau'_(i j) &= 2 mu D'_(i j) = mu ( (partial u'_i) / (partial x_j) + (partial u'_j) / (partial x_i) )
$

=== Equazione di continuità mediata

Sostituiamo la scomposizione $u_j = overline(u)_j + u'_j$ nell'equazione di continuità istantanea e applichiamo l'operatore di media, ricordando che esso commuta con gli operatori di derivazione spaziale e temporale:

$
overline((partial (overline(u)_j + u'_j)) / (partial x_j)) = (partial overline(u)_j) / (partial x_j) + (partial overline(u'_j)) / (partial x_j) = 0
$

Poiché la media della fluttuazione è identicamente nulla ($overline(u'_j) = 0$), si ricava immediatamente che la divergenza del campo di velocità medio è nulla:

$
(partial overline(u)_j) / (partial x_j) = 0
$

Sottraendo l'equazione mediata dall'equazione di continuità istantanea $(partial (overline(u)_j + u'_j)) \/ (partial x_j) = 0$, segue che anche la divergenza del campo fluttuante è identicamente nulla:

$
(partial u'_j) / (partial x_j) = 0
$

=== Equazione della quantità di moto mediata

Sostituiamo la scomposizione di Reynolds nell'equazione della quantità di moto in forma conservativa:

$
rho ( partial / (partial t) (overline(u)_i + u'_i) + partial / (partial x_j) [ (overline(u)_i + u'_i)(overline(u)_j + u'_j) ] ) = - partial / (partial x_i) (overline(p) + p') + partial / (partial x_j) (overline(tau)_(i j) + tau'_(i j))
$

Applichiamo l'operatore di media a entrambi i membri. Sfruttando la linearità della media, la commutatività con le derivate, il fatto che la media di ogni termine puramente fluttuante si annulla ($overline(u'_i) = 0$, $overline(p') = 0$, $overline(tau'_(i j)) = 0$) e la regola della media del prodotto $overline((overline(u)_i + u'_i)(overline(u)_j + u'_j)) = overline(u)_i overline(u)_j + overline(u'_i u'_j)$, otteniamo:

$
rho ( (partial overline(u)_i) / (partial t) + partial / (partial x_j) (overline(u)_i overline(u)_j) + partial / (partial x_j) (overline(u'_i u'_j)) ) = - (partial overline(p)) / (partial x_i) + (partial overline(tau)_(i j)) / (partial x_j)
$

Spostando il termine delle correlazioni turbolente a secondo membro e raccogliendolo sotto il segno di divergenza insieme agli sforzi viscosi medi, perveniamo alle *equazioni di Navier-Stokes mediate alla Reynolds* (*RANS*, _Reynolds-Averaged Navier-Stokes_):

$
rho ( (partial overline(u)_i) / (partial t) + partial / (partial x_j) (overline(u)_i overline(u)_j) ) = - (partial overline(p)) / (partial x_i) + partial / (partial x_j) (overline(tau)_(i j) - rho overline(u'_i u'_j))
$

_Nota: poiché il campo medio è a divergenza nulla ($(partial overline(u)_j) \/ (partial x_j) = 0$), per un fluido newtoniano a viscosità costante la divergenza degli sforzi viscosi medi si semplifica in $(partial overline(tau)_(i j)) \/ (partial x_j) = mu (partial^2 overline(u)_i) \/ (partial x_j^2)$._

== Il problema della chiusura e il tensore degli sforzi di Reynolds

Confrontiamo ora il numero di equazioni e il numero di incognite tra il problema istantaneo e quello mediato. Le equazioni di Navier-Stokes istantanee formavano un sistema matematicamente chiuso: $4$ equazioni (le $3$ componenti del bilancio di quantità di moto e l'equazione di continuità) per $4$ incognite scalari ($u_1$, $u_2$, $u_3$ e $p$).

Nel sistema mediato disponiamo ancora di $4$ equazioni (le $3$ componenti dell'equazione mediata della quantità di moto e l'equazione di continuità mediata), ma oltre alle $4$ incognite medie ($overline(u)_1$, $overline(u)_2$, $overline(u)_3$ e $overline(p)$) compare il tensore delle correlazioni tra le fluttuazioni di velocità:

$
overline(u'_i u'_j) = mat(
  overline(u'_1 u'_1), overline(u'_1 u'_2), overline(u'_1 u'_3);
  overline(u'_2 u'_1), overline(u'_2 u'_2), overline(u'_2 u'_3);
  overline(u'_3 u'_1), overline(u'_3 u'_2), overline(u'_3 u'_3)
)
$

Poiché $overline(u'_i u'_j) = overline(u'_j u'_i)$, tale matrice $3 times 3$ è *simmetrica* e contiene quindi $6$ componenti indipendenti: i $3$ elementi diagonali ($overline(u'_1 u'_1)$, $overline(u'_2 u'_2)$, $overline(u'_3 u'_3)$) e i $3$ elementi extradiagonali ($overline(u'_1 u'_2)$, $overline(u'_1 u'_3)$, $overline(u'_2 u'_3)$). Nel complesso il sistema mediato conta dunque $10$ incognite ($3$ componenti di velocità media, $1$ pressione media e $6$ correlazioni turbolente) a fronte di sole $4$ equazioni: il problema è matematicamente *indeterminato*. La ricerca di relazioni aggiuntive che esprimano le correlazioni incognite in funzione delle grandezze medie costituisce il *problema della chiusura della turbolenza*.

Prima di affrontare la chiusura, esaminiamo il significato fisico del termine $-rho overline(u'_i u'_j)$. Nell'equazione di bilancio della quantità di moto ogni termine che compare sotto il segno di divergenza $partial \/ partial x_j$ rappresenta fisicamente un *flusso di quantità di moto*. Nei moti laminari avevamo identificato due distinti meccanismi di trasporto:
- il *flusso convettivo*, associato al moto macroscopico dei volumi di fluido, che nell'equazione mediata compare come $rho overline(u)_i overline(u)_j$ ed è dovuto al solo campo medio;
- il *flusso diffusivo (viscoso)*, derivante dal moto caotico delle molecole alla scala microscopica, che nell'equazione mediata è rappresentato da $overline(tau)_(i j)$ ed è proporzionale ai gradienti del campo medio.

L'operazione di media fa emergere un terzo contributo, il *flusso turbolento di quantità di moto*, associato alla correlazione tra le fluttuazioni di velocità $-rho overline(u'_i u'_j)$. Ciascuna componente descrive l'accoppiamento non lineare tra le fluttuazioni nelle diverse direzioni: ad esempio, la correlazione $overline(u'_3 u'_2)$ misura come le fluttuazioni della componente $3$ della velocità vengano trasportate dalle fluttuazioni lungo la direzione $2$, mentre i termini diagonali (come $overline(u'_1 u'_1)$) rappresentano il trasporto di ciascuna componente fluttuante da parte di se stessa.

Poiché un flusso di quantità di moto agisce dinamicamente come uno sforzo all'interno del fluido, il tensore $-rho overline(u'_i u'_j)$ prende il nome di *tensore degli sforzi di Reynolds* (o *tensore degli sforzi turbolenti*).

#nota[
  *Influenza delle fluttuazioni sul campo medio.* Le equazioni mediate mostrano un risultato concettuale essenziale: anche se si concentra l'attenzione esclusivamente sul campo medio $overline(u)_i$, non è possibile svincolarsi dal campo fluttuante. A causa della non linearità del termine convettivo, la distribuzione spaziale e temporale delle fluttuazioni rimane determinante per l'evoluzione della media attraverso il tensore degli sforzi di Reynolds $-rho overline(u'_i u'_j)$.
]

#import "../template.typ": *
#import "@preview/cetz:0.3.4"
#import "../figs/_helpers.typ": fig-safe
#show: conf

= Turbolenza

== Equazione di Helmholtz e legame con la turbolenza

Per comprendere il legame diretto tra vorticità e transizione alla turbolenza, si ricava l'equazione evolutiva della vorticità applicando l'operatore rotore ($nabla times$) a tutti i termini dell'equazione di Navier-Stokes incomprimibile. Si ottiene così l'*equazione di Helmholtz* (equazione del trasporto della vorticità):

$ (D arrow(omega)) / (D t) = (partial arrow(omega)) / (partial t) + (arrow(u) dot nabla) arrow(omega) = (arrow(omega) dot nabla) arrow(u) + nu nabla^2 arrow(omega) $

#block(sticky: true)[Osserviamo le caratteristiche principali di questa equazione:]
- *Scomparsa del termine di pressione:* poiché il rotore del gradiente di qualsiasi funzione scalare è identicamente nullo ($nabla times (nabla p) = arrow(0)$), la pressione non compare nell'equazione dinamica della vorticità.
- *Derivata materiale $D arrow(omega) slash D t$:* al primo membro compare la variazione nel tempo della vorticità seguendo la particella fluida nel suo moto (trasporto lagrangiano).
- *Termine di stiramento e inclinazione vorticosa $(arrow(omega) dot nabla) arrow(u)$:* questo termine (assente nell'equazione della quantità di moto) descrive lo *stiramento degli assi vorticosi* (_vortex stretching_) e la loro inclinazione (_tilting_) operati dai gradienti di velocità: un tubo vorticoso allungato dal campo di moto si assottiglia e, per conservazione del momento angolare, ruota più velocemente, mentre l'inclinazione trasferisce vorticità da una componente all'altra. Questo termine, attivo solo nei moti tridimensionali, è il meccanismo fondamentale con cui la turbolenza intensifica la vorticità e la trasferisce verso scale sempre più piccole.
- *Termine diffusivo $nu nabla^2 arrow(omega)$:* la vorticità diffonde per viscosità, come la quantità di moto.

== Segnale di velocità e analisi spettrale di Fourier

Per introdurre la dinamica dei flussi turbolenti riprendiamo il caso di un cilindro circolare di diametro $D$ investito da una corrente uniforme e stazionaria di velocità $U_infinity$. Quando il numero di Reynolds raggiunge valori attorno a $"Re" approx 40$, la scia a valle del cilindro diventa instabile e i vortici si distaccano in modo alternato dai due lati del corpo, con vorticità di segno opposto.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Se posizioniamo un anemometro in un punto $P$ all'interno della scia e registriamo una componente della velocità $u(t)$ in funzione del tempo, osserviamo un segnale puramente sinusoidale. Tale andamento è caratterizzato da un periodo $T_0$, da una frequenza $f_0 = 1  slash  T_0$, da una frequenza angolare $omega_0 = 2 pi f_0$ e da un angolo di fase $phi$ che determina la traslazione del segnale rispetto all'origine dei tempi.
  ],
  [
    #fig-safe(include "../figs/meccanica_dei_fluidi-c10-p1-01.typ")
  ],
)

In termini analitici, la componente oscillatoria del segnale nel punto $P$ può essere scritta nella forma:

$
u(t) = A(omega_0) sin(omega_0 t + phi)
$

dove $A(omega_0)$ indica l'ampiezza dell'oscillazione associata alla frequenza angolare $omega_0 = 2 pi f_0 = 2 pi  slash  T_0$.

Per caratterizzare segnali più complessi si ricorre alla *trasformata di Fourier*, che consente di effettuare l'*analisi spettrale* del segnale. Il principio concettuale è che qualsiasi segnale temporale $u(t)$ può essere rappresentato come somma (sovrapposizione) di componenti sinusoidali aventi frequenze e ampiezze diverse. La trasformata di Fourier nello spazio delle frequenze (un'operazione analoga si può eseguire nello spazio delle lunghezze d'onda) associa al segnale $u(t)$ una funzione continua della frequenza angolare $omega$:

$
hat(u)(omega) = 1 / (2 pi) integral_(-infinity)^(+infinity) u(t) e^(-i omega t) dif t
$

Il modulo di $hat(u)(omega)$, che indichiamo sinteticamente con l'ampiezza spettrale $A(omega)$, misura l'ampiezza della componente armonica presente nel segnale alla frequenza $omega$.

== Segnale di velocità e analisi spettrale di Fourier

Per introdurre la dinamica dei flussi turbolenti riprendiamo il caso di un cilindro circolare di diametro $D$ investito da una corrente uniforme e stazionaria di velocità $U_infinity$. Quando il numero di Reynolds raggiunge valori attorno a $"Re" approx 40$, la scia a valle del cilindro diventa instabile e i vortici si distaccano in modo alternato dai due lati del corpo, con vorticità di segno opposto.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Se posizioniamo un anemometro in un punto $P$ all'interno della scia e registriamo una componente della velocità $u(t)$ in funzione del tempo, osserviamo un segnale puramente sinusoidale. Tale andamento è caratterizzato da un periodo $T_0$, da una frequenza $f_0 = 1  slash  T_0$, da una frequenza angolare $omega_0 = 2 pi f_0$ e da un angolo di fase $phi$ che determina la traslazione del segnale rispetto all'origine dei tempi.
  ],
  [
    #fig-safe(include "../figs/meccanica_dei_fluidi-c10-p1-01.typ")
  ],
)

In termini analitici, la componente oscillatoria del segnale nel punto $P$ può essere scritta nella forma:

$
u(t) = A(omega_0) sin(omega_0 t + phi)
$

dove $A(omega_0)$ indica l'ampiezza dell'oscillazione associata alla frequenza angolare $omega_0 = 2 pi f_0 = 2 pi  slash  T_0$.

Per caratterizzare segnali più complessi si ricorre alla *trasformata di Fourier*, che consente di effettuare l'*analisi spettrale* del segnale. Il principio concettuale è che qualsiasi segnale temporale $u(t)$ può essere rappresentato come somma (sovrapposizione) di componenti sinusoidali aventi frequenze e ampiezze diverse. La trasformata di Fourier nello spazio delle frequenze (un'operazione analoga si può eseguire nello spazio delle lunghezze d'onda) associa al segnale $u(t)$ una funzione continua della frequenza angolare $omega$:

$
hat(u)(omega) = 1 / (2 pi) integral_(-infinity)^(+infinity) u(t) e^(-i omega t) dif t
$

Il modulo di $hat(u)(omega)$, che indichiamo sinteticamente con l'ampiezza spettrale $A(omega)$, misura l'ampiezza della componente armonica presente nel segnale alla frequenza $omega$.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Applicando l'analisi di Fourier al segnale puramente sinusoidale misurato nella scia del cilindro a $"Re" approx 40$, una sola sinusoide è sufficiente a rappresentare l'intero segnale. Lo spettro di Fourier si riduce pertanto a una singola *riga spettrale* di ampiezza $A$ localizzata in corrispondenza della frequenza angolare fondamentale $omega_0 = 2 pi f_0$.
  ],
  [
    #fig-safe(include "../figs/meccanica_dei_fluidi-c10-p1-02.typ")
  ],
)

#nota[
  Un esempio immediato è il segnale acustico di un'orchestra (di cui un equalizzatore mostra lo spettro discretizzato in bande): in acustica la scomposizione riflette direttamente la fisica del fenomeno, poiché la propagazione sonora è un *fenomeno lineare* in cui le componenti armoniche si sommano senza interagire. Nei flussi turbolenti, invece, il moto è fortemente *non lineare*: lo spettro di Fourier resta uno strumento diagnostico potente per descrivere la distribuzione dell'energia sulle diverse frequenze, ma le componenti armoniche *non* sono fisicamente indipendenti e interagiscono tra loro.
]

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Applicando l'analisi di Fourier al segnale puramente sinusoidale misurato nella scia del cilindro a $"Re" approx 40$, una sola sinusoide è sufficiente a rappresentare l'intero segnale. Lo spettro di Fourier si riduce pertanto a una singola *riga spettrale* di ampiezza $A$ localizzata in corrispondenza della frequenza angolare fondamentale $omega_0 = 2 pi f_0$.
  ],
  [
    #fig-safe(include "../figs/meccanica_dei_fluidi-c10-p1-02.typ")
  ],
)

== Non linearità, frequenza intrinseca e numero di Strouhal

L'origine dell'instazionarietà a valle del cilindro va ricercata nella struttura dell'equazione di Navier-Stokes per un fluido incomprimibile:

$
(partial u_i) / (partial t) + u_j (partial u_i) / (partial x_j) = - 1 / rho (partial p) / (partial x_i) + nu (partial^2 u_i) / (partial x_j^2)
$

Il termine convettivo $u_j (partial u_i) / (partial x_j)$ costituisce il termine non lineare dell'equazione. Un sistema fisico lineare sottoposto a condizioni al contorno stazionarie non può generare autonomamente un comportamento instazionario: tutte le frequenze presenti nella risposta di un sistema lineare devono essere imposte al bordo e vengono riprodotte fedelmente dal campo. La presenza del termine convettivo non lineare è dunque ciò che rende possibile l'insorgere di un'oscillazione periodica a frequenza $f_0$ nonostante la corrente incidente $U_infinity$ sia perfettamente stazionaria.

#nota[
  *Condizione necessaria per la turbolenza.* La non linearità del termine convettivo è un requisito strettamente necessario, ma non sufficiente, affinché un campo di moto diventi turbolento: non esiste turbolenza senza non linearità.
]

La frequenza $f_0$ che si manifesta a $"Re" approx 40$ è quindi una *frequenza intrinseca* del sistema meccanico, selezionata autonomamente dalla dinamica del flusso. Un'analogia meccanica immediata è la corda di un violoncello eccitata da un archetto che scorre a velocità costante: pur essendo la sollecitazione stazionaria, la non linearità dell'attrito porta la corda a vibrare alla propria frequenza caratteristica.

Come ogni grandezza caratteristica di un campo di moto, la frequenza dominante $f_0$ può essere resa adimensionale utilizzando la lunghezza caratteristica del corpo (il diametro $D$) e la velocità della corrente indisturbata $U_infinity$. Si definisce così il *numero di Strouhal*:

$
"St" = (f_0 D) / U_infinity
$

Verificando le dimensioni fisiche, $[f_0] = "s"^(-1)$, $[D] = "m"$ e $[U_infinity] = "m" slash "s"$, si conferma che $"St"$ è una frequenza adimensionale. Per la scia a valle di un cilindro (e più in generale di un corpo tozzo), il numero di Strouhal varia pochissimo al variare del numero di Reynolds e si mantiene attorno a:

$
"St" approx 0.2
$

con lievi scostamenti (tipicamente nell'intervallo $0.16 div 0.2$) dipendenti dalla geometria del corpo. Questa sostanziale invarianza rispetto alla scala ha un'immediata ricaduta pratica: noto il diametro $D$ del corpo, misurando la frequenza dominante $f_0$ nella scia è possibile risalire alla velocità della corrente $U_infinity$, e viceversa (per esempio per stimare la frequenza di distacco dei vortici nella scia atmosferica a valle di un vulcano di diametro noto).

== Transizione, molteplicità di scale e cascata energetica

Aumentando il numero di Reynolds oltre la soglia di prima instabilità, i vortici principali nella scia iniziano a sfrangiarsi e compaiono vortici di dimensioni progressivamente minori accanto alle strutture di grande scala. Di conseguenza, il segnale $u(t)$ registrato nel punto $P$ non è più una singola sinusoide, ma si arricchisce rapidamente di nuove componenti spettrali a frequenze più elevate rispetto a $f_0$: l'interazione non lineare nel termine convettivo accoppia le componenti esistenti e genera armoniche di frequenza superiore.

Procedendo verso numeri di Reynolds ancora maggiori, il numero di frequenze attive cresce fino a perdere la distinzione tra singole righe: si passa da uno *spettro discreto* a uno *spettro continuo*. In questo regime la frequenza fondamentale $omega_0$ imposta dalla geometria di grande scala $D$ permane, ma al di sopra di essa è presente un continuo di frequenze associate a vortici di scala spaziale sempre più piccola. Tanto più piccolo è un vortice, tanto più breve è il tempo del suo passaggio attraverso il sensore e tanto più alta è la frequenza che esso produce nel segnale.

#fig-safe(include "../figs/meccanica_dei_fluidi-c10-p1-03.typ")

Nei flussi esterni intorno a corpi tozzi non è possibile stabilire un singolo valore critico del numero di Reynolds che separi nettamente il regime laminare da quello turbolento: la transizione è graduale e l'instabilità compare già a $"Re" approx 40$. Questa situazione contrasta con quanto avviene nel moto in condotta: il moto di Poiseuille è linearmente stabile per qualunque numero di Reynolds, e la transizione avviene per effetto di perturbazioni di ampiezza finita (transizione _subcritica_) attorno a $"Re" approx 2000 div 2300$, dopo la quale la turbolenza finisce per occupare l'intera sezione.

Le piccole scale nello spettro non si estendono indefinitamente verso frequenze infinite, ma vengono troncate dall'azione della viscosità. Quando i vortici diventano sufficientemente piccoli, essi generano gradienti di velocità molto intensi su distanze ridotte, permettendo agli sforzi viscosi di dissipare la loro energia cinetica trasformandola in calore. Nel complesso, l'energia immessa nella componente fluttuante del campo di moto entra inizialmente nei vortici di grande scala (imposti dalla geometria), viene trasferita a vortici progressivamente più piccoli e infine viene dissipata dalla viscosità alle scale più fini. Questo meccanismo di trasferimento unidirezionale dell'energia dalle grandi alle piccole scale prende il nome di *cascata energetica*.

== Imprevedibilità delle configurazioni istantanee e caos deterministico

Un primo elemento di imprevedibilità è presente già nel regime periodico e ordinato a $"Re" approx 40$. Sebbene la frequenza di oscillazione $f_0$ sia del tutto prevedibile tramite il numero di Strouhal, l'angolo di fase $phi$ è intrinsecamente imprevedibile: ripetendo l'avvio dell'esperimento in galleria del vento a partire da un'origine dei tempi fissata, l'istante esatto in cui l'instabilità si innesca non è controllabile, perché dipende da perturbazioni microscopiche imponderabili.

In regime pienamente turbolento questa imprevedibilità si amplifica enormemente. Se si ripete lo stesso esperimento nelle medesime condizioni al contorno, misurando la velocità $u(t)$ esattamente nello stesso punto $P$ e allo stesso istante dall'avvio, i segnali ottenuti risultano completamente diversi e irriconducibili l'uno all'altro. Si rompe così il legame univoco tra le condizioni al contorno (anche perfettamente stazionarie) e la configurazione istantanea del campo di moto all'interno del dominio.

Le equazioni che governano la dinamica del fluido rimangono nondimeno le equazioni di continuità e di Navier-Stokes, che sono equazioni *deterministiche*. Tuttavia, in regime turbolento (e in generale appena il termine convettivo non lineare non è più trascurabile, quindi già al di fuori del regime di Stokes $"Re" << 1$) non è nota, in generale, una soluzione analitica.

Riassumendo, un campo di moto turbolento presenta due proprietà fenomenologiche distintive:
- la totale *irriproducibilità* (e quindi imprevedibilità) delle configurazioni istantanee del campo di moto;
- una *molteplicità di scale* spaziali e temporali, connesse dalla cascata energetica fino alla dissipazione viscosa.

Nonostante l'imprevedibilità del segnale istantaneo, i flussi turbolenti manifestano una proprietà notevole: il loro *comportamento statistico* è perfettamente riproducibile e prevedibile. Consideriamo infatti la *media temporale* di una componente di velocità $u(t)$ calcolata su un intervallo di integrazione $T$ molto più lungo dei tempi caratteristici delle fluttuazioni:

$
overline(u) = lim_(T arrow.r infinity) 1 / T integral_0^T u(t) dif t
$

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Se confrontiamo diverse realizzazioni indipendenti dello stesso esperimento nello stesso punto $P$, i singoli segnali istantanei $u^((1)) (t)$, $u^((2)) (t)$ e $u^((3)) (t)$ appaiono del tutto scorrelati tra loro, ma la loro media temporale $overline(u)$ assume sempre lo stesso valore (a meno di trascurabili errori sperimentali). Lo stesso accade per la varianza, per la deviazione standard e per qualsiasi altra grandezza statistica del segnale.
  ],
  [
    #fig-safe(include "../figs/meccanica_dei_fluidi-c10-p1-04.typ")
  ],
)

In particolare, anche la *varianza* $sigma_u^2$ (e quindi la *deviazione standard* $sigma_u$), definita come media temporale dello scarto quadratico dalla media:

$
sigma_u^2 = lim_(T arrow.r infinity) 1 / T integral_0^T (u(t) - overline(u))^2 dif t
$

risulta riproducibile da una realizzazione all'altra.

Questa coesistenza apparentemente paradossale tra un sistema governato da equazioni deterministiche, un comportamento istantaneo totalmente caotico (dovuto all'estrema sensibilità alle perturbazioni più piccole, amplificate dal termine non lineare) e una piena riproducibilità statistica definisce il cosiddetto *caos deterministico*. Il concetto si è affermato tra gli anni Sessanta e Settanta a partire dagli studi di Edward Lorenz, che mostrò come anche sistemi dinamici molto più semplici di un flusso turbolento possano esibire simultaneamente determinismo nelle equazioni e caos nelle traiettorie.

== Determinismo e sensibilità alle condizioni iniziali

Un sistema fisico o matematico si dice *deterministico* quando alle sue equazioni di governo, corredate dalle condizioni iniziali e al contorno, corrisponde una e una sola soluzione. Le equazioni di Navier-Stokes appartengono a questa categoria: fissati i dati di ingresso e il dominio, l'evoluzione del campo di moto è univocamente determinata dalle leggi della meccanica. Per circa due secoli il determinismo ha rappresentato il paradigma dominante della fisica classica, espresso nella celebre formulazione di Laplace: note esattamente le condizioni iniziali di un sistema e le leggi che ne governano la dinamica, sarebbe possibile calcolarne in modo esatto tanto l'evoluzione futura quanto lo stato passato.

Questo paradigma è entrato in crisi nel corso del Novecento per due ragioni distinte:
- la meccanica quantistica, che ha rivelato come alla scala microscopica il comportamento della materia sia intrinsecamente statistico e non deterministico;
- la scoperta dei *sistemi deterministici caotici*, sistemi governati da equazioni perfettamente deterministiche ma patologicamente sensibili alle condizioni iniziali e al contorno.

Sebbene questa sensibilità estrema fosse già stata intuita da Poincaré all'inizio del Novecento, il suo studio sistematico si è affermato a partire dal 1963 grazie ai lavori del meteorologo statunitense Edward Lorenz. In tali sistemi una variazione arbitrariamente piccola nelle condizioni iniziali porta, dopo un certo intervallo di tempo, a un'evoluzione completamente diversa e imprevedibile rispetto a quella originaria.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Un esempio elementare è fornito da un tavolo da biliardo ideale privo di attrito, governato unicamente dal secondo principio di Newton ($arrow(F) = m arrow(a)$) e da leggi di urto elastiche esatte. Il sistema è integralmente deterministico: ripetendo la simulazione numerica a partire dalle stesse condizioni iniziali si ottiene sempre la medesima traiettoria della pallina bianca. Tuttavia, in un tavolo contenente circa un centinaio di palline, è sufficiente spostare di una frazione minima una singola pallina in un angolo (lasciando immutato il colpo iniziale) affinché, dopo una sequenza iniziale identica, una collisione mancata faccia divergere radicalmente le due traiettorie.
  ],
  [
    #fig-safe(include "../figs/meccanica_dei_fluidi-c10-p2-01.typ")
  ],
)

Se la perturbazione iniziale viene resa ancora più piccola, la divergenza tra le due evoluzioni non scompare: si allunga soltanto il tempo di attesa prima che le due traiettorie si biforchino. Poiché in qualunque sistema reale è impossibile conoscere lo stato iniziale con precisione infinita, la caoticità e l'imprevedibilità del sistema possono essere indotte anche dalla sola inevitabile incertezza sulle condizioni iniziali.

== Il sistema di Lorenz, lo spazio delle fasi e l'attrattore strano

Questo fenomeno fu messo in luce da Edward Lorenz nello studio dei moti convettivi in atmosfera. A partire dalle equazioni di Navier-Stokes (includendo le variazioni di densità che guidano la convezione), Lorenz operò opportune medie spaziali riducendo il problema a un sistema semplificato di tre equazioni differenziali ordinarie nel solo tempo per tre variabili di stato $x(t)$, $y(t)$ e $z(t)$, che non rappresentano le coordinate dello spazio fisico ma descrivono sinteticamente lo stato meteorologico del sistema idealizzato (in particolare $x$ misura l'intensità del moto convettivo, mentre $y$ e $z$ descrivono le variazioni di temperatura, rispettivamente orizzontali e verticali, rispetto al profilo di pura conduzione).

Nel sistema compaiono inoltre tre parametri caratteristici $a$, $b$ e $c$, legati alle proprietà fisiche del fluido (come viscosità e diffusività termica), alla geometria e all'intensità del riscaldamento.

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
    #fig-safe(include "../figs/p1-fig01.typ")
  ],
)

L'attrattore strano mostra in forma geometrica il legame tra medie temporali e medie d'insieme che verrà formalizzato più avanti con l'ipotesi di ergodicità: lo stesso oggetto nello spazio delle fasi può essere costruito sia seguendo una singola realizzazione per un tempo molto lungo (media temporale), sia osservando simultaneamente l'evoluzione di migliaia di realizzazioni indipendenti (media d'insieme).

#nota[
  *Vincolo di causalità nell'attrattore strano.* Poiché il sistema è puramente deterministico, lo stato all'istante successivo è univocamente determinato dallo stato presente. Di conseguenza le traiettorie nello spazio delle fasi *non possono mai incrociarsi*: se due traiettorie occupassero esattamente lo stesso punto, coinciderebbero per ogni istante successivo. Gli stati possibili sull'attrattore sono quindi infiniti ma confinati in una regione limitata dello spazio delle fasi: poiché il sistema è dissipativo e contrae i volumi, l'attrattore ha volume nullo e struttura frattale.
]

== Prevedibilità statistica e analogia meccanica

Sebbene la singola traiettoria nello spazio delle fasi sia imprevedibile oltre un certo tempo, il sistema caotico conserva una piena *prevedibilità statistica*. Fissiamo nello spazio delle fasi un piccolo volume di controllo $Delta V$, che identifica una determinata configurazione di stato (nell'esempio di Lorenz, una specifica combinazione di intensità della convezione e distribuzione di temperatura), e misuriamo la frazione di tempo che il sistema trascorre all'interno di $Delta V$ al crescere del tempo totale di osservazione $T$.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Osservando l'evoluzione su tempi sufficientemente lunghi, la percentuale di tempo trascorsa in $Delta V$ si stabilizza verso un valore limite costante. Ripetendo l'integrazione a partire da condizioni iniziali completamente diverse, le singole storie temporali non mostrano alcuna somiglianza, ma la frazione di tempo accumulata all'interno di $Delta V$ converge esattamente allo stesso valore asintotico. Lo stesso comportamento si osserva scegliendo qualunque altro sottovolume dello spazio delle fasi.
  ],
  [
    #fig-safe(include "../figs/meccanica_dei_fluidi-c10-p2-03.typ")
  ],
)

Questo risultato concilia due aspetti solo apparentemente contraddittori: l'*imprevedibilità delle condizioni istantanee* (il meteo a una data precisa) e la *prevedibilità delle statistiche di lungo periodo* (il clima, finché i parametri complessivi del sistema restano stazionari). Non è possibile predire in quale stato si troverà il sistema a un dato istante futuro, ma è possibile stabilire con precisione quale percentuale di tempo esso trascorrerà in ciascuna regione dello spazio delle fasi.

=== La ruota ad acqua di Lorenz

Per verificare come un comportamento caotico identico a quello del sistema di Lorenz possa emergere anche da un dispositivo meccanico elementare, consideriamo una *ruota ad acqua*. La ruota è dotata lungo la circonferenza di una serie di imbuti forati sul fondo, alimentati dall'alto da un getto d'acqua continuo. Mentre gli imbuti che transitano sotto la fontana si riempiono, tutti gli imbuti si svuotano attraverso il foro inferiore con una velocità di efflusso dipendente dal battente idrico $h$ secondo la legge torricelliana $v prop sqrt(2 g h)$.

Anche se il getto alimenta la ruota simmetricamente sulla verticale del perno, il sistema perde ben presto equilibrio e inizia a ruotare in senso orario o antiorario; con l'evolvere del riempimento e dello svuotamento degli imbuti, la velocità di rotazione varia e il verso si inverte in modo del tutto imprevedibile. Lo stato meccanico del sistema può essere descritto da sole tre variabili: le due coordinate $(x_G, y_G)$ del centro di massa della ruota nel piano verticale (che può spostarsi all'interno del cerchio in base alla distribuzione dell'acqua negli imbuti) e la velocità angolare $omega$.

Rappresentando l'evoluzione del sistema nello spazio delle fasi $(x_G, y_G, omega)$, la traiettoria disegna esattamente lo stesso attrattore a farfalla del sistema di Lorenz. Anche in questo caso, due ruote inizializzate con una minima differenza evolvono inizialmente in modo identico e poi divergono completamente, ruotando in versi opposti. Tuttavia, raccogliendo i valori assunti dalla velocità angolare $omega$ (positivi e negativi) in un istogramma di frequenza, dopo una fase transitoria dipendente dallo stato iniziale la distribuzione statistica raggiunge una forma stazionaria perfettamente identica per qualunque scelta delle condizioni iniziali.

#fig-safe(include "../figs/meccanica_dei_fluidi-c10-p2-04.typ")

=== Diffusione del caos e orizzonte di prevedibilità

I sistemi dotati di dinamica caotica sono molto più diffusi di quelli non caotici: il caos compare nei sistemi meccanici, nei circuiti elettrici, nei flussi fluidi e persino nei sistemi socio-economici. In ognuno di questi casi è possibile effettuare previsioni deterministiche soltanto per un *orizzonte temporale limitato*. Oltre tale intervallo, l'inevitabile imprecisione delle condizioni iniziali — aggravata nelle simulazioni numeriche dagli errori di approssimazione introdotti dalla discretizzazione delle equazioni continue — viene amplificata fino a far divergere completamente la soluzione calcolata da quella reale.

L'esempio tipico è costituito dalle previsioni meteorologiche, la cui affidabilità deterministica si arresta intorno a un orizzonte di circa $7$ giorni. Oltre tale limite la previsione puntuale perde significato, ma resta pienamente valida la descrizione statistica del sistema.

== Trattazione statistica, PDF e ipotesi di ergodicità

La riproducibilità statistica offre la strada per studiare i flussi turbolenti: poiché il campo istantaneo $u(arrow(x), t)$ è imprevedibile, si rinuncia a determinarlo puntualmente e si tratta la velocità in un punto fissato $arrow(x)$ come una *variabile aleatoria*.

Anziché chiedere il valore istantaneo di $u$, si descrive il suo comportamento statistico attraverso la *funzione densità di probabilità* (*PDF*, da _Probability Density Function_), che indichiamo con $f(u)$. Occorre ricordare che tale funzione è definita localmente: cambiando il punto $arrow(x)$ nel dominio fluido, cambiano la PDF e tutti i suoi parametri statistici.

#nota[In generale anche le grandezze medie possono dipendere lentamente dal tempo qualora il sistema evolva su scale temporali macroscopiche molto più lunghe del tempo di media $T$ (come accade in meteorologia, dove medie orarie evolvono alla scala sinottica). In questo senso l'operazione di media temporale agisce come un filtro che elimina le fluttuazioni con scala temporale inferiore a $T$.]

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Per definizione di funzione densità di probabilità, l'integrale di $f(u)$ su un intervallo $[u_0, u_0 + Delta u]$ fornisce la probabilità che la variabile aleatoria $u$ assuma un valore compreso in tale intervallo. Integrando sull'intero asse reale si ottiene la certezza, ovvero la condizione di normalizzazione unitaria.
  ],
  [
    #fig-safe(include "../figs/meccanica_dei_fluidi-c10-p1-05.typ")
  ],
)

In forma integrale, la probabilità sull'intervallo $[u_0, u_0 + Delta u]$ e la condizione di normalizzazione si scrivono rispettivamente:

$
P(u_0 lt.eq u lt.eq u_0 + Delta u) &= integral_(u_0)^(u_0 + Delta u) f(u) dif u \
integral_(-infinity)^(+infinity) f(u) dif u &= 1
$

Dalla conoscenza di $f(u)$ si ricavano i *momenti* della distribuzione. In particolare, moltiplicando $f(u)$ per $u$ e integrando da $-infinity$ a $+infinity$ si ottiene la media statistica (primo momento), che indichiamo con $chevron.l u chevron.r$:

$
chevron.l u chevron.r = integral_(-infinity)^(+infinity) u f(u) dif u
$

Analogamente, il secondo momento centrato definisce la varianza $sigma_u^2 = integral_(-infinity)^(+infinity) (u - chevron.l u chevron.r)^2 f(u) dif u$. Se la distribuzione fosse una *gaussiana*, la conoscenza dei soli primi due momenti (media e varianza) la determinerebbe univocamente. Un segnale turbolento in generale *non* è gaussiano; tuttavia determinare l'intera PDF risulta estremamente arduo, per cui nella maggior parte dei problemi ci si limita a descrivere i primi due momenti della distribuzione.

=== Medie d'insieme, medie temporali e ipotesi di ergodicità

Dal punto di vista teorico rigoroso, la funzione densità di probabilità e la media $chevron.l u chevron.r$ non sono definite mediante un'integrazione nel tempo, bensì come *medie d'insieme* su un numero infinito $N$ di realizzazioni indipendenti dello stesso sistema nelle medesime condizioni al contorno:

$
chevron.l u(arrow(x), t) chevron.r = lim_(N arrow.r infinity) 1 / N sum_(k=1)^N u^((k)) (arrow(x), t)
$

Sperimentalmente è irrealizzabile predisporre migliaia di installazioni identiche per valutare medie d'insieme; ci si trova quindi costretti ad affidarsi alla *media temporale* eseguita su una singola realizzazione per un tempo $T$ molto lungo:

$
overline(u)(arrow(x)) = lim_(T arrow.r infinity) 1 / T integral_0^T u(arrow(x), t) dif t
$

L'assunzione che le medie d'insieme e le medie temporali coincidano, ossia $chevron.l u chevron.r = overline(u)$, è denominata *ipotesi di ergodicità*.

#nota[
  *Fragilità teorica dell'ipotesi di ergodicità.* L'equivalenza tra medie d'insieme e medie temporali è dimostrata solo per classi particolari di sistemi dinamici, e non lo è per i sistemi dissipativi come i flussi turbolenti. Nonostante la debolezza di questo presupposto teorico, l'ipotesi di ergodicità è indispensabile nella pratica sperimentale e ingegneristica.
]

=== Significato fisico di media e varianza: energia cinetica turbolenta

Nel quadro statistico basato sui primi due momenti, il campo di velocità mediato $overline(arrow(u))$ ha un'interpretazione immediata: rappresenta il trasporto medio, cioè la traslazione media dei volumi di fluido.

Per interpretare fisicamente la varianza delle fluttuazioni, consideriamo le tre componenti della velocità fluttuante $u'_1$, $u'_2$, $u'_3$. La semisomma delle loro varianze definisce l'*energia cinetica turbolenta* per unità di massa (indicata con $k_t$ o con l'acronimo inglese TKE, _Turbulent Kinetic Energy_):

$
k_t = 1 / 2 (overline(u'_1^2) + overline(u'_2^2) + overline(u'_3^2)) = 1 / 2 overline(u'_i u'_i)
$

Moltiplicando per la densità $rho$, la quantità $rho k_t = 1 / 2 rho overline(u'_i u'_i)$ rappresenta l'energia cinetica per unità di volume associata al moto fluttuante del campo turbolento.

== Scomposizione di Reynolds, operatore di media e correlazioni

Sulla base dell'approccio statistico, ogni componente del campo di velocità turbolento (e in generale ogni grandezza fluida) può essere espressa tramite la *scomposizione di Reynolds* come somma di una parte media (prevedibile, indipendente dal tempo in condizioni statisticamente stazionarie) e di una parte fluttuante (imprevedibile, dipendente dallo spazio e dal tempo):

$
u(arrow(x), t) = overline(u)(arrow(x)) + u'(arrow(x), t)
$

L'obiettivo della modellazione statistica è ottenere equazioni di governo per le grandezze medie applicando alle equazioni del moto l'*operatore di media di Reynolds*. Per una generica variabile aleatoria $a = overline(a) + a'$, una seconda variabile $b = overline(b) + b'$ e una costante reale $lambda$, valgono le seguenti proprietà fondamentali dell'operatore di media:
- la media della media coincide con la media stessa: $overline(overline(a)) = overline(a)$;
- la media della parte fluttuante è identicamente nulla: $overline(a') = 0$;
- una costante moltiplicativa esce dall'operatore di media: $overline(lambda a) = lambda overline(a)$;
- la media della somma è uguale alla somma delle medie (linearità): $overline(a + b) = overline(a) + overline(b)$.

Applichiamo ora queste regole per calcolare la media del prodotto di due variabili aleatorie $a$ e $b$, un passaggio essenziale in vista della media del termine convettivo non lineare. Sostituiamo la scomposizione di Reynolds per entrambe le variabili:

$
overline(a b) = overline((overline(a) + a')(overline(b) + b'))
$

Sviluppiamo il prodotto all'interno dell'operatore di media nei quattro termini:

$
overline(a b) = overline(overline(a) thin overline(b) + overline(a) b' + a' overline(b) + a' b')
$

Sfruttiamo la linearità dell'operatore di media per distribuire la barra sui singoli addendi:

$
overline(a b) = overline(overline(a) thin overline(b)) + overline(overline(a) b') + overline(a' overline(b)) + overline(a' b')
$

Valutiamo ciascuno dei quattro termini applicando le regole precedenti:
- nel primo termine $overline(a)$ e $overline(b)$ sono grandezze medie e si comportano come costanti rispetto alla media, per cui $overline(overline(a) thin overline(b)) = overline(a) thin overline(b)$;
- nel secondo termine $overline(a)$ esce dall'operatore di media e moltiplica la media della fluttuazione $b'$, che è nulla: $overline(overline(a) b') = overline(a) thin overline(b') = 0$;
- analogamente, nel terzo termine $overline(b)$ esce e il contributo si annulla: $overline(a' overline(b)) = overline(a') thin overline(b) = 0$;
- il quarto termine, $overline(a' b')$, rappresenta la media del prodotto delle due fluttuazioni e in generale *non* è nullo.

Otteniamo quindi la regola per la media del prodotto:

$
overline(a b) = overline(a) thin overline(b) + overline(a' b')
$

Il termine $overline(a' b')$ prende il nome di *correlazione* tra le fluttuazioni di $a$ e di $b$ e misura in che misura le fluttuazioni delle due variabili siano legate tra loro. Dividendo la correlazione per il prodotto degli scarti quadratici medi (deviazioni standard) $sigma_a = sqrt(overline(a'^2))$ e $sigma_b = sqrt(overline(b'^2))$, si definisce il *coefficiente di correlazione*:

$
R_(a b) = overline(a' b') / (sqrt(overline(a'^2)) sqrt(overline(b'^2))) = overline(a' b') / (sigma_a sigma_b)
$

Il coefficiente di correlazione assume valori compresi tra $-1$ e $1$, con i seguenti casi limite:
- se $R_(a b) = 1$, le due variabili sono perfettamente correlate;
- se $R_(a b) = -1$, le due variabili sono perfettamente anticorrelate;
- se $R_(a b) = 0$, le due variabili sono non correlate.

#nota[
  *Decorrelazione e indipendenza statistica.* Due variabili statisticamente indipendenti hanno necessariamente coefficiente di correlazione nullo ($R_(a b) = 0$). Tuttavia l'implicazione inversa non è valida in generale: un coefficiente di correlazione pari a zero non implica necessariamente che le due variabili siano statisticamente indipendenti.
]

== Equazioni di Navier-Stokes mediate alla Reynolds

Torniamo ora al problema fluidodinamico. Poiché i flussi turbolenti sono sistemi caotici retti dalle equazioni di Navier-Stokes, rinunciamo a calcolare il campo istantaneo imprevedibile e ricaviamo le equazioni che governano l'evoluzione del *campo medio*, applicando la scomposizione di Reynolds e l'operatore di media introdotti nella sezione precedente.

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

Sottraendo l'equazione mediata dall'equazione di continuità istantanea $(partial (overline(u)_j + u'_j))  slash  (partial x_j) = 0$, segue che anche la divergenza del campo fluttuante è identicamente nulla:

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

#nota[Poiché il campo medio è a divergenza nulla ($(partial overline(u)_j)  slash  (partial x_j) = 0$), per un fluido newtoniano a viscosità costante la divergenza degli sforzi viscosi medi si semplifica in $(partial overline(tau)_(i j))  slash  (partial x_j) = mu (partial^2 overline(u)_i)  slash  (partial x_j^2)$.]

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

Prima di affrontare la chiusura, esaminiamo il significato fisico del termine $-rho overline(u'_i u'_j)$. Nell'equazione di bilancio della quantità di moto ogni termine che compare sotto il segno di divergenza $partial  slash  partial x_j$ rappresenta fisicamente un *flusso di quantità di moto*. Nei moti laminari avevamo identificato due distinti meccanismi di trasporto:
- il *flusso convettivo*, associato al moto macroscopico dei volumi di fluido, che nell'equazione mediata compare come $rho overline(u)_i overline(u)_j$ ed è dovuto al solo campo medio;
- il *flusso diffusivo (viscoso)*, derivante dal moto caotico delle molecole alla scala microscopica, che nell'equazione mediata è rappresentato da $overline(tau)_(i j)$ ed è proporzionale ai gradienti del campo medio.

L'operazione di media fa emergere un terzo contributo, il *flusso turbolento di quantità di moto*, associato alla correlazione tra le fluttuazioni di velocità $-rho overline(u'_i u'_j)$. Ciascuna componente descrive l'accoppiamento non lineare tra le fluttuazioni nelle diverse direzioni: ad esempio, la correlazione $overline(u'_3 u'_2)$ misura come le fluttuazioni della componente $3$ della velocità vengano trasportate dalle fluttuazioni lungo la direzione $2$, mentre i termini diagonali (come $overline(u'_1 u'_1)$) rappresentano il trasporto di ciascuna componente fluttuante da parte di se stessa.

Poiché un flusso di quantità di moto agisce dinamicamente come uno sforzo all'interno del fluido, il tensore $-rho overline(u'_i u'_j)$ prende il nome di *tensore degli sforzi di Reynolds* (o *tensore degli sforzi turbolenti*).

#nota[
  *Influenza delle fluttuazioni sul campo medio.* Le equazioni mediate mostrano un risultato concettuale essenziale: anche se si concentra l'attenzione esclusivamente sul campo medio $overline(u)_i$, non è possibile svincolarsi dal campo fluttuante. A causa della non linearità del termine convettivo, la distribuzione spaziale e temporale delle fluttuazioni rimane determinante per l'evoluzione della media attraverso il tensore degli sforzi di Reynolds $-rho overline(u'_i u'_j)$.
]

#v(0.4em)
#block(sticky: true)[*Interpretazione fisica di $overline(u'_1 u'_2)$.* Consideriamo un campo di moto medio di taglio $overline(u)_1 (x_2)$ crescente con la distanza $x_2$ dalla parete ($(partial overline(u)_1) / (partial x_2) > 0$):]
#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    - una particella fluida che risale dalla parete ($u'_2 > 0$) proviene da una zona in cui la velocità media è più bassa e porta con sé un difetto di quantità di moto longitudinale ($u'_1 < 0$);
    - una particella che scende verso la parete ($u'_2 < 0$) proviene da una zona più veloce e porta con sé un eccesso di quantità di moto longitudinale ($u'_1 > 0$).
    In entrambi i casi il prodotto delle fluttuazioni è negativo:
    $
      cases(u'_2 > 0, u'_1 < 0) quad cases(u'_2 < 0, u'_1 > 0) quad ==> quad overline(u'_1 u'_2) < 0
    $
    per cui lo sforzo di Reynolds tangenziale $-rho overline(u'_1 u'_2)$ è positivo, concorde con lo sforzo viscoso medio $mu (partial overline(u)_1) slash (partial x_2)$: le fluttuazioni trasportano quantità di moto dalle regioni veloci verso quelle lente.
  ],
  [
    #canvas(length: 1cm, {
      import draw: *
      line((0, 0), (4.2, 0), mark: (end: ">"), stroke: 0.8pt)
      line((0, 0), (0, 3.4), mark: (end: ">"), stroke: 0.8pt)
      content((4.4, -0.05), $x_1$, anchor: "west")
      content((0, 3.6), $x_2$, anchor: "south")
      bezier((0.05, 0.05), (3.2, 3.2), (1.6, 0.4), (2.9, 1.6), stroke: 1pt + c-vel)
      for (y, l) in ((0.8, 1.35), (1.6, 2.25), (2.4, 2.85)) {
        line((0, y), (l, y), mark: (end: ">"), stroke: 0.7pt + c-vel)
      }
      content((3.25, 3.3), text(fill: c-vel)[$overline(u)_1 (x_2)$], anchor: "south-west")
      line((0.7, 0.6), (1.5, 1.4), mark: (end: ">"), stroke: 1pt + rgb("#c0392b"))
      circle((0.7, 0.6), radius: 0.06, fill: rgb("#c0392b"), stroke: none)
      line((0.5, 2.8), (1.0, 1.9), mark: (end: ">"), stroke: 1pt + c-norm)
      circle((0.5, 2.8), radius: 0.06, fill: c-norm, stroke: none)
    })
  ],
)

== Chiusura delle equazioni mediate e ipotesi di Boussinesq

Riprendiamo le equazioni di Navier-Stokes mediate alla Reynolds (RANS) per un fluido newtoniano incomprimibile a densità costante:

$
rho ( (partial overline(u)_i) / (partial t) + partial / (partial x_j) (overline(u)_i overline(u)_j) ) = - (partial overline(p)) / (partial x_i) + partial / (partial x_j) (overline(tau)_(i j) - rho overline(u'_i u'_j))
$

dove il tensore degli sforzi viscosi medi è dato da:

$
overline(tau)_(i j) = 2 mu overline(D)_(i j) = mu ( (partial overline(u)_i) / (partial x_j) + (partial overline(u)_j) / (partial x_i) )
$

Come visto, il sistema formato dalle $3$ equazioni della quantità di moto e dall'equazione di continuità mediata contiene $10$ incognite: le $3$ componenti della velocità media $overline(u)_i$, la pressione media $overline(p)$ e le $6$ componenti indipendenti del tensore simmetrico degli sforzi di Reynolds $-rho overline(u'_i u'_j)$. Risolvere il *problema della chiusura* significa introdurre relazioni costitutive aggiuntive che esprimano le $6$ correlazioni turbolente in funzione delle sole grandezze medie, riconducendo il sistema a $4$ equazioni in $4$ incognite.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Dal punto di vista fisico, gli sforzi di Reynolds rappresentano flussi turbolenti di quantità di moto dovuti al moto erratico delle particelle fluide. Questo comportamento richiama per analogia il moto disordinato delle molecole responsabile degli sforzi viscosi: in entrambi i casi elementi in moto caotico scambiano quantità di moto tra regioni adiacenti del fluido. Tuttavia, mentre la diffusione molecolare avviene alla scala microscopica, il trasporto turbolento si manifesta su scala macroscopica ed è di natura puramente _convettiva_, non diffusiva.
  ],
  [
    #fig-safe(include "../figs/meccanica_dei_fluidi-c10-p3-01.typ")
  ],
)

Nonostante la diversa natura fisica dei due meccanismi, l'*ipotesi di Boussinesq* applica al flusso turbolento di quantità di moto lo stesso schema costitutivo del tensore viscoso newtoniano. Si assume cioè che il tensore degli sforzi di Reynolds sia proporzionale al tensore velocità di deformazione del campo medio $overline(D)_(i j)$:

$
-rho overline(u'_i u'_j) = 2 mu_t overline(D)_(i j) = mu_t ( (partial overline(u)_i) / (partial x_j) + (partial overline(u)_j) / (partial x_i) )
$

dove il fattore di proporzionalità $mu_t$ è la *viscosità turbolenta* (o *viscosità dinamica turbolenta*), spesso denominata anche *coefficiente di diffusione turbolenta*. Con questa relazione le $6$ componenti incognite del tensore degli sforzi di Reynolds vengono espresse in funzione dei gradienti del campo medio $overline(u)_i$, già presenti tra le incognite del problema, introducendo in prima approssimazione una sola nuova grandezza scalare $mu_t$. Dividendo per la densità $rho$ si definisce la *viscosità cinematica turbolenta*:

$
nu_t = mu_t / rho
$

#nota[
  *Natura fisica della viscosità turbolenta.* La denominazione «coefficiente di diffusione turbolenta» è un ossimoro concettuale, poiché accosta la turbolenza (fenomeno macroscopico e convettivo) alla diffusione (fenomeno microscopico e molecolare). A differenza della viscosità molecolare $mu$, che è una _proprietà del fluido_ legata alle interazioni chimico-fisiche tra le molecole, la viscosità turbolenta $mu_t$ non è una proprietà del fluido bensì una _proprietà del campo di moto_: al variare della geometria o delle condizioni del flusso cambia anche il valore di $mu_t$.
]

== Ordine di grandezza della viscosità turbolenta

Da un punto di vista dimensionale, la viscosità cinematica turbolenta $nu_t$ ha le stesse dimensioni della viscosità cinematica molecolare $nu$:

$
[nu_t] = L^2 / T = (L / T) dot L
$

ovvero metri quadrati al secondo ($"m"^2  slash  "s"$), e può pertanto essere sempre interpretata come il prodotto di una scala di velocità per una scala di lunghezza. Nel caso della viscosità molecolare $nu$, la velocità caratteristica è la velocità di agitazione termica delle molecole $v_m$ e la lunghezza caratteristica è il cammino libero medio $l_m$: pur essendo $v_m$ elevata, $l_m$ è così piccolo che in aria risulta $nu tilde.op 10^(-5) "m"^2  slash  "s"$.

Per la viscosità cinematica turbolenta $nu_t$ si identificano analogamente due scale macroscopiche:
- una scala di velocità data dall'intensità caratteristica delle fluttuazioni di velocità $u'$ (o dalla deviazione standard $sigma_u$);
- una scala di lunghezza $l_t$ data dalla dimensione caratteristica dei vortici di più grande scala presenti nel campo di moto, che costituiscono le strutture responsabili del trasporto di quantità di moto tra regioni diverse del fluido.

Si ottiene quindi la stima dimensionale:

$
nu_t tilde.op u' dot l_t
$

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Per valutare l'ordine di grandezza di $nu_t$, consideriamo il caso di riferimento di un flusso in laboratorio attorno a un cilindro di diametro $D = 0.1 "m"$ investito da una corrente uniforme con velocità media $U_infinity = 1 "m" slash "s"$ in aria ($nu tilde.op 10^(-5) "m"^2  slash  "s"$). Il numero di Reynolds del flusso è $"Re" = (U_infinity D)  slash  nu tilde.op 10^4$, un valore moderato rispetto ai regimi applicativi tipici ($10^5 div 10^6$). Nella scia a valle del cilindro i vortici di grande scala hanno dimensione imposta dal diametro del corpo ($l_t tilde.op D$) e spostano trasversalmente le particelle fluide con velocità fluttuante $u'$.
  ],
  [
    #fig-safe(include "../figs/meccanica_dei_fluidi-c10-p3-02.typ")
  ],
)

Sperimentalmente le fluttuazioni di velocità in una scia turbolenta hanno intensità inferiore di circa un ordine di grandezza rispetto alla velocità media, ossia $u' tilde.op 0.1 U_infinity = 0.1 "m" slash "s"$. Assumendo $l_t tilde.op D = 0.1 "m"$, la viscosità cinematica turbolenta vale:

$
nu_t tilde.op u' dot l_t tilde.op 0.1 dot 0.1 = 10^(-2) "m"^2  slash  "s"
$

Confrontando questo valore con la viscosità cinematica molecolare dell'aria ($nu tilde.op 10^(-5) "m"^2  slash  "s"$), si ricava:

$
nu_t / nu tilde.op 10^(-2) / 10^(-5) = 10^3
$

Già a un numero di Reynolds moderato ($"Re" tilde.op 10^4$), la viscosità turbolenta supera di almeno tre ordini di grandezza quella molecolare. Poiché la viscosità quantifica l'efficienza del trasporto di quantità di moto, ciò mostra che la turbolenza trasporta quantità di moto, massa e calore con un'efficienza enormemente superiore rispetto alla diffusione molecolare.

È questo il motivo per cui mescolare lo zucchero nel caffè con un cucchiaino (generando vortici che aumentano il coefficiente di trasporto di un fattore $10^3$) riduce il tempo di omogeneizzazione da circa un'ora ($3600 "s"$) a pochi secondi, e per cui nei reattori chimici si impiegano agitatori meccanici che producono scie turbolente interagenti.

== Equazioni RANS chiuse e indipendenza dal numero di Reynolds

Sostituiamo ora la chiusura di Boussinesq $-rho overline(u'_i u'_j) = 2 mu_t overline(D)_(i j)$ nell'equazione mediata della quantità di moto:

$
rho ( (partial overline(u)_i) / (partial t) + partial / (partial x_j) (overline(u)_i overline(u)_j) ) = - (partial overline(p)) / (partial x_i) + partial / (partial x_j) (2 mu overline(D)_(i j)) + partial / (partial x_j) (2 mu_t overline(D)_(i j))
$

I due termini sotto il segno di divergenza a secondo membro sono formalmente identici e possono essere raccolti in un unico termine:

$
rho ( (partial overline(u)_i) / (partial t) + partial / (partial x_j) (overline(u)_i overline(u)_j) ) = - (partial overline(p)) / (partial x_i) + partial / (partial x_j) [ 2 (mu + mu_t) overline(D)_(i j) ]
$

Dividendo entrambi i membri per la densità costante $rho$ ed esprimendo le viscosità in forma cinematica, otteniamo:

$
(partial overline(u)_i) / (partial t) + partial / (partial x_j) (overline(u)_i overline(u)_j) = - 1 / rho (partial overline(p)) / (partial x_i) + partial / (partial x_j) [ 2 (nu + nu_t) overline(D)_(i j) ]
$

Poiché nel pieno moto turbolento $nu tilde.op 10^(-5) "m"^2  slash  "s"$ rappresenta al più una correzione dell'uno per mille ($10^(-3)$) rispetto a $nu_t tilde.op 10^(-2) "m"^2  slash  "s"$, la viscosità molecolare risulta trascurabile rispetto a quella turbolenta ($nu + nu_t approx nu_t$) e l'equazione per il campo medio si riduce a:

$
(partial overline(u)_i) / (partial t) + partial / (partial x_j) (overline(u)_i overline(u)_j) = - 1 / rho (partial overline(p)) / (partial x_i) + partial / (partial x_j) (2 nu_t overline(D)_(i j))
$

#nota[L'eliminazione di $nu$ è pienamente giustificata nelle regioni di turbolenza libera, come la scia; in prossimità delle pareti solide, all'interno dello strato limite, gli effetti della viscosità molecolare tornano invece a essere essenziali.]

Consideriamo in prima approssimazione il caso molto particolare in cui $nu_t$ sia uniforme nello spazio ($nu_t = "cost"$). Portando $nu_t$ fuori dalla derivata ed esplicitando $2 overline(D)_(i j)$, l'ultimo termine diventa:

$
partial / (partial x_j) (2 nu_t overline(D)_(i j)) = nu_t partial / (partial x_j) ( (partial overline(u)_i) / (partial x_j) + (partial overline(u)_j) / (partial x_i) ) = nu_t (partial^2 overline(u)_i) / (partial x_j^2) + nu_t partial / (partial x_i) underbrace(( (partial overline(u)_j) / (partial x_j) ), = 0)
$

avendo invertito l'ordine di derivazione per il teorema di Schwarz e applicato l'equazione di continuità mediata $(partial overline(u)_j)  slash  (partial x_j) = 0$. L'equazione del moto medio assume così la stessa identica forma matematica delle equazioni di Navier-Stokes laminari, con $nu_t$ al posto di $nu$:

$
(partial overline(u)_i) / (partial t) + partial / (partial x_j) (overline(u)_i overline(u)_j) = - 1 / rho (partial overline(p)) / (partial x_i) + nu_t (partial^2 overline(u)_i) / (partial x_j^2)
$

#nota[
  *Indipendenza dal numero di Reynolds.* Eliminando la viscosità molecolare $nu$ dalle equazioni mediate, il numero di Reynolds classico $"Re" = U L  slash  nu$ scompare dal problema matematico, il che equivale ad assumere il limite asintotico $"Re" arrow.r infinity$. Di conseguenza, quando si risolvono numericamente queste equazioni (ad esempio con un codice CFD commerciale come Fluent), i coefficienti aerodinamici adimensionali come $C_D$ e $C_L$ risultano indipendenti dalla velocità imposta (mentre le forze dimensionali continuano a scalare con il quadrato della velocità).
]

== Energia cinetica turbolenta e correzione sulla traccia

Il modello di Boussinesq nella forma $-rho overline(u'_i u'_j) = 2 mu_t overline(D)_(i j)$ presenta tuttavia una grave inconsistenza matematica quando si valuta la *traccia* del tensore, ossia la somma degli elementi sulla diagonale principale ($i = j$):

$
overline(u'_i u'_i) = overline(u'_1 u'_1) + overline(u'_2 u'_2) + overline(u'_3 u'_3)
$

Ricordando che la media temporale del quadrato della fluttuazione di ciascuna componente coincide per definizione con la sua *varianza*:

$
sigma_(u_alpha)^2 = overline((u_alpha - overline(u)_alpha)^2) = overline(u'_alpha u'_alpha), quad alpha = 1, 2, 3 quad ("senza somma su" alpha)
$

la traccia del tensore delle correlazioni è la somma delle tre varianze:

$
overline(u'_i u'_i) = sigma_(u_1)^2 + sigma_(u_2)^2 + sigma_(u_3)^2
$

Ritroviamo così l'*energia cinetica turbolenta* per unità di massa già introdotta nella trattazione statistica:

$
k_t = 1 / 2 overline(u'_i u'_i) = 1 / 2 (sigma_(u_1)^2 + sigma_(u_2)^2 + sigma_(u_3)^2)
$

Sotto l'ipotesi semplificativa di *isotropia della turbolenza* ($sigma_(u_1)^2 = sigma_(u_2)^2 = sigma_(u_3)^2 = sigma_u^2$), l'energia cinetica turbolenta per unità di volume vale $rho k_t = 3 / 2 rho sigma_u^2$. Fisicamente, $k_t$ misura l'energia cinetica immagazzinata nel moto fluttuante caotico ed è la grandezza motrice dei processi di mescolamento e trasporto turbolento.

Verifichiamo ora cosa prevede il modello di Boussinesq semplice per la traccia ($i = j$):

$
-rho overline(u'_i u'_i) = 2 mu_t overline(D)_(i i) = 2 mu_t (overline(D)_(1 1) + overline(D)_(2 2) + overline(D)_(3 3))
$

Poiché $overline(D)_(i j) = 1 / 2 ( (partial overline(u)_i)  slash  (partial x_j) + (partial overline(u)_j)  slash  (partial x_i) )$, sulla diagonale i fattori $2$ e $1 slash 2$ si elidono ($overline(D)_(1 1) = (partial overline(u)_1)  slash  (partial x_1)$ e analogamente per le altre componenti), per cui si ottiene:

$
-rho overline(u'_i u'_i) = 2 mu_t ( (partial overline(u)_1) / (partial x_1) + (partial overline(u)_2) / (partial x_2) + (partial overline(u)_3) / (partial x_3) ) = 2 mu_t (partial overline(u)_i) / (partial x_i) = 0
$

per l'incomprimibilità del campo medio. Poiché $-rho overline(u'_i u'_i) = -2 rho k_t$, questa relazione impone $k_t = 0$, un risultato fisicamente assurdo che annullerebbe l'energia cinetica del moto turbolento.

Per rimuovere tale contraddizione si introduce nella chiusura di Boussinesq un termine correttivo isotropo proporzionale al delta di Kronecker $delta_(i j)$:

$
-rho overline(u'_i u'_j) = 2 mu_t overline(D)_(i j) - 2 / 3 rho k_t delta_(i j) = mu_t ( (partial overline(u)_i) / (partial x_j) + (partial overline(u)_j) / (partial x_i) ) - 2 / 3 rho k_t delta_(i j)
$

Verifichiamo la coerenza sulla traccia ($i = j$), ricordando che $delta_(i i) = delta_(1 1) + delta_(2 2) + delta_(3 3) = 3$:

$
-rho overline(u'_i u'_i) = 2 mu_t underbrace(overline(D)_(i i), = 0) - 2 / 3 rho k_t underbrace(delta_(i i), = 3) = -2 rho k_t
$

che risulta ora identicamente soddisfatta per definizione di $k_t = 1 / 2 overline(u'_i u'_i)$.

#nota[Nell'equazione della quantità di moto mediata il termine aggiuntivo compare sotto il segno di divergenza come $-partial / (partial x_j) (2 / 3 rho k_t delta_(i j)) = -partial / (partial x_i) (2 / 3 rho k_t)$, agendo dunque formalmente come un contributo aggiuntivo al gradiente di pressione.]

== Modelli di turbolenza RANS e modello $k_t$-$epsilon$

Nei flussi reali la viscosità cinematica turbolenta non può essere considerata costante, ma varia punto per punto nello spazio: $nu_t = nu_t (arrow(x))$ (rimanendo indipendente dal tempo se il moto è statisticamente stazionario). Per determinare $nu_t (arrow(x))$ e chiudere le equazioni RANS sono stati sviluppati numerosi *modelli di turbolenza*.

Uno dei modelli più diffusi nella fluidodinamica computazionale è il *modello $k_t$-$epsilon$*, che parametrizza la viscosità turbolenta tramite due grandezze scalari locali:
- l'energia cinetica turbolenta per unità di massa $k_t$, con dimensioni $[k_t] = L^2  slash  T^2$;
- il *tasso di dissipazione dell'energia cinetica turbolenta* $epsilon$, che rappresenta la velocità con cui l'energia delle fluttuazioni viene dissipata in calore per attrito viscoso alle piccole scale, con dimensioni $[epsilon] = L^2  slash  T^3$.

A partire da $k_t$ ed $epsilon$ è possibile costruire dimensionalmente la scala di velocità delle fluttuazioni $u' tilde.op k_t^(1 slash 2)$ (dimensioni $L  slash  T$) e la scala di lunghezza dei grandi vortici $l_t tilde.op k_t^(3 slash 2)  slash  epsilon$ (dimensioni $L$). La viscosità cinematica turbolenta si esprime quindi, a meno di una costante empirica adimensionale, come:

$
nu_t tilde.op k_t^(1 slash 2) dot k_t^(3 slash 2) / epsilon = k_t^2 / epsilon
$

Per calcolare i campi incogniti $k_t (arrow(x))$ ed $epsilon (arrow(x))$ occorre affiancare alle equazioni RANS due ulteriori equazioni differenziali di trasporto. Nel caso dell'equazione evolutiva per $k_t$, il procedimento consiste in tre passaggi:
- si parte dall'equazione di Navier-Stokes istantanea scritta con la scomposizione $u_i = overline(u)_i + u'_i$ e si sottrae l'equazione mediata alla Reynolds, ottenendo un'equazione evolutiva per la sola fluttuazione $u'_i$ (il cui termine temporale è $(partial u'_i)  slash  (partial t)$);
- si moltiplicano tutti i termini per $u'_i$, portando la fluttuazione dentro la derivata temporale come nel bilancio di energia meccanica:

  $
  u'_i (partial u'_i) / (partial t) = partial / (partial t) ( 1 / 2 u'_i u'_i )
  $

- si applica infine l'operatore di media all'intera equazione, ottenendo l'equazione di bilancio per $k_t = 1 / 2 overline(u'_i u'_i)$, in cui compaiono il termine evolutivo $(partial k_t)  slash  (partial t)$, i termini di trasporto, i termini di produzione e il termine di dissipazione $epsilon$.

Anche questa equazione per le correlazioni doppie non è però chiusa: a causa della non linearità del termine convettivo, al suo interno compaiono *correlazioni triple* tra le fluttuazioni di velocità, che a loro volta devono essere modellate con ulteriori ipotesi empiriche. Analoghe chiusure empiriche sono necessarie per l'equazione di trasporto di $epsilon$. Nonostante questo impianto fortemente empirico, i modelli RANS implementati nei moderni codici di calcolo fluidodinamico (come Fluent) costituiscono lo strumento standard dell'ingegneria per la simulazione di flussi turbolenti complessi.

=== Bilancio di energia cinetica del moto medio e della turbolenza

Le equazioni evolutive dell'energia si ottengono con lo stesso procedimento visto per l'energia meccanica nei fluidi viscosi, dove per il moto istantaneo si era ricavato:
$
  partial / (partial t) (rho u^2 / 2) + u_j partial / (partial x_j) (rho u^2 / 2) = - partial / (partial x_j) (p u_j - u_i tau_(i j)) - cal(D), quad cal(D) = 2 mu D_(i j) D_(i j)
$

Moltiplicando scalarmente l'equazione RANS per la velocità media $overline(u)_i$ si ottiene l'equazione dell'energia cinetica del *moto medio*:
$
  overline(u)_i (rho (D overline(u)_i) / (D t)) &= overline(u)_i (- (partial overline(p)) / (partial x_i) + (partial overline(tau)_(i j)) / (partial x_j) - partial / (partial x_j) (rho overline(u'_i u'_j))) \
  rho D / (D t) (overline(u)_i^2 / 2) &= - partial / (partial x_j) (overline(u)_j overline(p) + rho overline(u)_i thin overline(u'_i u'_j)) + mu (partial^2) / (partial x_j^2) (overline(u)_i^2 / 2) - cal(D)_m - P
$
dove compaiono la dissipazione viscosa diretta del moto medio e il termine di *produzione* di energia turbolenta:
$
  cal(D)_m = mu ((partial overline(u)_i) / (partial x_j))^2, quad P = - rho overline(u'_i u'_j) (partial overline(u)_i) / (partial x_j)
$

Seguendo i tre passaggi descritti sopra (equazione delle fluttuazioni, moltiplicazione per $u'_i$, media) si ottiene invece l'equazione di bilancio dell'*energia cinetica turbolenta*:
$
  partial / (partial t) (rho k_t) + partial / (partial x_j) (rho k_t overline(u)_j) &= - rho overline(u'_i u'_j) (partial overline(u)_i) / (partial x_j) - rho epsilon \
  &quad + partial / (partial x_k) (- 1 / 2 rho overline(u'_i u'_i u'_k) - overline(p' u'_k) + overline(u'_i tau'_(i k)))
$
in cui compaiono la produzione $P$, la dissipazione $rho epsilon$ e, sotto il segno di divergenza, i termini di trasporto che contengono le correlazioni triple.

#nota[
  *Significato fisico della produzione.* Il termine $P$ compare con segno opposto nelle due equazioni: è energia sottratta al moto medio e ceduta alle fluttuazioni. Nel flusso di taglio $overline(u)_1 (x_2)$ visto sopra, con $overline(u'_1 u'_2) < 0$ e $(partial overline(u)_1) slash (partial x_2) > 0$, risulta
  $ P = - rho overline(u'_1 u'_2) (partial overline(u)_1) / (partial x_2) > 0 $
  cioè $P$ rappresenta il trasferimento di energia cinetica dal flusso medio al moto turbolento, che la cascata energetica porta poi fino alla dissipazione viscosa $epsilon$ alle piccole scale.
]

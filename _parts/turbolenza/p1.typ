#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Turbolenza

== Segnale di velocità e analisi spettrale di Fourier

Per introdurre la dinamica dei flussi turbolenti riprendiamo il caso di un cilindro circolare di diametro $D$ investito da una corrente uniforme e stazionaria di velocità $U_infinity$. Quando il numero di Reynolds raggiunge valori attorno a $"Re" approx 40$–$42$, la scia a valle del cilindro diventa instabile e i vortici si distaccano in modo alternato dai due lati del corpo, con vorticità di segno opposto.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Se posizioniamo un anemometro in un punto $P$ all'interno della scia e registriamo una componente della velocità $u(t)$ in funzione del tempo, osserviamo un segnale puramente sinusoidale. Tale andamento è caratterizzato da un periodo $T_0$, da una frequenza $f_0 = 1 \/ T_0$, da una frequenza angolare $omega_0 = 2 pi f_0$ e da un angolo di fase $phi$ che determina la traslazione del segnale rispetto all'origine dei tempi.
  ],
  [
    #fig-safe(include "../../figs/meccanica_dei_fluidi-c10-p1-01.typ") /* figura meccanica_dei_fluidi-c10-p1-01: 1. Scopo: mostrare il distacco alternato di vortici a valle di un cilindro a Re circa 40,  */
  ],
)

In termini analitici, la componente oscillatoria del segnale nel punto $P$ può essere scritta nella forma:

$
u(t) = A(omega_0) sin(omega_0 t + phi)
$

dove $A(omega_0)$ indica l'ampiezza dell'oscillazione associata alla frequenza angolare $omega_0 = 2 pi f_0 = 2 pi \/ T_0$.

Per caratterizzare segnali più complessi si ricorre alla *trasformata di Fourier*, che consente di effettuare l'*analisi spettrale* del segnale. Il principio concettuale è che qualsiasi segnale temporale $u(t)$ può essere rappresentato come somma (sovrapposizione) di componenti sinusoidali aventi frequenze e ampiezze diverse. La trasformata di Fourier nello spazio delle frequenze (un'operazione analoga si può eseguire nello spazio delle lunghezze d'onda) associa al segnale $u(t)$ una funzione continua della frequenza angolare $omega$:

$
hat(u)(omega) = 1 / (2 pi) integral_(-infinity)^(+infinity) u(t) e^(-i omega t) dif t
$

Il modulo di $hat(u)(omega)$, che indichiamo sinteticamente con l'ampiezza spettrale $A(omega)$, misura l'ampiezza della componente armonica presente nel segnale alla frequenza $omega$.

Un esempio immediato è fornito dal segnale acustico di un'orchestra: lo spettro di frequenze si estende dai toni bassi fino agli acuti, e un equalizzatore ne mostra istante per istante una versione discretizzata in bande di frequenza (bassi, medi, alti) che evidenzia come è ripartita l'energia sonora. In acustica questa rappresentazione riflette fedelmente la fisica del fenomeno, poiché la propagazione delle onde sonore è un *fenomeno lineare* governato dal principio di sovrapposizione degli effetti: le diverse tracce armoniche si sommano senza interagire non linearmente tra loro.

La stessa tecnica viene applicata estensivamente anche ai flussi turbolenti, che sono però sistemi fortemente *non lineari*. In tal caso lo spettro di Fourier rimane uno strumento diagnostico potentissimo per descrivere la distribuzione dell'energia sulle diverse frequenze, ma occorre tenere presente che le componenti armoniche in cui il segnale viene scomposto *non* sono fisicamente indipendenti, bensì interagiscono tra loro attraverso la non linearità del moto.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Applicando l'analisi di Fourier al segnale puramente sinusoidale misurato nella scia del cilindro a $"Re" approx 40$, una sola sinusoide è sufficiente a rappresentare l'intero segnale. Lo spettro di Fourier si riduce pertanto a una singola *riga spettrale* di ampiezza $A$ localizzata in corrispondenza della frequenza angolare fondamentale $omega_0 = 2 pi f_0$.
  ],
  [
    #fig-safe(include "../../figs/meccanica_dei_fluidi-c10-p1-02.typ") /* figura meccanica_dei_fluidi-c10-p1-02: 1. Scopo: illustrare lo spettro di Fourier di un segnale puramente sinusoidale come singol */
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

Verificando le dimensioni fisiche, $[f_0] = "s"^(-1)$, $[D] = "m"$ e $[U_infinity] = "m"\/"s"$, si conferma che $"St"$ è una frequenza adimensionale. Per la scia a valle di un cilindro (e più in generale di un corpo tozzo), il numero di Strouhal varia pochissimo al variare del numero di Reynolds e si mantiene attorno a:

$
"St" approx 0.2
$

con lievi scostamenti (tipicamente nell'intervallo $0.16$–$0.2$) dipendenti dalla geometria del corpo. Questa sostanziale invarianza rispetto alla scala ha un'immediata ricaduta pratica: noto il diametro $D$ del corpo, misurando la frequenza dominante $f_0$ nella scia è possibile risalire alla velocità della corrente $U_infinity$, e viceversa (per esempio per stimare la frequenza di distacco dei vortici nella scia atmosferica a valle di un vulcano di diametro noto).

== Transizione, molteplicità di scale e cascata energetica

Aumentando il numero di Reynolds oltre la soglia di prima instabilità, i vortici principali nella scia iniziano a sfrangiarsi e compaiono vortici di dimensioni progressivamente minori accanto alle strutture di grande scala. Di conseguenza, il segnale $u(t)$ registrato nel punto $P$ non è più una singola sinusoide, ma si arricchisce rapidamente di nuove componenti spettrali a frequenze più elevate rispetto a $f_0$: l'interazione non lineare nel termine convettivo accoppia le componenti esistenti e genera armoniche di frequenza superiore.

Procedendo verso numeri di Reynolds ancora maggiori, il numero di frequenze attive cresce fino a perdere la distinzione tra singole righe: si passa da uno *spettro discreto* a uno *spettro continuo*. In questo regime la frequenza fondamentale $omega_0$ imposta dalla geometria di grande scala $D$ permane, ma al di sopra di essa è presente un continuo di frequenze associate a vortici di scala spaziale sempre più piccola. Tanto più piccolo è un vortice, tanto più breve è il tempo del suo passaggio attraverso il sensore e tanto più alta è la frequenza che esso produce nel segnale.

#fig-safe(include "../../figs/meccanica_dei_fluidi-c10-p1-03.typ", caption: [Segnale temporale irregolare di un flusso pienamente turbolento (a sinistra) e corrispondente spettro continuo delle frequenze con troncamento viscoso alle piccole scale (a destra).]) /* figura meccanica_dei_fluidi-c10-p1-03: 1. Scopo: confrontare il segnale temporale irregolare di un flusso pienamente turbolento c */

Nei flussi esterni intorno a corpi tozzi non è possibile stabilire un singolo valore critico del numero di Reynolds che separi nettamente il regime laminare da quello turbolento: la transizione è graduale e l'instabilità compare già a $"Re" approx 40$. Questa situazione contrasta con quanto avviene nei moti interni in condotta, che sono linearmente stabili fino a numeri di Reynolds molto più elevati ($"Re" approx 2000$), dove la transizione alla turbolenza avviene in modo netto.

Le piccole scale nello spettro non si estendono indefinitamente verso frequenze infinite, ma vengono troncate dall'azione della viscosità. Quando i vortici diventano sufficientemente piccoli, essi generano gradienti di velocità molto intensi su distanze ridotte, permettendo agli sforzi viscosi di dissipare la loro energia cinetica trasformandola in calore. Nel complesso, l'energia immessa nella componente fluttuante del campo di moto entra inizialmente nei vortici di grande scala (imposti dalla geometria), viene trasferita a vortici progressivamente più piccoli e infine viene dissipata dalla viscosità alle scale più fini. Questo meccanismo di trasferimento unidirezionale dell'energia dalle grandi alle piccole scale prende il nome di *cascata energetica*.

== Imprevedibilità delle configurazioni istantanee e caos deterministico

Un primo elemento di imprevedibilità è presente già nel regime periodico e ordinato a $"Re" approx 40$. Sebbene la frequenza di oscillazione $f_0$ sia del tutto prevedibile tramite il numero di Strouhal, l'angolo di fase $phi$ è intrinsecamente imprevedibile: ripetendo l'avvio dell'esperimento in galleria del vento a partire da un'origine dei tempi fissata, l'istante esatto in cui l'instabilità si innesca non è controllabile (in modo analogo, nella corda di un violoncello la frequenza di vibrazione è fissata, ma la fase iniziale dipende da perturbazioni microscopiche imponderabili).

In regime pienamente turbolento questa imprevedibilità si amplifica enormemente. Se si ripete lo stesso esperimento nelle medesime condizioni al contorno, misurando la velocità $u(t)$ esattamente nello stesso punto $P$ e allo stesso istante dall'avvio, i segnali ottenuti risultano completamente diversi e irriconducibili l'uno all'altro. Si rompe così il legame univoco tra le condizioni al contorno (anche perfettamente stazionarie) e la configurazione istantanea del campo di moto all'interno del dominio.

Le equazioni che governano la dinamica del fluido rimangono nondimeno le equazioni di continuità e di Navier-Stokes, che sono equazioni *deterministiche*. Tuttavia, in regime turbolento (e in generale appena il termine convettivo non lineare non è più trascurabile, quindi già al di fuori del regime di Stokes $"Re" << 1$) non esiste una soluzione analitica.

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
    #fig-safe(include "../../figs/meccanica_dei_fluidi-c10-p1-04.typ") /* figura meccanica_dei_fluidi-c10-p1-04: 1. Scopo: mostrare che diverse realizzazioni indipendenti dello stesso esperimento turbole */
  ],
)

In particolare, anche la *varianza* $sigma_u^2$ (e quindi la *deviazione standard* $sigma_u$), definita come media temporale dello scarto quadratico dalla media:

$
sigma_u^2 = lim_(T arrow.r infinity) 1 / T integral_0^T (u(t) - overline(u))^2 dif t
$

risulta riproducibile da una realizzazione all'altra.

Questa coesistenza apparentemente paradossale tra un sistema governato da equazioni deterministiche, un comportamento istantaneo totalmente caotico (dovuto all'estrema sensibilità alle perturbazioni più piccole, amplificate dal termine non lineare) e una piena riproducibilità statistica definisce il cosiddetto *caos deterministico*. Il concetto si è affermato tra gli anni Sessanta e Settanta a partire dagli studi di Edward Lorenz, che mostrò come anche sistemi dinamici molto più semplici di un flusso turbolento possano esibire simultaneamente determinismo nelle equazioni e caos nelle traiettorie.

== Trattazione statistica, PDF e ipotesi di ergodicità

La riproducibilità statistica offre la strada per studiare i flussi turbolenti: poiché il campo istantaneo $u(arrow(x), t)$ è imprevedibile, si rinuncia a determinarlo puntualmente e si tratta la velocità in un punto fissato $arrow(x)$ come una *variabile aleatoria*.

Anziché chiedere il valore istantaneo di $u$, si descrive il suo comportamento statistico attraverso la *funzione densità di probabilità* (*PDF*, da _Probability Density Function_), che indichiamo con $f(u)$. Occorre ricordare che tale funzione è definita localmente: cambiando il punto $arrow(x)$ nel dominio fluido, cambiano la PDF e tutti i suoi parametri statistici.

_Nota: in generale anche le grandezze medie possono dipendere lentamente dal tempo qualora il sistema evolva su scale temporali macroscopiche molto più lunghe del tempo di media $T$ (come accade in meteorologia, dove medie orarie evolvono alla scala sinottica). In questo senso l'operazione di media temporale agisce come un filtro che elimina le fluttuazioni con scala temporale inferiore a $T$._

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Per definizione di funzione densità di probabilità, l'integrale di $f(u)$ su un intervallo $[u_0, u_0 + Delta u]$ fornisce la probabilità che la variabile aleatoria $u$ assuma un valore compreso in tale intervallo. Integrando sull'intero asse reale si ottiene la certezza, ovvero la condizione di normalizzazione unitaria.
  ],
  [
    #fig-safe(include "../../figs/meccanica_dei_fluidi-c10-p1-05.typ") /* figura meccanica_dei_fluidi-c10-p1-05: 1. Scopo: illustrare la funzione densità di probabilità f(u) di una componente di velocità */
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
  *Fragilità teorica dell'ipotesi di ergodicità.* L'equivalenza tra medie d'insieme e medie temporali è dimostrata rigorosamente per i sistemi non dissipativi, ma non è affatto dimostrata per i sistemi dissipativi come i flussi turbolenti. Nonostante la debolezza di questo presupposto teorico, l'ipotesi di ergodicità è indispensabile nella pratica sperimentale e ingegneristica.
]

=== Significato fisico di media e varianza: energia cinetica turbolenta

Nel quadro statistico basato sui primi due momenti, il campo di velocità mediato $overline(arrow(u))$ ha un'interpretazione immediata: rappresenta il trasporto medio, cioè la traslazione media dei volumi di fluido.

Per interpretare fisicamente la varianza delle fluttuazioni, consideriamo le tre componenti della velocità fluttuante $u'_1$, $u'_2$, $u'_3$. La semisomma delle loro varianze definisce l'*energia cinetica turbolenta* per unità di massa (indicata con $k$ o con l'acronimo inglese *TKE*, _Turbulent Kinetic Energy_):

$
k = 1 / 2 (overline(u'_1^2) + overline(u'_2^2) + overline(u'_3^2)) = 1 / 2 overline(u'_i u'_i)
$

Moltiplicando per la densità $rho$, la quantità $rho k = 1 / 2 rho overline(u'_i u'_i)$ rappresenta l'energia cinetica per unità di volume associata al moto fluttuante del campo turbolento.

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
  *Decorrelazione e indipendenza statistica.* Due variabili completamente decorrelate (statisticamente indipendenti) hanno necessariamente coefficiente di correlazione nullo ($R_(a b) = 0$). Tuttavia l'implicazione inversa non è valida in generale: un coefficiente di correlazione pari a zero non implica necessariamente che le due variabili siano statisticamente indipendenti.
]

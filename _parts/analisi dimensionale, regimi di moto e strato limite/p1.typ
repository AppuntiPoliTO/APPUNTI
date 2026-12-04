#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Analisi dimensionale, regimi di moto e strato limite

== Determinazione del coefficiente di resistenza

Nello studio del flusso uniforme e stazionario di un fluido newtoniano incomprimibile attorno a una sfera o a un cilindro di diametro $D$, l'analisi procede lungo due direttrici: la descrizione fenomenologica della struttura del campo di moto e la determinazione quantitativa della forza di resistenza aerodinamica $F_D$. Dal teorema $Pi$ di Buckingham, il coefficiente di resistenza aerodinamico $C_D$ dipende unicamente dal numero di Reynolds $"Re" = rho U_infinity D \/ mu$, dove $U_infinity$ è la velocità della corrente indisturbata, $rho$ la densità e $mu$ la viscosità dinamica del fluido.

Per tracciare la curva $C_D ("Re")$ nei diversi regimi di moto si dispone di due strategie complementari: la determinazione sperimentale (o numerica) diretta e, nei limiti asintotici in cui le equazioni del moto diventano trattabili, la soluzione teorica analitica.

=== Approccio sperimentale e limiti operativi

Per via sperimentale, si misura la forza $F_D$ esercitata sul corpo al variare della velocità incidente $U_infinity$, del diametro $D$ e, nei limiti consentiti dall'impianto, delle proprietà del fluido $rho$ e $mu$ (impiegando aria in galleria del vento oppure acqua in un canale idrodinamico). In alternativa, l'approccio numerico affronta il medesimo problema discretizzando le equazioni di Navier-Stokes alle differenze finite, ai volumi finiti o agli elementi finiti.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Affinché la misura rappresenti un corpo immerso in un dominio fluido illimitato, il cilindro o la sfera di diametro $D$ deve occupare soltanto una piccola frazione della sezione della galleria del vento di larghezza $W$. Se il modello è troppo grande rispetto al condotto, tra esso e le pareti laterali si genera un restringimento di sezione (*effetto Venturi*) che accelera localmente la corrente e altera $F_D$: si misura allora la resistenza in un canale confinato anziché in campo uniforme indefinito.
  ],
  [
    #fig-safe(include "../../figs/meccanica_dei_fluidi-c8-p1-01.typ") /* figura meccanica_dei_fluidi-c8-p1-01: 1. Scopo: illustrare l'effetto di bloccaggio (effetto Venturi) quando il corpo occupa una  */
  ],
)

Occorre inoltre ricordare che $C_D$ è una proprietà tanto della geometria del corpo quanto del campo di moto incidente. Se il flusso in ingresso non è uniforme — ad esempio se il corpo è investito da una scia asimmetrica — l'intero campo attorno all'ostacolo cambia e può insorgere anche una forza trasversale di portanza non nulla. Per isolare la risposta intrinseca della geometria, la corrente incidente deve quindi essere uniforme e avere un tasso di turbolenza tendente a zero.

#nota[
  *Dipendenza dal campo incidente.* Il coefficiente di resistenza $C_D$ non è una costante puramente geometrica del corpo, ma una proprietà del campo di moto che si instaura attorno a esso: variando le condizioni della corrente incidente (uniformità, turbolenza o confinamento laterale) varia anche $C_D$.
]

L'intervallo di numeri di Reynolds riproducibile in laboratorio presenta limiti sia superiori sia inferiori:
- *limite superiore:* le gallerie del vento ordinarie operano fino a velocità di $30 div 40 "m"\/"s"$, raggiungendo con modelli di dimensioni fino all'ordine del metro (in aria con viscosità cinematica $nu tilde.op 10^(-5) "m"^2\/"s"$) valori di $"Re" tilde.op 10^6 div 10^7$. In impianti speciali che raggiungono o superano $100 "m"\/"s"$, $U_infinity$ non è più piccola rispetto alla velocità del suono $c$ e occorre includere il numero di Mach $"Ma" = U_infinity \/ c$ per descrivere gli effetti di comprimibilità;
- *limite inferiore:* in galleria del vento è difficile scendere a bassi numeri di Reynolds. In aria ($nu tilde.op 10^(-5) "m"^2\/"s"$) alla velocità di $U_infinity = 1 "m"\/"s"$, un cilindro di diametro $D = 10 "cm"$ dà $"Re" tilde.op 10^4$, con $D = 1 "cm"$ si ottiene $"Re" tilde.op 10^3$ e persino con un filo sottile di $D = 1 "mm"$ si rimane attorno a $"Re" tilde.op 10^2$. Abbassando ulteriormente $U_infinity$ per attenuare i termini inerziali, emergono facilmente moti termici spuri di galleggiamento (*buoyancy*) dovuti a piccole stratificazioni o a riscaldamenti dell'impianto che falsano la misura.

Di conseguenza, l'indagine sperimentale e la simulazione numerica diretta coprono efficacemente l'intervallo compreso tra $"Re" tilde.op 10^2$ e $"Re" tilde.op 10^6 div 10^7$.

=== Limite viscoso di Stokes per $"Re" -> 0$

Per numeri di Reynolds tendenti a zero esiste invece una celebre soluzione teorica analitica, dovuta a Stokes. Poiché in questo limite la dinamica è interamente governata dagli effetti viscosi, il problema viene formulato adottando scale diffusive anziché inerziali: la forza di resistenza sulla sfera di raggio $R = D \/ 2$ viene quindi adimensionalizzata tramite la scala viscosa $mu U_infinity R$, definendo il parametro adimensionale $K$:

$ K = (F_D) / (mu U_infinity R) = 6 pi $

Nel limite $"Re" -> 0$, la dipendenza da $"Re"$ scompare e il parametro $K$ assume per la sfera il valore costante $6 pi$, ossia $F_D = 6 pi mu U_infinity R = 3 pi mu U_infinity D$.

Per evitare di mantenere due abachi separati — uno per il limite viscoso in termini di $K$ e uno per gli alti numeri di Reynolds in termini di $C_D$ — traduciamo il risultato di Stokes in termini del coefficiente $C_D$. Uguagliando l'espressione viscosa della forza alla definizione di $C_D$ basata sull'area frontale della sfera $A = pi D^2 \/ 4$:

$ 1 / 2 rho U_infinity^2 (pi D^2) / 4 C_D = 3 pi mu U_infinity D $

Esplicitando $C_D$ rispetto al numero di Reynolds $"Re" = rho U_infinity D \/ mu$, otteniamo la legge di Stokes nel piano $( "Re", C_D )$:

$ C_D = (24 mu) / (rho U_infinity D) = 24 / "Re" $

#fig-safe(include "../../figs/meccanica_dei_fluidi-c8-p1-02.typ", caption: [Confronto in scala bilogaritmica tra la legge di Stokes $C_D = 24 \/ "Re"$ e l'andamento sperimentale per una sfera ai bassi numeri di Reynolds.]) /* figura meccanica_dei_fluidi-c8-p1-02: 1. Scopo: mostrare l'andamento della legge teorica di Stokes in coordinate bilogaritmiche  */

In scala bilogaritmica, $C_D = 24 \/ "Re"$ rappresenta una retta di pendenza $-1$. Sebbene sia derivata rigorosamente nel limite $"Re" -> 0$, questa soluzione mostra una notevole robustezza e mantiene un accordo eccellente con i dati sperimentali fino a $"Re" approx 1$. Già per $"Re" = 2 div 3$, tuttavia, i punti sperimentali iniziano a discostarsi verso l'alto rispetto alla retta teorica.

La ragione fisica dello scostamento risiede nella transizione della struttura del campo di moto attorno all'ostacolo: fino a $"Re" approx 1$ gli effetti viscosi dominano e le linee di corrente appaiono quasi simmetriche tra monte e valle (pur senza esserlo esattamente, altrimenti la forza di resistenza sarebbe nulla). Quando $"Re" > 1$ (nell'intervallo $"Re" = 1 div 10$), i termini inerziali convettivi delle equazioni di Navier-Stokes iniziano a prendere il sopravvento sulla diffusione viscosa: la simmetria monte-valle si rompe e a valle del corpo si formano *bolle di ricircolazione*.

== Origine fisica dello strato limite

Quando il numero di Reynolds supera l'unità e continua a crescere, il trasporto convettivo tende a dominare sulla diffusione viscosa in una porzione sempre più estesa del campo di moto. Ciò nonostante, gli effetti della viscosità non possono mai essere eliminati ovunque nel dominio fluido. Lontano dal corpo la corrente conserva la velocità indisturbata $U_infinity$, mentre sulla superficie solida la condizione di aderenza (*no-slip*) impone velocità nulla.

Tra la parete e la corrente esterna deve dunque necessariamente esistere una sottile regione adiacente alla parete, detta *strato limite*, nella quale la velocità varia rapidamente da zero fino a $U_infinity$, generando un intenso gradiente trasversale. Poiché qualunque flusso di natura diffusiva — tanto gli sforzi viscosi nella quantità di moto quanto il flusso termico nella legge di Fourier — è proporzionale al gradiente, all'interno dello strato limite gli effetti viscosi risultano fortemente amplificati e rimangono sempre confrontabili con quelli inerziali, per quanto grande sia $"Re"$.

Il concetto di strato limite è generale e si applica a corpi di qualsiasi forma, fino alla scala geofisica dello *strato limite atmosferico*. Quest'ultimo costituisce la fascia inferiore dell'atmosfera (spessa $150 div 300 "m"$ nei periodi invernali stabili e fino a $2000 div 3000 "m"$ in estate) entro la quale sono concentrati i gradienti di velocità e rimangono confinati gli inquinanti sotto il bordo superiore dello strato. Nel comportamento aerodinamico dei corpi immersi, inoltre, la dinamica della scia a valle è governata proprio dall'evoluzione dello strato limite sulla parete e dal suo eventuale distacco lungo le superfici curve.

=== Flusso su lastra piana e diffusione molecolare

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Per eliminare gli effetti geometrici legati alla curvatura del corpo, consideriamo una lastra piana di lunghezza $L$ e spessore infinitesimo, investita da una corrente bidimensionale uniforme $arrow(u) = (U_infinity, 0)$. Poniamo l'origine al bordo d'attacco, l'asse $x$ lungo la lastra e l'asse $y$ normale alla parete. Lontano dalla lastra la corrente prosegue indisturbata a velocità $U_infinity$, mentre a parete ($y = 0$) l'aderenza impone $u = 0$. Tracciando i profili di velocità $u (x, y)$ in sezioni successive a valle del bordo d'attacco, lo spessore della zona rallentata aumenta progressivamente lungo $x$.
  ],
  [
    #fig-safe(include "../../figs/meccanica_dei_fluidi-c8-p1-03.typ") /* figura meccanica_dei_fluidi-c8-p1-03: 1. Scopo: mostrare lo sviluppo dello strato limite su una lastra piana con i profili di ve */
  ],
)

Poiché la corrente incidente $arrow(u) = (U_infinity, 0)$ non possiede in ingresso alcuna componente verticale di velocità, ci si chiede quale meccanismo fisico trasmetta in seno al fluido l'informazione della presenza della lastra, cioè il deficit di quantità di moto imposto a parete. Questo trasferimento trasversale è operato dagli effetti viscosi: la *viscosità cinematica* $nu$ rappresenta infatti il *coefficiente di diffusione molecolare della quantità di moto*.

Le molecole del fluido, nel loro moto termico caotico su scale microscopiche dell'ordine del cammino libero medio, urtano la parete solida assumendo velocità media longitudinale nulla e rimbalzano verso gli strati sovrastanti più rapidi, rallentandoli tramite scambi di quantità di moto (come una persona ferma che entra in un corridoio affollato e crea un rallentamento nel flusso di chi avanza). Poiché questo processo diffusivo avviene su scale molecolari ed è lento rispetto al tempo caratteristico convettivo $L \/ U_infinity$ con cui il fluido percorre la lastra, procedendo verso valle (a $x$ crescente) il deficit di quantità di moto si propaga a distanze $y$ sempre maggiori.

Per caratterizzare l'estensione trasversale della regione perturbata si definisce lo *spessore dello strato limite* $delta (x)$ come la coordinata normale alla parete alla quale la velocità longitudinale raggiunge il $95\%$ o il $99\%$ della velocità indisturbata:

$ u (x, delta_(95)) = 0.95 thin U_infinity quad "oppure" quad u (x, delta_(99)) = 0.99 thin U_infinity $

L'osservazione sperimentale mostra che, anche in corrispondenza del bordo d'uscita ($x = L$) dove lo strato limite raggiunge il proprio massimo sviluppo, il suo spessore resta inferiore alla lunghezza $L$ della lastra di diversi ordini di grandezza:

$ delta << L $

Questa netta *separazione di scale* consente di semplificare drasticamente le equazioni di Navier-Stokes all'interno dello strato limite.

== Equazioni di Prandtl (approssimazione di strato limite)

Seguendo un procedimento analogo a quello dell'approssimazione di Stokes per $"Re" -> 0$, utilizziamo la separazione di scale $delta << L$ per eseguire un'analisi degli ordini di grandezza dei termini nelle equazioni di Navier-Stokes e ottenere un sistema risolvibile analiticamente.

Assumiamo le seguenti ipotesi:
- moto bidimensionale nel piano $(x, y)$ con componenti di velocità $(u, v)$, in regime stazionario ($partial \/ partial t = 0$);
- fluido newtoniano incomprimibile a densità costante ($rho = "cost"$, $nu = mu \/ rho$);
- forze di volume trascurabili (o assorbite nella pressione motrice);
- separazione di scale $delta << L$, con $L$ scala longitudinale lungo $x$ e $delta$ scala trasversale lungo $y$;
- scala della velocità longitudinale $u$ pari a $U_infinity$.

=== Analisi dell'equazione di continuità

Scriviamo l'equazione di continuità bidimensionale per fluido incomprimibile:

$ (partial u) / (partial x) + (partial v) / (partial y) = 0 $

Approssimando le derivate parziali con i rapporti incrementali caratteristici ($Delta u$ su $Delta x$, $Delta v$ su $Delta y$), assegniamo le scale longitudinali ($Delta u tilde.op U_infinity$, $Delta x tilde.op L$) e trasversali ($Delta v tilde.op V$, $Delta y tilde.op delta$), dove $V$ indica la scala della componente convettiva verticale della velocità dentro lo strato limite. Affinché i due termini possano bilanciarsi e dare somma nulla, devono avere lo stesso ordine di grandezza:

$ (U_infinity) / L tilde.op V / delta $

Isolando la scala della velocità verticale $V$, otteniamo:

$ V tilde.op U_infinity delta / L << U_infinity $

La separazione di scale $delta << L$ impone dunque una netta separazione tra le intensità delle due componenti della velocità: all'interno dello strato limite la componente trasversale $v$ è molto più piccola di $U_infinity$.

=== Analisi della componente longitudinale del moto

Consideriamo ora la prima componente (direzione $x$) dell'equazione di Navier-Stokes stazionaria:

$ u (partial u) / (partial x) + v (partial u) / (partial y) = - 1 / rho (partial p) / (partial x) + nu ( (partial^2 u) / (partial x^2) + (partial^2 u) / (partial y^2) ) $

Valutiamo l'ordine di grandezza di ciascun termine sostituendo le scale trovate ($u tilde.op U_infinity$, $v tilde.op V tilde.op U_infinity delta \/ L$, $Delta x tilde.op L$, $Delta y tilde.op delta$):
- il primo termine convettivo ha ordine $u (partial u \/ partial x) tilde.op U_infinity (U_infinity \/ L) = U_infinity^2 \/ L$;
- il secondo termine convettivo ha ordine $v (partial u \/ partial y) tilde.op (U_infinity delta \/ L) (U_infinity \/ delta) = U_infinity^2 \/ L$, quindi entrambi i termini convettivi condividono la medesima scala;
- il termine di diffusione viscosa longitudinale ha ordine $nu (partial^2 u \/ partial x^2) tilde.op nu U_infinity \/ L^2$;
- il termine di diffusione viscosa trasversale ha ordine $nu (partial^2 u \/ partial y^2) tilde.op nu U_infinity \/ delta^2$.

Poiché $delta << L$, segue a maggior ragione $delta^2 << L^2$ e dunque:

$ nu (U_infinity) / L^2 << nu (U_infinity) / delta^2 $

Il termine diffusivo longitudinale $nu (partial^2 u \/ partial x^2)$ è quindi trascurabile rispetto a quello trasversale $nu (partial^2 u \/ partial y^2)$ e può essere eliminato dal bilancio.

Per definizione fisica di strato limite, al suo interno gli effetti convettivi e gli effetti diffusivi viscosi trasversali devono essere dello stesso ordine di grandezza. Uguagliando le rispettive scale otteniamo:

$ (U_infinity^2) / L tilde.op nu (U_infinity) / delta^2 $

Semplifichiamo $U_infinity$ e dividiamo entrambi i membri per $U_infinity L$, moltiplicando per $delta^2 \/ L$:

$ delta^2 / L^2 tilde.op nu / (U_infinity L) = 1 / ("Re"_L) $

dove $"Re"_L = U_infinity L \/ nu$ è il numero di Reynolds riferito alla lunghezza $L$ della lastra. Estraendo la radice quadrata si ricava la legge di scala dello spessore dello strato limite:

$ delta / L tilde.op "Re"_L^(-1\/2) $

#nota[
  *Spessore dello strato limite e numero di Reynolds.* La legge $delta \/ L tilde.op "Re"_L^(-1\/2)$ esprime quantitativamente la competizione tra convezione e diffusione viscosa: più grande è il numero di Reynolds, più sottile è lo strato limite rispetto alla lunghezza del corpo. All'aumentare di $"Re"_L$, il trasporto convettivo confina la diffusione molecolare in una fascia adiacente alla parete via via più ridotta.
]

Possiamo infine stimare la scala $Delta p_x$ delle variazioni di pressione in direzione longitudinale $x$ sull'estensione $L$. Confrontando il termine di pressione con la scala dei termini convettivi (o equivalentemente con quella dei termini diffusivi trasversali, che hanno il medesimo ordine):

$ (Delta p_x) / (rho L) tilde.op (U_infinity^2) / L quad ==> quad Delta p_x tilde.op rho U_infinity^2 $

Le variazioni longitudinali di pressione nello strato limite scalano dunque con la pressione dinamica $rho U_infinity^2$.

=== Analisi della componente trasversale e sistema di Prandtl

Passiamo ora alla seconda componente (direzione $y$) dell'equazione di Navier-Stokes stazionaria:

$ u (partial v) / (partial x) + v (partial v) / (partial y) = - 1 / rho (partial p) / (partial y) + nu ( (partial^2 v) / (partial x^2) + (partial^2 v) / (partial y^2) ) $

Stimiamo l'ordine di grandezza dei termini inerziali utilizzando la scala verticale $V tilde.op U_infinity delta \/ L$:

$ u (partial v) / (partial x) tilde.op U_infinity (U_infinity delta \/ L) / L = (U_infinity^2 delta) / L^2, quad v (partial v) / (partial y) tilde.op (U_infinity delta \/ L)^2 / delta = (U_infinity^2 delta) / L^2 $

Entrambi i termini convettivi lungo $y$ condividono quindi l'ordine di grandezza $U_infinity^2 delta \/ L^2$. Indicando con $Delta p_y$ la scala delle variazioni di pressione attraverso lo spessore $delta$ dello strato limite, e ricordando che i termini viscosi hanno per definizione la stessa scala di quelli inerziali, l'equilibrio con il gradiente trasversale di pressione fornisce:

$ (Delta p_y) / (rho delta) tilde.op (U_infinity^2 delta) / L^2 $

Portando $rho$ e $delta$ a secondo membro si ottiene la scala delle variazioni verticali di pressione:

$ Delta p_y tilde.op rho U_infinity^2 (delta / L)^2 $

Confrontando $Delta p_y$ con la scala delle variazioni longitudinali $Delta p_x tilde.op rho U_infinity^2$, troviamo:

$ (Delta p_y) / (Delta p_x) tilde.op (delta / L)^2 << 1 $

Poiché tutti i termini della seconda equazione di bilancio della quantità di moto stanno nel medesimo rapporto $(delta \/ L)^2$ rispetto ai termini dell'equazione longitudinale, l'intera equazione lungo $y$ risulta di ordine trascurabile rispetto a quella lungo $x$. In particolare, il gradiente verticale di pressione può essere posto identicamente nullo:

$ (partial p) / (partial y) = 0 quad ==> quad p = p (x) $

Fisicamente ciò significa che la pressione non varia attraverso lo spessore dello strato limite, ma resta costante lungo la normale alla parete ed è imposta direttamente dalla corrente esterna.

Raccogliendo i risultati ottenuti per la continuità e per le due componenti del moto, si perviene al sistema delle *equazioni di Prandtl* per lo strato limite stazionario bidimensionale:

$
  cases(
    (partial u) / (partial x) + (partial v) / (partial y) = 0,
    u (partial u) / (partial x) + v (partial u) / (partial y) = - 1 / rho (dif p) / (dif x) + nu (partial^2 u) / (partial y^2),
    (partial p) / (partial y) = 0
  )
$

Riscritte mediante opportune variabili di similarità, le equazioni di Prandtl consentono di determinare analiticamente il profilo di velocità all'interno dello strato limite su lastra piana.

== Ripresa del disco di carta sotto la bobina: ruolo degli effetti viscosi

Riprendiamo l'esercizio del disco di carta mantenuto sospeso sotto una bobina soffiando aria nel condotto verticale centrale. L'aria defluisce radialmente nella sottile intercapedine tra il piano inferiore della bobina e il disco di carta, di spessore $h$ molto inferiore all'estensione radiale del meato ($h << r_2 - r_1$): siamo dunque nuovamente in presenza di una netta separazione di scale.

Nel modello ideale studiato in precedenza tramite il teorema di Bernoulli, si era assunto un profilo di velocità uniforme attraverso l'altezza $h$ del canale, trascurando gli effetti viscosi. Tale modello forniva una forza aerodinamica di sollevamento (portanza) $F (h) prop 1 \/ h^2$. Confrontando $F (h)$ con la forza peso costante $P$ del disco si individuava una posizione di equilibrio ($F = P$), che risultava tuttavia *instabile*: a una riduzione di $h$ corrispondeva una crescita di $F$ che risucchiava il disco contro la bobina (con divergenza non fisica per $h -> 0$), mentre a un aumento di $h$ corrispondeva un calo di $F$ che faceva cadere la carta.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Se invece si includono gli effetti viscosi all'interno dell'intercapedine sottile di altezza $h$, sulle due pareti affacciate si sviluppano due strati limite distinti: uno aderente alla faccia inferiore della bobina e uno alla faccia superiore del disco di carta. Procedendo radialmente verso l'uscita, entrambi gli strati limite crescono progressivamente fino a congiungersi e occupare l'intera altezza $h$ del meato, esattamente come avviene nel moto sviluppato in una condotta.
  ],
  [
    #fig-safe(include "../../figs/meccanica_dei_fluidi-c8-p1-04.typ") /* figura meccanica_dei_fluidi-c8-p1-04: 1. Scopo: mostrare la formazione dei due strati limite sulle pareti superiore e inferiore  */
  ],
)

In questo regime il flusso radiale è descritto dalle equazioni di Prandtl anziché dal modello ideale di Bernoulli. Quando la distanza $h$ diventa piccola, la soluzione viscosa per la pressione — e quindi per la forza risultante $F (h)$ — si discosta sensibilmente dalla curva $1 \/ h^2$: al tendere di $h$ a zero la dissipazione viscosa frena il deflusso nel meato e la forza aerodinamica, dopo aver raggiunto un massimo, decresce fino ad annullarsi per $h -> 0$.

#fig-safe(include "../../figs/meccanica_dei_fluidi-c8-p1-05.typ", caption: [Forza aerodinamica $F$ in funzione dell'altezza del canale $h$: confronto tra il modello ideale di Bernoulli e la soluzione viscosa di Prandtl rispetto al peso $P$ del disco.]) /* figura meccanica_dei_fluidi-c8-p1-05: 1. Scopo: confrontare la curva ideale di Bernoulli ($F prop 1 / h^2$) con la curva viscosa */

L'intersezione tra la curva viscosa di Prandtl e la retta orizzontale del peso $P$ lungo il ramo ascendente ($dif F \/ dif h > 0$, per piccoli valori di $h$) individua una nuova configurazione di equilibrio $h_"eq"$, che è *stabile* ed è proprio quella osservata nell'esperimento:
- se un aumento momentaneo del soffio fa superare al sollevamento aerodinamico la forza peso ($F > P$), il disco sale riducendo l'altezza $h$; sul ramo ascendente la diminuzione di $h$ comporta una riduzione della forza aerodinamica $F$, riportando il disco alla posizione di equilibrio iniziale;
- se al contrario un calo del soffio porta temporaneamente la forza al di sotto del peso ($F < P$), il disco scende aumentando $h$; sul ramo ascendente l'aumento di $h$ fa crescere la forza aerodinamica $F$ fino a riequilibrare il peso.


#image("../../images/p1/fig__parts_analisi_dimensionale_regimi_di_moto_e_strato_limite_p1_8912.png", width: 75%)



#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Distacco dello strato limite e formazione dei ricircoli

Lo strumento concettuale dello strato limite permette di comprendere l'evoluzione del campo di moto attorno a un cilindro o a una sfera al crescere del numero di Reynolds oltre l'unità. Per $"Re" << 1$ la viscosità domina in tutto il dominio fluido e non esiste alcuno strato limite; per $"Re" > 1$, invece, la convezione prevale nella maggior parte del campo e gli effetti diffusivi viscosi restano confinati in una regione sottile adiacente alla parete.

=== Gradiente di pressione favorevole e avverso

Per analizzare come l'insorgenza dello strato limite conduca alla formazione delle regioni di ricircolo a valle del corpo, assumiamo come riferimento la soluzione del campo di moto a potenziale attorno a un cilindro (o a una sfera) di raggio $a$, descritta in funzione dell'angolo $theta$ misurato dal punto di ristagno anteriore ($theta = 0$) fino al punto di ristagno posteriore ($theta = pi$).

#grid(
  columns: (1.1fr, 0.9fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Nel campo di moto a potenziale, governato dal teorema di Bernoulli, la distribuzione di pressione $p (theta)$ sulla superficie del corpo è simmetrica tra monte e valle:
    - a $theta = 0$ (ristagno a monte): $p = p_"max"$ e velocità minima;
    - a $theta = pi \/ 2$ (sommità): $p = p_"min"$ e velocità massima;
    - a $theta = pi$ (ristagno a valle): $p = p_"max"$ e velocità minima.

    Introducendo una coordinata curvilinea $x$ lungo la parete a partire da $theta = 0$, la faccia sopravento ($0 < theta < pi \/ 2$) è caratterizzata da un *gradiente di pressione favorevole* ($partial p \/ partial x < 0$), mentre la faccia sottovento ($pi \/ 2 < theta < pi$) è sottoposta a un *gradiente di pressione avverso* ($partial p \/ partial x > 0$).
  ],
  [
    #fig-safe(include "../../figs/meccanica_dei_fluidi-c8-p2-01.typ") /* figura meccanica_dei_fluidi-c8-p2-01: 1. Scopo: collegare la geometria del cilindro investito da corrente uniforme alla distribu */
  ],
)

Come ricavato dall'analisi di scala delle equazioni di Prandtl, la pressione attraverso lo spessore dello strato limite rimane costante ($partial p \/ partial y approx 0$) ed è imposta dal campo di moto esterno, mentre le sue variazioni longitudinali scalano con la pressione dinamica:

$
Delta p tilde.op rho U_infinity^2
$

Di conseguenza, al crescere della velocità indisturbata $U_infinity$ (e quindi del numero di Reynolds), l'intensità del gradiente di pressione lungo la superficie aumenta quadraticamente con $U_infinity$: esso spinge più energicamente il fluido nella regione sopravento, ma lo contrasta con forza crescente nella regione sottovento.

=== Inversione del moto, distacco e bolle di ricircolo

Nella porzione a monte ($0 < theta < pi \/ 2$), lo strato limite si sviluppa da una pressione alta verso una pressione bassa: il gradiente di pressione favorevole sostiene il moto e mantiene lo strato limite aderente alla parete. Superata la sommità del corpo ($theta > pi \/ 2$), il fluido nello strato limite si trova invece ad avanzare verso pressioni crescenti: il gradiente di pressione avverso si oppone al moto e rallenta progressivamente le particelle fluide.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    In prossimità della parete, dove la velocità è già ridotta a zero dalla condizione di aderenza, il fluido possiede pochissima quantità di moto ed è il primo a cedere all'azione frenante del gradiente avverso.

    Procedendo verso valle, il profilo di velocità si deforma fino ad annullare la propria derivata a parete e, oltre tale punto, si inverte dando origine a un *flusso di ritorno* diretto verso monte.
  ],
  [
    #fig-safe(include "../../figs/meccanica_dei_fluidi-c8-p2-02.typ") /* figura meccanica_dei_fluidi-c8-p2-02: 1. Scopo: mostrare l'evoluzione del profilo di velocità nello strato limite lungo la paret */
  ],
)

L'instaurarsi del flusso di ritorno crea una zona in cui fluido proveniente da monte incontra fluido proveniente da valle. Poiché il fluido è incomprimibile ($rho = "cost"$), la massa non può accumularsi in prossimità della parete: l'unica configurazione cinematicamente compatibile con la conservazione della massa è che la linea di corrente si allontani dalla superficie solida, dando luogo al fenomeno del *distacco dello strato limite*.

A valle del punto di distacco si formano due *bolle di ricircolo* contro-rotative, il cui verso di rotazione è fissato dal segno della vorticità generata negli strati limite a monte. Immaginando di porre un piccolo rilevatore di vorticità (una crocetta) nello strato limite superiore, lo scorrimento differenziale dovuto al gradiente di velocità lo fa ruotare in senso orario; nello strato limite inferiore, per simmetria, la rotazione è antioraria. Questa vorticità, generata alla parete e trasportata a valle dalla corrente, alimenta i due ricircoli che agiscono come veri e propri serbatoi di vorticità:
- nella bolla superiore il fluido ruota in senso orario;
- nella bolla inferiore il fluido ruota in senso antiorario.

Le due bolle si toccano lungo l'asse di simmetria posteriore: su questa superficie di contatto entrano in interazione particelle fluide dotate di vorticità uguale e opposta, che pertanto si elide e si dissipa. Tale meccanismo di annullamento della vorticità consente al sistema delle due bolle di rimanere stazionario.

== Evoluzione della scia e del coefficiente di resistenza

Il distacco dello strato limite e lo sviluppo dei ricircoli modificano profondamente la forza scambiata tra fluido e corpo, allontanando progressivamente il campo di moto dalla soluzione di Stokes. Ricordiamo che la forza di resistenza si esprime tramite il coefficiente adimensionale $C_D ("Re")$ come $F_D = 1/2 rho U_infinity^2 S C_D$, dove $C_D$ raccoglie sia il contributo integrale della pressione sia quello degli sforzi viscosi sulla superficie adimensionale $tilde(S)$ del corpo:

$
1/2 C_D ("Re") hat(i) = integral_(tilde(S)) ( -tilde(p) n_i + 1 / "Re" tilde(tau)_(i j) n_j ) dif tilde(S)
$

=== Regime stazionario con ricircoli e resistenza di forma

Nell'intervallo compreso tra $"Re" approx 10$ e $"Re" approx 40$, l'aumento della velocità indisturbata $U_infinity$ rafforza il gradiente di pressione avverso sulla faccia sottovento. Il punto di distacco dello strato limite risale quindi progressivamente verso monte e le due bolle di ricircolo si allungano verso valle, ampliando la superficie di contatto necessaria a dissipare il maggiore flusso di vorticità e a preservare la stazionarietà del moto.

#grid(
  columns: (1.1fr, 0.9fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Il distacco ha un effetto diretto sulla distribuzione di pressione: a valle del punto di distacco, la regione di ricircolo non è più in grado di sostenere un gradiente di pressione, cosicché la pressione cessa di recuperare verso il valore di ristagno e rimane pressoché costante al valore assunto al distacco.

    Ne deriva una marcata differenza di pressione $Delta p$ tra faccia sopravento e faccia sottovento, che genera la cosiddetta *resistenza di forma*: tanto più a monte avviene il distacco, quanto maggiore è $Delta p$ e il contributo di pressione alla resistenza.
  ],
  [
    #fig-safe(include "../../figs/meccanica_dei_fluidi-c8-p2-03.typ") /* figura meccanica_dei_fluidi-c8-p2-03: 1. Scopo: confrontare la distribuzione di pressione ideale a potenziale con quella reale i */
  ],
)

Nonostante l'evoluzione del campo di moto sia profonda, il grafico di $C_D ("Re")$ in questo intervallo si appiattisce senza brusche variazioni: da un lato la resistenza di forma cresce con l'arretramento del punto di distacco, dall'altro il contributo viscoso diretto ($1 \/ "Re" dot tilde(tau)_(i j) n_j$) perde progressivamente peso all'aumentare di $"Re"$, compensando parzialmente l'aumento del contributo di pressione.

=== Instabilità della scia e scia di von Kármán

Quando il numero di Reynolds raggiunge $"Re" approx 40$, le due bolle di ricircolo allungate arrivano a estendersi per circa tre volte il diametro $D$ del cilindro. In questa configurazione esse diventano instabili e si staccano alternativamente dal corpo venendo trasportate dalla corrente, dando origine al rilascio periodico alternato di vortici noto come *scia di von Kármán*.

Fino a $"Re" approx 40$ il campo di moto è stazionario e $C_D$ rappresenta una forza costante nel tempo. Oltre tale soglia il flusso diventa instazionario e la forza istantanea oscilla: per definire un coefficiente di resistenza $C_D$ significativo occorre quindi mediare la forza su un intervallo temporale sufficientemente lungo. Procedendo verso numeri di Reynolds più elevati ($"Re" = 10^2, 10^3, 10^4, 10^5$), la scia di von Kármán diventa progressivamente più disordinata e turbolenta, mentre il coefficiente di resistenza medio $C_D$ si assesta su un valore pressoché costante.

== Crisi della resistenza e transizione alla turbolenza

Proseguendo lungo il plateau di $C_D ("Re")$, attorno a un valore critico del numero di Reynolds dell'ordine di $"Re"_"cr" tilde.op 10^5$ (in particolare $"Re"_"cr" approx 2 dot 10^5$ per il cilindro e $"Re"_"cr" approx 3 dot 10^5$ per la sfera liscia) si verifica un fenomeno improvviso e marcato: il coefficiente di resistenza subisce un crollo brusco, riducendosi di circa un fattore $5$ (per una sfera liscia $C_D$ scende da circa $0.5$ a circa $0.1$). Questo fenomeno prende il nome di *crisi della resistenza*.

#fig-safe(include "../../figs/meccanica_dei_fluidi-c8-p2-04.typ", caption: [Andamento di $C_D ("Re")$ fino al regime supercritico: crisi della resistenza attorno a $"Re"_"cr"$ per superficie liscia e anticipo della transizione in presenza di rugosità.]) /* figura meccanica_dei_fluidi-c8-p2-04: 1. Scopo: illustrare l'andamento del coefficiente di resistenza C_D in funzione di Re in s */

Per spiegare l'origine fisica della crisi della resistenza occorre distinguere lo stato della scia da quello dello strato limite. Al di sotto di $"Re"_"cr"$ (regime *subcritico*), la scia a valle del corpo è già altamente turbolenta, ma lo strato limite che si sviluppa sulla superficie del corpo rimane *laminare* e il suo spessore diminuisce progressivamente secondo la legge $delta \/ D tilde.op "Re"^(-1\/2)$. Al raggiungimento di $"Re"_"cr"$, la transizione alla turbolenza investe lo strato limite stesso (regime *supercritico*).

=== Confronto tra strato limite laminare e turbolento

La transizione dello strato limite da laminare a turbolento modifica profondamente la distribuzione di velocità in prossimità della parete. La turbolenza rende il trasporto trasversale di quantità di moto molto più efficiente rispetto alla sola diffusione viscosa molecolare.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Grazie a questa maggiore efficienza di mescolamento, il deficit di velocità indotto dalla parete viene trasmesso su uno spessore molto più ridotto: il profilo di velocità dello strato limite turbolento risulta più piatto e omogeneo in gran parte dello strato, concentrando un gradiente di velocità molto più intenso proprio a ridosso della parete.

    A parità di distanza dalla parete, le particelle fluide nello strato limite turbolento possiedono dunque una velocità (e una quantità di moto) sensibilmente superiore rispetto al caso laminare.
  ],
  [
    #fig-safe(include "../../figs/meccanica_dei_fluidi-c8-p2-05.typ") /* figura meccanica_dei_fluidi-c8-p2-05: 1. Scopo: confrontare qualitativamente il profilo di velocità u(y) di uno strato limite la */
  ],
)

Questa maggiore quantità di moto vicino alla parete consente allo strato limite turbolento di resistere molto più a lungo al gradiente di pressione avverso sulla faccia posteriore del corpo prima di invertire il moto. Di conseguenza, al passaggio in regime supercritico si innesca una catena di effetti:
- il punto di distacco dello strato limite si sposta nettamente verso valle;
- la dimensione trasversale della scia turbolenta a valle del corpo si riduce in modo marcato;
- la pressione sulla faccia posteriore riesce a recuperare fino a valori molto più vicini a quelli del moto a potenziale;
- la differenza di pressione $Delta p$ tra monte e valle crolla drasticamente, abbattendo la resistenza di forma e provocando il brusco calo di $C_D$.

#grid(
  columns: (1.1fr, 0.9fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Il confronto tra il regime subcritico ($"Re" < "Re"_"cr"$, strato limite laminare) e il regime supercritico ($"Re" > "Re"_"cr"$, strato limite turbolento) mostra con evidenza come lo spostamento del punto di distacco verso valle restringa drasticamente la scia.

    Sulla curva $p (theta)$ questo corrisponde a un prolungamento del tratto di recupero di pressione lungo la faccia posteriore, che avvicina la pressione a valle al valore del caso a potenziale e riduce l'integrale di pressione che determina la resistenza di forma.
  ],
  [
    #fig-safe(include "../../figs/meccanica_dei_fluidi-c8-p2-06.typ") /* figura meccanica_dei_fluidi-c8-p2-06: 1. Scopo: confrontare la posizione del punto di distacco e l'ampiezza della scia turbolent */
  ],
)

#nota[
  *Controllo della grande scala tramite la piccola scala.* La crisi della resistenza evidenzia un principio centrale dell'aerodinamica dei corpi tozzi: la dinamica di uno strato limite spesso appena qualche decina di micron o frazioni di millimetro (a $"Re" tilde.op 10^5$) governa il punto di distacco, la dimensione della scia macroscopica e quindi l'intera resistenza aerodinamica del corpo.
]

== Strategie di controllo del distacco dello strato limite

Poiché ritardare il distacco dello strato limite minimizza la resistenza di forma e riduce i consumi energetici, la progettazione aerodinamica impiega diverse strategie mirate a spostare il più possibile a valle il punto di distacco:
- *profilatura geometrica*: modificare la forma macroscopica del corpo (ad esempio progettando un *profilo alare*) consente sia di generare portanza sia di addolcire il gradiente di pressione avverso sul dorso, spingendo il punto di distacco quasi fino al bordo di uscita;
- *rugosità di superficie*: introdurre irregolarità di piccola scala sulla superficie di un corpo tozzo perturba lo strato limite laminare e ne induce la transizione anticipata alla turbolenza, spostando la crisi della resistenza a numeri di Reynolds fino a $10$ volte inferiori (modificando tuttavia anche l'andamento di $C_D$ nel tratto successivo alla crisi a causa della diversa geometria di piccola scala);
- *generatori di vortici*: piccoli elementi disposti sui profili alari degli aeromobili svolgono la medesima funzione della rugosità, favorendo la transizione alla turbolenza a numeri di Reynolds più bassi per raggiungere il regime supercritico a velocità inferiori e ridurre resistenza e consumi;
- *aspirazione a parete* (*suction*): aspirare una piccola portata di fluido direttamente attraverso la parete rimuove gli strati a bassa quantità di moto e mantiene lo strato limite aderente alla superficie, ottenendo un risparmio energetico globale ben superiore alla piccola spesa energetica richiesta per l'aspirazione.

Un'applicazione classica del controllo tramite rugosità è la pallina da golf, la cui superficie dotata di fossette anticipa la crisi della resistenza. Considerando un diametro tipico $D approx 5 "cm"$ in aria ($nu approx 1.5 dot 10^(-5) "m"^2\/"s"$), alle velocità di lancio dell'ordine di qualche decina di metri al secondo il numero di Reynolds ricade proprio nell'intervallo $10^4$–$10^5$: la rugosità permette alla pallina di viaggiare in regime supercritico con un coefficiente di resistenza fortemente ridotto.

Al contrario, una sfera completamente liscia (come un pallone leggero liscio) lanciata a velocità elevata inizia la traiettoria in regime supercritico, ma rallentando per effetto della resistenza attraversa bruscamente la soglia di $"Re"_"cr"$ rientrando in regime subcritico: la forza di resistenza aumenta improvvisamente di un fattore $4$–$5$, frenando di colpo il pallone e rendendone imprevedibile la traiettoria.

== Indipendenza dalla scala nei vortici di scia ad alto Re

Al crescere del numero di Reynolds nel regime turbolento, la scia a valle del corpo perde la regolarità geometrica dei regimi laminari e diventa fortemente disordinata sulle piccole scale. Tuttavia, i grandi vortici alternati della scia di von Kármán mantengono una dimensione caratteristica e una dinamica sostanzialmente indipendenti dal numero di Reynolds: lontano dalla parete, infatti, gli effetti della viscosità diventano trascurabili e la struttura della scia è controllata unicamente dalla scala geometrica del corpo.

Questa invarianza permette di osservare esattamente la stessa morfologia di scia anche su scale geofisiche (scale geostrofiche), a numeri di Reynolds enormemente più elevati rispetto a quelli di laboratorio. Un esempio notevole è fornito dalle isole vulcaniche isolate nell'oceano (come l'isola di Guadalupe nell'oceano Pacifico), che agiscono come cilindri immersi nella corrente atmosferica: quando l'altezza di condensazione delle nuvole — determinata dal raggiungimento del punto di rugiada, dove il vapore acqueo invisibile condensa in goccioline d'acqua visibili — si colloca in prossimità della sommità del vulcano, le nuvole fungono da tracciante naturale e rendono visibili da satellite scie di von Kármán del tutto analoghe a quelle osservate in laboratorio.

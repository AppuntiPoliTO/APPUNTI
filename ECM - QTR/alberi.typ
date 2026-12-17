#import "@preview/cetz:0.3.4": canvas, draw
#set page(margin: 1.5cm)
#set text(lang: "it", size: 11pt)
#set par(justify: true)
#let nota(body) = block(
  width: 100%, fill: luma(240), inset: 8pt, radius: 3pt, breakable: false, body,
)
#let circ = sym.degree
#let varphi = $phi$

#set figure(numbering: none)
#show figure.caption: it => text(size: 9.5pt, style: "italic", fill: luma(60), it.body)

#set heading(numbering: "1.")
= *Alberi di Trasmissione*

== Dimensionamento e verifica
<alberi-dimensionamento-e-verifica>

Lo studio degli elementi costruttivi delle macchine si apre con l'*albero di trasmissione* per una duplice motivazione metodologica:
1. *Applicazione diretta del calcolo a fatica:* l'albero rotante costituisce il caso archetipico di implementazione dei criteri di resistenza a fatica e dei fattori di concentrazione delle tensioni studiati nella meccanica del danneggiamento.
2. *Continuità con la teoria elementare della trave:* essendo un corpo snello (_traviforme_), ad esso si applicano direttamente i modelli di calcolo delle caratteristiche di sollecitazione e delle deformazioni della meccanica strutturale.

Un passaggio fondamentale nel dimensionamento è la distinzione formale tra assi e alberi:
- *Asse (_Axle_):* elemento rotante o fisso adibito a sostenere organi ruotanti; soggetto essenzialmente a flessione (rotante o fissa) — ed eventualmente a taglio e carichi assiali — _senza_ trasmettere momento torcente significativo (es. asse ferroviario _trascinato non motore_). Per estensione, si definiscono assi anche elementi cavi rotanti inflessi (es. tamburi corrugati) oppure elementi fissi sottoposti a carichi rotanti (es. fuso o asse automobilistico anteriore non motore).
- *Albero (_Shaft_):* elemento rotante di trasmissione che eroga potenza; subisce flessione (rotante) ed è specificamente soggetto a momento torcente, oltre a eventuali azioni taglianti e assiali.

Assi e alberi sono gli organi di macchina più prossimi al modello strutturale di *trave* (l'applicabilità del modello di De Saint-Venant è garantita da dimensioni della sezione trasversale sensibilmente inferiori allo sviluppo longitudinale), dal quale si distinguono perché destinati a *ruotare o oscillare attorno al proprio asse geometrico*. Oltre a flessione e (negli alberi) torsione, entrambi possono sopportare *carichi assiali* originati da spinte di dentature elicoidali o coniche, *precarico assiale* di montaggio dei cuscinetti, oppure *peso proprio* dell'albero e degli organi calettati nelle configurazioni ad *asse verticale*.

L'adozione della *sezione circolare (assialsimmetrica)* risponde a due esigenze:
- *Regolarità dinamica di rotazione:* mantiene costante il momento d'inerzia rispetto a qualunque asse baricentrico durante la rotazione, evitando fluttuazioni inerziali e irregolarità di moto tipiche delle sezioni prismatiche (es. quadrate o rettangolari).
- *Sicurezza antinfortunistica:* l'assenza di spigoli vivi in rotazione riduce drasticamente il rischio di aggancio o ferimento grave per contatto accidentale dell'operatore con l'organo in movimento.

Fanno eccezione casi costruttivi particolari (_alberi a gomito_, _alberi a camme_) e i tratti localmente non circolari imposti dai collegamenti (zone scanalate, cave per linguette o chiavette).

#nota[
  *Sintesi d'esame — Asse vs Albero e geometria:* la discriminante formale non è la presenza di taglio o sforzo assiale (possibili in entrambi), bensì la trasmissione di momento torcente significativo ($M_t != 0$ nell'_albero_, trascurabile nell'_asse_). Un asse ferroviario è un asse solo se _trascinato non motore_; per estensione sono assi anche gli elementi cavi rotanti inflessi (tamburi) e gli elementi fissi sottoposti a carichi rotanti. La sezione circolare ammette eccezioni costruttive (_alberi a gomito_, _a camme_) e tratti localmente intagliati (scanalati, cave per linguette o chiavette).
]

Dal punto di vista costruttivo e morfologico, lungo lo sviluppo assiale la sezione dell'albero varia in modo articolato per consentire infilaggio, bloccaggio assiale (tramite spallamenti) e calettamento dei vari organi, nonostante i severi *effetti di intaglio* (concentrazione locale delle tensioni) introdotti da tali discontinuità geometriche. Si distinguono tre tipologie di tratti cilindrici o conici:
- *Fusto:* tratto intermedio che raccorda e distanzia le zone di calettamento, trasmettendo le azioni interne da una sezione all'altra;
- *Sedi:* tratti specificamente lavorati (spesso con cave per linguette o scanalature) destinati ad alloggiare gli organi che scambiano potenza (ruote dentate, pulegge, giunti);
- *Perni (di estremità o intermedi):* porzioni cilindriche corte, rettificate e con ristrette tolleranze dimensionali e geometriche, destinate ad alloggiare e sopportare i cuscinetti di supporto.

#figure(
  include "figs/alberi/alberi-fig01.typ",
  caption: [Morfologia tipica di un albero a gradini con distinzione tra sedi, fusti (cilindrico e rastremato) e perni (intermedio e di estremità).],
)

Per limitare pesi e ingombri, la linea di trasmissione opera ad elevata velocità angolare: essendo la potenza il prodotto tra coppia e velocità angolare, l'alta velocità abbatte la coppia torcente trasmessa, consentendo alberi più snelli e leggeri. Tale esigenza è stringente nei veicoli terrestri, navali e aeronautici, dove una linea pesante richiederebbe ulteriore potenza solo per essere trasportata. L'architettura di trasmissione può quindi prevedere una prima trasformazione cinematica già *a monte* dell'albero (dal motore verso la linea) per *innalzare la velocità angolare* e ridurre la coppia sull'albero lungo, e una seconda *a valle* (in prossimità dell'utenza finale, come il differenziale automobilistico o il riduttore finale) per *abbattere la velocità e moltiplicare la coppia* erogata alle ruote o all'elica: l'albero di trasmissione può così ruotare a una velocità angolare diversa sia da quella del motore sia da quella dell'utenza. Lungo la linea si inseriscono anche giunti e innesti a frizione con funzione di _"elemento fusibile"_, che in caso di sovraccarico grave cedono preservando l'integrità del motore.

=== Il concetto di sistema meccanico e la linea di trasmissione
A differenza dell'elemento strutturale isolato (la semplice *trave* della meccanica strutturale), nella costruzione di macchine si analizza un *sistema meccanico*: un insieme di sottosistemi e componenti collegati e assemblabili costruttivamente per svolgere una precisa funzione, tipicamente la *trasmissione e il controllo del moto e della potenza* da una sorgente a un utilizzatore.

#figure(
  include "figs/alberi/alberi-fig02.typ",
  caption: [Schema funzionale di una linea di trasmissione tipo tra motore ($M$) e utilizzatore ($U$), con giunti (1) e supporti (2 e 3).],
)

Lo schema funzionale di una linea di trasmissione tipo comprende:
- *Motore (M):* sorgente che genera la potenza meccanica $P$, erogandola all'albero di uscita con coppia motrice $C_m$ e velocità angolare $omega_m$ ($P = C_m omega_m$, oppure $P = F v$ se sorgente o utilizzatore operano con moto traslatorio anziché rotatorio, con $F$ forza sviluppata e $v$ velocità lineare).
- *Utilizzatore (U):* organo operatore (dotato di propria inerzia) che richiede coppia per funzionare, può subire urti o danni in esercizio ripercuotendoli a ritroso lungo la linea, e riceve la potenza del motore (a meno delle perdite per attrito) generalmente con coppia $C_u$ e velocità angolare $omega_u$ *diverse* da quelle motrici, restando invariato (nel caso ideale) il prodotto:
  $ P = C_m omega_m = C_u omega_u $
  L'elevata inerzia dell'utilizzatore (es. *elica navale*, con massa cospicua distribuita a grande distanza radiale dall'asse e conseguente elevato momento d'inerzia polare) giustifica l'erogazione di una coppia $C_u$ altissima a bassa velocità $omega_u$. In ambito navale ciò è realizzabile collegando l'albero motore a un secondo albero porta-elica tramite trasmissione multipla a cinghie e pulegge in parallelo: in tale schema occorre controllare rigorosamente la *freccia flessionale* dell'albero snello, poiché un'inflessione eccessiva comprometterebbe il lavoro delle cinghie portando le pulegge rotanti a strisciare o urtare contro la cassa statorica fissa.
- *Albero di trasmissione e Giunti (1):* l'albero rotante trasferisce la potenza da M a U attraversando la macchina, e deve risultare leggero (data l'estensione assiale), poco ingombrante e facilmente accessibile per la manutenzione. I *giunti* (1) lo collegano a motore e utilizzatore assolvendo quattro possibili funzioni progettuali:
  1. compensare eventuali *errori di allineamento* (assiali, radiali o angolari) tra gli assi collegati;
  2. fungere da *elemento sacrificabile (_"fusibile"_ meccanico)* per guasto o sovraccarico improvviso, interrompendo la trasmissione a salvaguardia di motore o utilizzatore;
  3. contenere e smorzare le *vibrazioni* della linea (lato motore e utilizzatore);
  4. contribuire a *regolarizzare la velocità di rotazione*.
- *Supporti (2 e 3):* cuscinetti che collegano l'albero al telaio fisso (suolo/statore), consentendone la libera rotazione attorno al proprio asse ma posizionandolo nello spazio e agendo da vincoli strutturali su cui scaricare forze e reazioni vincolari.

La sintesi progettuale del sistema richiede di:
1. determinare la *configurazione di massima* e gli elementi costitutivi;
2. attribuire a ciascun componente la propria *funzione* specifica;
3. *dimensionare* ogni elemento a resistenza statica, durata a fatica e deformabilità;
4. prevenire *problemi di funzionamento* (interferenze, vibrazioni, usura, surriscaldamento);
5. curare la *compatibilità geometrica e funzionale* e garantire la *reale possibilità di assemblaggio e smontaggio* delle parti.

=== Modalità di trasmissione del moto e architettura costruttiva
Il trasferimento di potenza tra componenti avviene secondo due modalità cinematiche, con precisi compromessi progettuali tra rigidezza, precisione cinematica e costo:
- *Trasmissione del moto (rotatorio $arrow.r$ rotatorio):* dipende dalla disposizione degli assi e dalle esigenze di compattezza e variazione di velocità:
  - *Alberi coassiali (mediante giunti):* i *giunti articolati (es. cardanici)*, a differenza di quelli rigidi, trasmettono la coppia consentendo un *moto relativo controllato* (angolare o assiale) tra gli alberi.
  - *Alberi paralleli vicini o ad assi incidenti/sghembi (mediante ingranaggi):* le ruote dentate cilindriche o coniche (che permettono più cambi di direzione e velocità tra _albero motore_ a potenza entrante e _albero condotto_ a potenza uscente, contenendo gli ingombri con *semplicità e linearità del disegno costruttivo*) realizzano un contatto diretto tra corpi rigidi; garantiscono un *interasse rigorosamente fisso e stabile* (specifica di progetto), rapporto di velocità costante ed esatto e vibrazioni contenute, ma comportano costi elevati per lavorazioni di precisione, lubrificazione, fatica superficiale e usura dei denti.
  - *Alberi paralleli distanti (trasmissioni flessibili a cinghie e pulegge o a catena):* l'organo intermedio flessibile abbatte i costi costruttivi e offre estrema versatilità geometrica. Nelle *cinghie ad attrito* (piatte o trapezoidali) lo slittamento elastico e funzionale impedisce il mantenimento rigoroso della posizione angolare relativa (_fasatura_), mentre le *catene* e le *cinghie dentate* garantiscono la sincronia media per accoppiamento di forma, pur restando esposte a giochi, effetto poligonale e vibrazioni superiori rispetto agli ingranaggi se gli alberi sono molto deformabili.
- *Trasformazione del moto (rotatorio $arrow.l.r$ lineare):* converte una rotazione in traslazione rettilinea o viceversa (es. sistemi pignone-cremagliera, viti a ricircolo di sfere accoppiate a guide lineari).

L'inserimento costruttivo dell'albero nella macchina (es. in un riduttore a ingranaggi, dove occorre coniugare compattezza e _razionalità del disegno pur nella complessità del sistema_) richiede di integrare e dimensionare organi accessori sulla parte rotante e su quella fissa:
- *Collegamenti mozzo–albero:* gli organi che scambiano coppia (ruote dentate, pulegge, volani, semi-giunti) sono resi solidali alla rotazione tramite *accoppiamento di forma* (*chiavette, linguette, profili scanalati*) o per attrito/interferenza, e posizionati assialmente con *spallamenti* sull'albero o *distanziali* interposti (il distanziale è superfluo se è già presente uno spallamento con la medesima funzione di battuta assiale).
- *Interfaccia con i supporti (cuscinetti volventi vs bronzine):* il vincolo rotazionale albero–telaio usa cuscinetti a strisciamento (*bronzine*) o *cuscinetti volventi* (composti da *anello interno* rotante solidale all'albero, *anello esterno* fisso nella cassa statorica e *corpi volventi* interposti), scelti in base a velocità di rotazione, entità dei carichi e durata richiesta.
- *Parte statorica (cassa e tenute):* l'involucro fisso è progettato in moduli connessi da *collegamenti smontabili filettati* (viti e bulloni) per consentire il montaggio degli alberi, includendo *coperchi* ed elementi di tenuta per delimitare la regione di lavoro (trattenere i lubrificanti ed evitare contaminazioni esterne).

Il caso degli alberi di trasmissione risulta pertanto paradigmatico per le metodologie di calcolo e disegno delle macchine, introducendo lo studio dedicato — a livello di teoria, dimensionamento e rappresentazione — dell'intero insieme di sottosistemi affrontati nel corso: _assi e alberi_, _ingranaggi_ (con elementi di teoria del contatto), _cuscinetti e supporti_, _collegamento mozzo–albero_, _giunti_ e _collegamenti smontabili_.

=== Schematizzazione dei vincoli
Ai fini della statica elementare, gli alberi sono schematizzati come travi e i cuscinetti come vincoli ideali per gestire reazioni, dilatazione termica e grado di vincolo angolare:
- *Scorrimento assiale (Cerniera vs Carrello):* la distinzione non dipende necessariamente dal tipo di cuscinetto (che può essere il medesimo cuscinetto radiale a una corona di sfere in entrambi i supporti $A$ e $B$), ma da *come sono vincolati assialmente gli anelli interno ed esterno* nel montaggio:
  - *Cerniera (supporto $A$):* un cuscinetto è bloccato assialmente per fornire rigidezza e scaricare le spinte. L'anello interno è bloccato assialmente sul rotore da ambo i lati (es. tra distanziale ed elemento di chiusura o spallamento), e l'anello esterno è bloccato nella sede statorica (tra uno spallamento della cassa e un coperchio imbullonato). Avendo le piste dei cuscinetti radiali a sfere profilo toroidale (ad arco di cerchio, con raggio di gola leggermente superiore a quello della sfera), il contatto sfera–pista sviluppa una modesta reazione assiale in ambo i versi pur consentendo una lieve rotazione angolare relativa nel piano di flessione: impedisce traslazioni radiale e assiale lasciando libera la rotazione.
  - *Carrello (supporto $B$):* il cuscinetto opposto è libero di scorrere assialmente per assorbire la dilatazione termica. L'anello interno resta bloccato sull'albero (tra distanziale e spallamento del fusto), mentre l'*anello esterno è alloggiato nella sede cilindrica della cassa senza battute assiali laterali*. Con una *dilatazione termica* differenziale tra albero e cassa in esercizio, l'anello esterno trasla leggermente rilassando l'allungamento termico ed evitando severe forze assiali parassite (tipicamente di compressione sull'albero quando questo opera a temperatura maggiore della cassa, oppure di trazione nel caso opposto) che sovraccaricherebbero albero e cuscinetti se entrambi i supporti fossero bloccati.
- *Grado di vincolo angolare (flessionale):*
  - *Appoggio semplice (cerniera o carrello ideali):* un singolo cuscinetto che consente piccole rotazioni relative dell'asse nel piano di flessione impone abbassamento trasversale nullo ma rotazione angolare della linea elastica libera ($phi_A, phi_B != 0$).
  - *Incastro:* un supporto molto esteso assialmente (bronzina lunga) o una coppia di cuscinetti opportunamente distanziati che contrastano l'inclinazione dell'asse reagiscono anche con una coppia flettente, approssimando un *incastro* (rotazione impedita, $phi = 0$) che irrigidisce notevolmente la struttura e modifica i diagrammi del momento flettente.

#figure(
  include "figs/alberi/alberi-fig03.typ",
  caption: [Schematizzazione statica e deformabilità dell'albero: _a sinistra_, trave su due appoggi ($A$, $B$) con carico $F$ a sbalzo in $C$ (braccio $a$), diagramma costante di $M_t$ e triangolare di $M_f$; _a destra_, trave semplicemente appoggiata ($A$–$B$, luce $L = a + b$) con carico intermedio $F$ in $C$ e linea elastica con freccia $delta_C$ e rotazioni $phi_A, phi_B$.],
)

#nota[
  *Schema di vincolo Cerniera–Carrello e lettura degli schemi:* uno stesso cuscinetto radiale a sfere realizza una _cerniera_ o un _carrello_ unicamente in base al bloccaggio assiale degli anelli; bloccare entrambi i supporti rende il sistema iperstatico e innesca spinte termiche parassite distruttive. Gli schemi sopra affiancati illustrano le due letture complementari del modello di trave: _a sinistra_, l'albero a sbalzo con $M_f$ nullo oltre $A$, lineare fino al picco $M_(f,B) = F dot a$ in $B$ e nullo in $C$, associato a $M_t$ costante dall'estremità di ingresso fino a $C$; _a destra_, l'albero appoggiato con carico intermedio $F$ in $C$, in cui la linea elastica mette in evidenza la freccia trasversale $delta_C$ e le rotazioni non nulle $phi_A, phi_B != 0$ agli appoggi.
]

=== Dimensionamento preliminare e processo iterativo
Con riferimento allo schema statico di sinistra — albero su due supporti $A$ e $B$ (luce $L$) con organo (es. ingranaggio) calettato all'estremità a sbalzo $C$ a distanza $a$ da $B$ — la forza trasversale $F$ scambiata tra i denti genera un diagramma del momento flettente $M_f$ nullo a sinistra di $A$, crescente linearmente da $0$ in $A$ fino al picco $M_(f,B) = F dot a$ sul supporto intermedio $B$, e nuovamente lineare fino a $0$ in $C$. Contemporaneamente, la coppia torcente $M_t$ introdotta in $C$ percorre l'albero fino all'estremità opposta oltre $A$ collegata all'utenza (o al motore), generando un diagramma di momento torcente costante su tutta la lunghezza attiva tra ingresso e uscita di potenza. Nello schema affiancato a destra (albero semplicemente appoggiato tra $A$ e $B$ con carico intermedio $F$ in $C$), lo stesso modello di trave consente di valutare sia le sollecitazioni sia la deformata elastica (freccia $delta_C$ e rotazioni agli appoggi $phi_A, phi_B$).

Delineato lo schema delle forze, si calcolano i momenti flettenti nei due piani ortogonali ($x z$ e $y z$, disposti a $90 degree$ attorno all'asse longitudinale $z$ dell'albero), ottenendo il momento flettente totale risultante $M_f = sqrt(M_x^2 + M_y^2)$. Per alberi snelli in acciaio duttile, trascurando in prima approssimazione taglio $T$ e sforzo normale $N$, il predimensionamento adotta il criterio di Tresca (massima tensione tangenziale):
$ sigma_"id" = sqrt(sigma^2 + 4 tau^2) = sqrt((M_f / W_f)^2 + 4 (M_t / W_t)^2) $

Per qualunque sezione circolare (_piena o cava_), il momento d'inerzia polare $I_p$ è doppio rispetto a quello assiale $I$ ($I_p = 2 I$); dividendo per il raggio esterno $R = D / 2$, il modulo di resistenza a torsione risulta sempre doppio di quello a flessione ($W_t = 2 W_f$), semplificando la tensione ideale in:
$ sigma_"id" = 1 / W_f sqrt(M_f^2 + M_t^2) $

Imponendo la condizione limite $sigma_"id" <= sigma_"amm"$, per il caso di *sezione circolare piena* di diametro $D$ (in cui $I = (pi D^4) / 64$, $I_p = (pi D^4) / 32$, $W_f = (pi D^3) / 32$ e $W_t = (pi D^3) / 16$) si ricavano il modulo di resistenza a flessione minimo necessario e il diametro minimo teorico:
$ W_(f,"min") = 1 / sigma_"amm" sqrt(M_f^2 + M_t^2) = (pi D_"min"^3) / 32 quad arrow.r.double quad D_"min" = root(3, 32 / (pi sigma_"amm") sqrt(M_f^2 + M_t^2)) $

Aspetti normativi e metodologici del progetto diretto:
- *Indipendenza delle sollecitazioni dalla geometria trasversale:* in uno schema isostatico (trascurando in prima approssimazione il peso proprio dell'albero rispetto alle forze esterne degli organi), i diagrammi di $M_f$ e $M_t$ dipendono solo dai carichi esterni e dalle distanze assiali tra supporti e organi, risultando *indipendenti dal diametro $D$* e tracciabili prima di definire la sezione.
- *Confronto Tresca vs Von Mises:* Von Mises presenta un coefficiente $3$ anziché $4$ sulla tensione tangenziale ($sigma_("id,VM") = sqrt(sigma^2 + 3 tau^2)$). Sebbene la scelta dipenda dalla normativa di riferimento, Tresca è preferito nel predimensionamento poiché fornisce una stima leggermente superiore (più cautelativa) della tensione ideale, garantendo una sezione preliminare più robusta.
- *Giustificazione del coefficiente di sicurezza ($"CS" = 10$):* mentre una verifica puramente statica usa coefficienti modesti ($"CS" approx$ 1.5--2 per la contenuta incertezza su carichi e materiale), il predimensionamento dell'albero impiega una procedura formalmente statica con margine volutamente elevato ($sigma_"amm" = R_m / 10$, ossia $"CS" = 10$ o valore normativo analogo) per compensare preventivamente il severo abbattimento di resistenza dovuto a *fatica* e *intagli*, nonché per ottenere diametri preliminari già compatibili con le dimensioni dei *supporti* e degli *organi applicati*. Partire da una sezione sovradimensionata rispetto alla statica fa convergere il progetto in sole 2--3 iterazioni.
- *Tensione limite vs tensione ammissibile ($sigma_"amm"$):* la *tensione limite* è la proprietà intrinseca del materiale (es. $R_m$ o $R_("p"0.2)$), mentre la *tensione ammissibile* ($sigma_"amm" = sigma_"lim" / "CS"$, es. $R_m / "CS"$) include già il coefficiente di sicurezza. Se una norma o tabella fornisce direttamente $sigma_"amm"$, _non_ si deve dividere ulteriormente per $"CS"$, ma solo imporre $sigma_"id" <= sigma_"amm"$.
- *Applicazione per tratti ed effetto degli intagli:* la formula di $D_"min"$ si applica alla sezione più sollecitata di ciascun tratto a diametro costante. Poiché l'alloggiamento degli accessori impone variazioni di sezione (spallamenti a raggio stretto, cave per chiavette/linguette, filettature) che agiscono da intagli, i fattori di concentrazione delle tensioni ($K_t$, $K_f$) possono spostare la sezione critica: una sezione intagliata, pur soggetta a momenti nominali $M_f$ e $M_t$ _inferiori_ rispetto al picco dei diagrammi, può sviluppare tensioni locali amplificate molto più gravose, governando il dimensionamento. La riverifica a fatica va quindi estesa sistematicamente a tutte le discontinuità geometriche.

#nota[
  *Errori frequenti d'esame nel predimensionamento ($D_"min"$):*
  - $W_t = 2 W_f$ vale per ogni sezione circolare (_piena o cava_), ma $W_f = (pi D_"min"^3) / 32$ vale solo per _sezione circolare piena_ (nell'ipotesi di taglio $T$ e sforzo normale $N$ trascurabili);
  - Tresca è preferito a Von Mises nel predimensionamento perché più cautelativo ($4 tau^2$ contro $3 tau^2$);
  - *mai dividere due volte per $"CS"$:* quando la norma o la traccia fornisce direttamente $sigma_"amm"$, il margine di sicurezza è già inglobato e va imposto soltanto $sigma_"id" <= sigma_"amm"$;
  - la sezione critica a fatica può _spostarsi_ dal picco di $M_f$ verso una sezione intagliata ($K_t, K_f$) con sollecitazioni nominali più basse ma tensioni locali superiori.
]

=== Disegno della struttura e calcoli di verifica per il dimensionamento finale
Stimati i diametri preliminari $D_"min"$, si esegue il *disegno costruttivo dell'albero* definendo variazioni di sezione, *raggi di raccordo* e *finiture superficiali*, intrecciando il progetto con i componenti accessori:
- *Vincoli da catalogo cuscinetti:* condizionano il *diametro dei perni* (coincidente coi diametri interni normalizzati a catalogo, es. multipli di $5 "mm"$ per fori normalizzati $d >= 20 "mm"$) e l'altezza e il *raggio di raccordo degli spallamenti* (il raggio sul fondo dello spallamento deve essere inferiore allo smusso dell'anello interno a catalogo per garantire il corretto appoggio assiale contro la parete verticale).
- *Compatibilità con gli organi di trasmissione:* le geometrie dei mozzi di ruote dentate, pulegge e volani sono definite in compatibilità con le sedi dell'albero.

Definita la geometria completa, il processo iterativo si chiude con i *calcoli di verifica finale* lungo quattro direttrici:
1. *Verifiche statiche:* controllo del non superamento dei limiti statici (rottura e, per materiali duttili, *snervamento*) nelle sezioni più sollecitate sotto i carichi massimi o di picco.
2. *Verifiche a rigidezza (deformabilità stazionaria):* controllo tramite l'equazione della linea elastica che frecce flessionali $delta$ e rotazioni angolari $phi$ rientrino nei limiti ammissibili per i cuscinetti, per il corretto ingranamento delle ruote dentate e per scongiurare il contatto fisico rotore–statore.

   #nota[
     *Nota progettuale — Rigidezza flessionale (perché cambiare acciaio non serve):* se un albero in acciaio non supera la verifica a rigidezza, _è inutile sostituire il materiale con un acciaio più pregiato o ad alta resistenza_. Tutti gli acciai appartengono alla stessa classe elastica con identico modulo di Young ($E approx 210 "GPa"$): dipendendo la rigidezza flessionale da $E I$ (con $I = (pi D^4) / 64$, sensibile alla quarta potenza del diametro) e le frecce dal cubo della luce $L^3$, per ridurre frecce e rotazioni è indispensabile *modificare la geometria* (aumentare i diametri $D$ o ridurre la luce $L$ tra i supporti).
   ]

3. *Verifiche a fatica:* valutazione della resistenza a durata (vita infinita o a termine) nelle sezioni critiche sottoposte a flessione rotante e torsione, tenendo conto delle discontinuità geometriche e dei fattori di intaglio.
4. *Verifiche di risposta dinamica* (_non sviluppate analiticamente nel corso_): valutazione dei fenomeni legati alla rotazione ad alta velocità, che comprendono:
   - lo *squilibrio delle masse in rotazione* (eccentricità residue che generano forzanti centrifughe sincrone);
   - i moti di *precessione* e le relative *deformazioni in vibrazione* (_forme modali_ o _"modi"_ al variare della frequenza associata alla velocità di rotazione);
   - le *risonanze* dell'albero e degli accessori calettati e le *velocità critiche*, in corrispondenza delle quali l'ampiezza della deformata dinamica cresce _progressivamente_;
   - la *soglia di instabilità dinamica*, al di sopra della quale l'ampiezza della deformata cresce in forma _esponenziale e inarrestabile_;
   - gli *effetti giroscopici*, rilevanti per rotori con giranti o dischi ad elevata inerzia.

   In questo ambito risultano determinanti lo *smorzamento interno del materiale* e la rigidezza e lo smorzamento dei *supporti*.

#nota[
  *Nota progettuale — Leve di progetto a fatica e perimetro della dinamica:* nelle verifiche a fatica risultano determinanti la _forma locale degli intagli_ (raggi di raccordo agli spallamenti, cave per linguette, gole di scarico), la _finitura superficiale_ (rugosità da lavorazione) e i _trattamenti superficiali_ (pallinatura, nitrurazione, cementazione, tempra superficiale), che incidono talora _quasi più del materiale base selezionato_. Sul fronte dinamico — pur esulando lo sviluppo analitico dal corso — occorre tenere netta la distinzione tra _velocità critiche_ (crescita progressiva dell'ampiezza) e _instabilità dinamica_ (crescita esponenziale e inarrestabile), governate da squilibrio, modi di precessione, effetti giroscopici e smorzamento di materiale e supporti.
]

Solo il superamento congiunto di tutte le verifiche determina univocamente forma, dimensioni, materiale e trattamenti termici/superficiali dell'albero.

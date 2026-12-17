#import "@preview/cetz:0.3.4": canvas, draw
#set page(margin: 1.5cm)
#set text(lang: "it", size: 11pt)
#set par(justify: true)
#let nota(body) = block(
  width: 100%, fill: luma(240), inset: 8pt, radius: 3pt, breakable: false, body,
)
#set heading(numbering: "1.")
= *Collegamenti filettati*
== Serraggio
=== Introduzione ai collegamenti filettati
Tra gli elementi di base della costruzione delle macchine rivestono un ruolo fondamentale i *collegamenti filettati*, rappresentati principalmente da *viti*, *bulloni* e *prigionieri*. La loro utilità progettuale risiede nel fatto che realizzano un *collegamento smontabile*, ossia una giunzione che può essere aperta e chiusa ripetutamente. Ciò garantisce un facile accesso alle parti interne della macchina, risultando indispensabile per operazioni di diagnosi, verifica delle condizioni di usura o di affaticamento dei componenti e, più in generale, per gli interventi di manutenzione.

Rispetto ad altri metodi di giunzione come i collegamenti saldati, i collegamenti filettati permettono di unire le parti in tempi notevolmente rapidi e senza dover ricorrere a processi tecnologici complessi; inoltre, svitando la vite o il bullone è possibile disgiungere i componenti senza dover distruggere alcun elemento fisso (come accadrebbe dovendo rompere un cordone di saldatura). I riferimenti bibliografici classici per il dimensionamento trattato nel seguito sono _G. Niemann, Elementi di Macchine_ (ETS / Springer, 1983) e _K. H. Decker, Elementi di Macchine_ (Verlag, 1982).

=== Tipologie di viti e normative delle filettature
Nella letteratura tecnica si distinguono due grandi categorie di viti:
- *Viti di manovra:* sfruttano il principio dell'elica per trasmettere il moto, trasformando la rotazione della vite in uno spostamento traslazionale lungo una guida (un esempio tipico è l'attuatore a vite di un _albero telescopico_ a corpi cilindrici concentrici). Pur condividendo la geometria locale del filetto con le viti di collegamento, il loro dimensionamento è più affine a quello dei cuscinetti, poiché il funzionamento e il danneggiamento sono governati principalmente dallo scorrimento o dal rotolamento (come nelle _viti a ricircolo di sfere_, in cui l'elica funge da pista per le sfere), coinvolgendo trattamenti superficiali e materiali specifici per queste condizioni d'esercizio.
- *Viti di collegamento (smontabile):* impiegate per mantenere serrate due o più parti meccaniche insieme.

Le principali tipologie di filettature normalizzate per i collegamenti (con riferimento alle normative storiche e ai relativi aggiornamenti successivi) sono:
- *Filettature metriche ISO:*
  - _Profilo triangolare:_ UNI 4536 (1964) e segg.
  - _Profilo trapezio:_ UNI ISO 2901÷2904 (1978) e segg.
- *Filettature Whitworth:* UNI 2709 (1945) e segg., definite in pollici con angolo di profilo pari a $55degree$.
- *Filettature "gas":* utilizzate quando è richiesta un'impermeabilizzazione del condotto per evitare fughe di gas o liquidi attraverso la giunzione; si distinguono in filettature _a tenuta stagna sul filetto_ (UNI ISO 7-1, 1984 e segg.) e _a tenuta non stagna_ (UNI ISO 228, 1983 e segg.).
- *Filettature a "dente di sega":* UNI 127-128 (1928) e segg.

Nel funzionamento generale di un bullone di collegamento, l'applicazione del *momento di serraggio* genera una forza di interazione tra le parti serrate, inducendo uno stato di *trazione nel fusto* della vite e di *compressione nei pezzi*. In esercizio, su questa configurazione precaricata agiscono le forze esterne di lavoro sulla macchina, e il flusso delle tensioni si trasferisce dal fusto della vite ai filetti del dado o della madrevite. Tale distribuzione del carico sui filetti non è uniforme: il flusso di forza si concentra maggiormente nei primi filetti in presa (tipicamente tra il secondo, il terzo e il quarto filetto della serie), rendendo questa zona la più critica ai fini della resistenza.

=== Geometria della filettatura metrica ISO a profilo triangolare
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    La caratterizzazione geometrica di una *filettatura metrica ISO* a profilo triangolare si basa sul *diametro nominale* (esterno) della vite $d$, misurabile direttamente con il calibro in corrispondenza della cresta esterna della filettatura. Nella designazione normalizzata si indica la lettera $"M"$ seguita dal valore del diametro nominale in millimetri: ad esempio, $"M"10$ indica un diametro $d = 10 "mm"$ con _passo grosso_ tabellato $p = 1.5 "mm"$, mentre $"M"10 times 1.25$ specifica un diametro $d = 10 "mm"$ abbinato a un _passo fine_ indicato esplicitamente pari a $p = 1.25 "mm"$.
  ],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig01.typ"]
)

L'angolo di apertura del profilo triangolare è $2 alpha = 60degree$. In funzione del *passo* $P$ (indicato anche come $p$) e del diametro nominale $d$, si definiscono le grandezze geometriche del profilo di riferimento, tra cui l'altezza del triangolo generatore $H$, il *diametro medio* $d_2 = D_2$ (posto a metà tra la superficie di testa e la superficie interna utilizzabile del filetto) e i *diametri di fondo gola/nocciolo* $d_1 = D_1$ e $d_3$:

$ H = 0.86603 P quad quad H_1 = frac(5, 8) H = 0.54127 P quad quad h_3 = frac(17, 24) H = 0.61343 P $

$ d_1 = D_1 = d - 2 H_1 = d - 1.08253 P quad quad d_2 = D_2 = d - frac(3, 4) H = d - 0.64952 P $

$ d_3 = d - 2 h_3 = d - 1.22687 P quad quad r = frac(H, 6) = 0.14434 P $

Ai fini del calcolo strutturale della *sezione resistente* della vite, si fa riferimento o al *diametro di nocciolo* (corrispondente alla gola più profonda con raccordo) oppure a un *diametro resistente* che, secondo le indicazioni delle normative tedesche, tiene conto anche di una porzione del filetto, poiché il filetto stesso è lateralmente vuoto e non oppone la medesima resistenza di un fusto pieno.

=== Nomenclatura dei collegamenti filettati
La distinzione terminologica tra le diverse configurazioni costruttive riveste un'importanza fondamentale sia in ambito professionale sia in sede d'esame:
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    - *Bullone (vite + dado):* è costituito da una vite che attraversa completamente i pezzi da collegare all'interno di un _foro passante libero_ (il fusto della vite non deve toccare le pareti del foro) e si impegna in un dado, all'interno del quale è ricavata la madrevite. Il contatto si esercita esclusivamente tra il sottotesta della vite e la superficie esterna del primo blocco e tra la superficie interna del dado e la superficie esterna del blocco opposto.
  ],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig02.typ"]
)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    - *Vite (mordente):* si impiega senza dado; la vite attraversa liberamente il primo pezzo (premendone la superficie esterna tramite il proprio sottotesta) e si avvita direttamente nella madrevite ricavata all'interno del secondo blocco, generalmente fisso, che svolge simultaneamente sia la funzione di elemento collegato sia quella del dado.
  ],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig03.typ"]
)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    - *Prigioniero:* è costituito da un gambo privo di testa e filettato alle due estremità. Un'estremità si avvita nella madrevite ricavata in uno dei pezzi (talvolta fino alla fine della filettatura, richiedendo attenzione a possibili problemi dovuti all'_aria intrappolata_ sul fondo del foro cieco), mentre l'altra estremità fuoriesce per accogliere i pezzi da impilare e viene chiusa mediante un dado. Il prigioniero svolge anche una comoda funzione iniziale di _perno di centramento_ per allineare le parti da accostare.
  ],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig04.typ"]
)

#nota[
  *Attenzione all'esame — Nomenclatura e principio di funzionamento:* non confondere mai _bullone_ (insieme *vite + dado* in foro passante libero), _vite mordente_ (con testa, avvitata nella madrevite ricavata nel pezzo senza dado) e _prigioniero_ (gambo privo di testa filettato alle due estremità, utile anche come perno di centramento): è una distinzione richiesta sia allo scritto sia all'orale. In tutte e tre le configurazioni, salvo i casi speciali a gambo calibrato o con bussola, *le viti non devono mai lavorare a taglio*, bensì a trazione per comprimere le parti e generare all'interfaccia la forza d'attrito che impedisce lo scorrimento relativo.
]

=== Analisi del collegamento e diagramma di interferenza
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Il collegamento filettato applica una forza assiale di chiusura che comprime i pezzi l'uno contro l'altro. Questa compressione deve generare all'interfaccia tra le parti una forza d'attrito sufficiente a contrastare eventuali azioni trasversali esterne, impedendo lo scorrimento relativo dei blocchi: salvo configurazioni particolari, le viti *non devono lavorare a taglio*, bensì esclusivamente a trazione.

  A differenza del collegamento albero-mozzo, in cui l'interferenza è di natura geometrica (ottenuta tramite tolleranze dimensionali), nel collegamento filettato l'*interferenza* $i$ tra bullone e pezzo viene realizzata tramite il precarico prodotto dall'avvitamento.],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig05.typ"],
)

Applicando una coppia di serraggio (ad esempio mantenendo fermo il dado e ruotando la testa della vite), l'avanzamento relativo della vite rispetto alla madrevite genera un'interferenza assiale correlata al numero di giri compiuti dopo il primo contatto $n_("giri")$ e al *passo* $p$ della filettatura (misurato come distanza tra due punti omologhi o picchi successivi del profilo):

$ i = p dot n_("giri") $

#align(center)[
  #include "figs/collegamenti-filettati/collegamenti-filettati-fig06.typ"
]

Sotto l'azione del serraggio, la vite risulta soggetta a trazione da parte del pezzo (allungandosi di uno spostamento positivo $u_v$ sotto la forza $F_v$), mentre i pezzi collegati risultano compressi dal bullone (accorciandosi di uno spostamento negativo $u_p$ sotto la forza $F_p$). In campo elastico lineare, ciascun componente è caratterizzato dalla propria *rigidezza* $K_i$ e dal suo reciproco, la *deformabilità* $delta_i$:

$ K_v = frac(F_v, u_v), quad quad delta_v = frac(1, K_v) = frac(u_v, F_v) $

$ K_p = frac(F_p, u_p), quad quad delta_p = frac(1, K_p) = frac(u_p, F_p) $

Sul piano forza-spostamento, la caratteristica della vite giace nel primo quadrante (forza e spostamento positivi), mentre quella dei pezzi giace originariamente nel terzo quadrante (forza di compressione e spostamento negativi).

Per rendere pratica la costruzione grafica del *diagramma di interferenza* (o *diagramma di forzamento*), si riportano in ordinata i valori assoluti delle forze $|F_p|$ e $|F_v|$ (analogamente al collegamento albero-mozzo, dove però sulle ordinate comparivano le pressioni anziché le forze) in modo che entrambe le caratteristiche lavorino nel semipiano superiore; le pendenze rispetto all'asse delle ordinate corrispondono alle deformabilità $delta_v$ e $delta_p$. Se entrambe le rette partissero dall'origine, non vi sarebbe interferenza (pezzi semplicemente accostati senza pressione). Per rappresentare il serraggio di interferenza $i$, si lascia ferma la caratteristica della vite nell'origine e si trasla verso destra la sola caratteristica del pezzo di una quantità pari a $i$ lungo l'asse delle ascisse $u$, evidenziando così in modo immediato l'effetto relativo fra i due corpi.

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [L'intersezione tra le due rette identifica il *punto di funzionamento* del collegamento al montaggio:
  - L'*ordinata* del punto di intersezione fornisce la forza assiale di precarico in equilibrio nella vite e nei pezzi ($|F_v| = |F_p|$), direttamente correlata al momento di serraggio applicato con la chiave.
  - L'*ascissa* individua la posizione di equilibrio in termini di allungamento della vite ($u_v$) e schiacciamento/accostamento delle parti serrate ($u_p$), ossia la distanza relativa finale tra sottotesta e madrevite (o sottodado).
  - La somma dei due spostamenti elastici rispetto alla posizione di equilibrio uguaglia l'interferenza imposta ($u_v + u_p = i$).],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig07.typ"]
)

=== Forza assiale, momento di serraggio e momento di svitamento

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [All'inizio dell'accostamento, i filetti della vite e della madrevite presentano un leggero gioco iniziale; non appena la vite viene messa in tiro dalla coppia torcente applicata con la chiave intorno al proprio asse principale, i fianchi dei filetti vanno a contatto sviluppando una pressione locale che genera trazione nella vite e compressione nei pezzi e nella madrevite.

  Il momento torcente resistente che occorre vincere durante il serraggio è dovuto a due contributi:
  1. L'attrito che si sviluppa tra i filetti della vite e quelli della madrevite in scorrimento relativo.
  2. L'attrito che si sviluppa tra la superficie del sottotesta della vite (o del dado, a seconda di quale elemento viene messo in rotazione) e la superficie del pezzo (o di un'eventuale rondella antisvitamento interposta).

  Poiché tutte le forze d'attrito dipendono direttamente dalla forza assiale $F_v$ subita dalla vite, ai fini della progettazione occorre stabilire le relazioni analitiche che legano *momento di serraggio* $M_T$ e *momento di svitamento* $M_("svit")$ alla forza $F_v$.],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig08.typ"]
)

=== Modello del piano inclinato (sola inclinazione dell'elica)
Per ricavare la relazione analitica tra il momento di serraggio $M_T$ e la forza assiale $F_v$ agente sul fusto della vite (indicata anche come $F_V$ negli schemi vettoriali), si schematizza in prima battuta il contatto tra i filetti come il moto relativo di un blocco su un *piano inclinato* di angolo $alpha_m$ (_angolo medio dell'elica_ del filetto), trascurando momentaneamente l'inclinazione laterale del profilo triangolare.

#grid(
  columns: (1.2fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [*Avvitamento e serraggio:*
  Durante il serraggio, il filetto della vite (il blocco) tende a risalire lungo il piano inclinato della madrevite. Sulla superficie di contatto si sviluppano:
  - Una componente di reazione normale alla superficie di contatto, $F_N$.
  - Una forza di attrito $F_("attrito") = f dot F_N$, parallela al piano inclinato e opposta al verso del moto relativo.

  La somma vettoriale di $F_N$ e $F_("attrito")$ fornisce la *forza resistente all'avvitamento* $F_"RES"$, inclinata rispetto alla normale $F_N$ dell'*angolo di attrito* $phi.alt$, definito dalla relazione:

  $ tan phi.alt = f $

  dove $f$ è il coefficiente di attrito tra i materiali della vite e della madrevite.

  Per riportare l'equilibrio dal sistema locale solidale al piano inclinato al *sistema di riferimento globale* del bullone (direzione assiale $V$ e direzione tangenziale/circonferenziale $U$), la forza applicata dall'esterno che equilibra $F_"RES"$ (uguale in modulo e opposta in verso) viene scomposta in una componente assiale $F_v$ e in una componente circonferenziale $F_U$. Poiché l'angolo complessivo formato tra $F_"RES"$ e la direzione verticale $V$ è pari a $(alpha_m + phi.alt)$, dalla trigonometria si ottiene:

  $ F_U = F_v tan(alpha_m + phi.alt) $],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig09.typ"]
)

Poiché la forza tangenziale $F_U$ agisce mediamente a una distanza dall'asse della vite pari al raggio medio $frac(d_m, 2)$ (dove $d_m$ è il diametro medio della filettatura, corrispondente a $d_2$), il momento torcente di serraggio necessario a vincere la resistenza sui filetti vale:

$ M_T = F_U frac(d_m, 2) = frac(F_v, 2) [ d_m dot tan(alpha_m + phi.alt) ] $

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [*Svitamento e condizione di svitamento spontaneo:*
  In fase di svitamento, il moto relativo lungo il piano inclinato si inverte (il filetto scende) e di conseguenza, mentre la reazione normale $F_N$ dovuta alla pressione mantiene direzione e verso invariati, la forza di attrito $F_("attrito")$ si ribalta di $180degree$ per opporsi alla discesa.

  Riportando la nuova risultante $F_"RES"$ dal sistema locale al sistema globale $(U, V)$ del bullone, nel _caso generale_ in cui l'angolo d'attrito è maggiore dell'angolo d'inclinazione dell'elica ($phi.alt > alpha_m$), $F_"RES"$ cade dalla parte opposta rispetto alla verticale, formando con $F_v$ l'angolo $(phi.alt - alpha_m)$ e invertendo il verso della componente tangenziale $F_U$. Il momento necessario allo svitamento risulta opposto a quello di serraggio:

  $ M_("svit") = -F_U frac(d_m, 2) = -frac(F_v, 2) [d_m dot tan(phi.alt - alpha_m)] =\  frac(F_v, 2) [d_m dot tan(alpha_m - phi.alt)] $

  Pertanto, se $phi.alt > alpha_m$, si ha $M_("svit") < 0$: l'attrito impedisce il moto spontaneo e occorre applicare un momento di segno opposto per realizzare lo _svitamento comandato_.],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig10.typ"]
)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Confrontando i due regimi di equilibrio in apertura illustrati negli schemi a fianco:
  - *Caso generale ($phi.alt > alpha_m$):* l'angolo di attrito contiene l'angolo dell'elica, $F_U$ punta in verso opposto al serraggio e si ha _autofrenamento_ ($M_("svit") < 0$); le due parti si mantengono bloccate in posizione per attrito finché non si applica una coppia di apertura esterna (_svitamento comandato_).
  - *Caso particolare ($phi.alt < alpha_m$):* l'angolo di attrito è inferiore all'angolo dell'elica; la risultante $F_"RES"$ rimane dallo stesso lato della verticale rispetto all'avvitamento e la componente $F_U$ conserva il medesimo verso del serraggio:

  $ M = F_U frac(d_m, 2) = frac(F_v, 2) [d_m dot tan(alpha_m - phi.alt)] > 0 quad "se " phi.alt < alpha_m $

  In tale condizione, il collegamento tende allo *svitamento spontaneo* (_autosvitamento_), soprattutto in presenza di piccoli disturbi o vibrazioni: un eventuale momento positivo applicato nel verso di serraggio agirebbe in realtà per frenare lo svitamento spontaneo.],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig11.typ"]
)

=== Attrito al sottotesta
Per tenere conto anche dell'attrito sviluppato sulla superficie di contatto anulare del sottotesta (o del dado) in rotazione rispetto al pezzo o alla rondella, si aggiunge il contributo di un momento resistente di attrito agente su un *diametro efficace del sottotesta* $d_t$, caratterizzato da un coefficiente di attrito specifico $f_s = tan phi.alt_s$ (generalmente distinto da $f = tan phi.alt$, poiché i materiali di vite e dado/madrevite possono essere uguali tra loro mentre i materiali tra sottotesta e pezzo o rondella sono spesso diversi):

$ M_T = frac(F_v, 2) [d_m dot tan(alpha_m + phi.alt) + d_t dot tan phi.alt_s], quad quad M_("svit") = frac(F_v, 2) [d_m dot tan(alpha_m - phi.alt) - d_t dot tan phi.alt_s] $

=== Effetto della forma triangolare o trapezoidale del filetto
#grid(
  columns: (1.5fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Nei filetti a profilo triangolare e trapezoidale esiste un secondo piano inclinato dovuto all'inclinazione $alpha$ del fianco del filetto rispetto alla direzione radiale (per le filettature metriche, $2 alpha = 60degree arrow.r.double alpha = 30degree$). La forza normale effettiva agente perpendicolarmente al fianco del filetto non è $F_N$, bensì la sua proiezione $frac(F_N, cos alpha)$. Di conseguenza, la forza d'attrito reale vale:

  $ F_("attrito") = tan phi.alt dot frac(F_N, cos alpha) $

  da cui si ricava:

  $ tan phi.alt = frac(F_("attrito") dot cos alpha, F_N) quad arrow.l.r.double quad frac(tan phi.alt, cos alpha) = frac(F_("attrito"), F_N) $],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig12.typ"]
)

Per mantenere la medesima struttura formale dell'equazione di serraggio, si definisce un *coefficiente d'attrito apparente* (o equivalente) $tan phi.alt'$ (talvolta indicato come $tan phi.alt^*$):

$ tan phi.alt' = frac(tan phi.alt, cos alpha) $

=== Formulazione generale e approssimazione lineare
Sostituendo $phi.alt$ con $phi.alt'$, le equazioni complete per il momento di serraggio e di svitamento diventano:

$ M_T = frac(F_v, 2) [d_m dot tan(alpha_m + phi.alt') + d_t dot tan phi.alt_s], quad quad M_("svit") = frac(F_v, 2) [d_m dot tan(alpha_m - phi.alt') - d_t dot tan phi.alt_s] $

dove:
#grid(
  columns: (1.1fr, 1.3fr),
  column-gutter: 1em,
  align: (left + top, left + top),
  [
    - $F_v$ = forza assiale agente sulla vite;
    - $M_T$ = momento di serraggio;
    - $M_("svit")$ = momento di svitamento;
    - $d_m$ = diametro medio del filetto;
    - $tan phi.alt = f$ = attrito vite–madrevite;
  ],
  [
    - $d_t$ = diametro efficace sottotesta (o dado–pezzo);
    - $tan phi.alt_s = f_s$ = attrito sottotesta–pezzi;
    - $tan phi.alt' = frac(tan phi.alt, cos alpha)$ = attrito apparente ($alpha = 30degree$ metriche);
    - $alpha_m$ = angolo dell'elica, con $tan alpha_m = frac(p, pi dot d_m)$.
  ],
)

Infine, assumendo in prima approssimazione per piccoli angoli che $tan(alpha_m + phi.alt') tilde.eq tan alpha_m + tan phi.alt'$ e sostituendo l'espressione di $tan alpha_m$ e $tan phi.alt'$, il momento di serraggio viene espresso nella *forma a tre addendi* comunemente adottata nella letteratura tecnica e nelle normative (in particolare in quella _tedesca_ e _americana_, che separa il contributo geometrico del passo, quello dell'attrito sui filetti inclinati e quello dell'attrito al sottotesta):

$ M_T = frac(F_v, 2) (d_m dot tan alpha_m + d_m dot tan phi.alt' + d_t dot tan phi.alt_s) = frac(F_v, 2) (frac(p, pi) + d_m dot frac(tan phi.alt, cos alpha) + d_t dot tan phi.alt_s) $

Per filettature molto comuni, note la geometria e i coefficienti d'attrito tipici, i manuali condensano spesso i tre termini in moltiplicatori numerici tabellati che appaiono empirici ma derivano direttamente dagli equilibri geometrici qui ricavati.

#nota[
  *Domanda aperta d'esame — Derivazione di $M_T$:* allo scritto può essere richiesto di ricavare la formula del momento di serraggio partendo dallo schema del *piano inclinato* ($F_N$, $F_("attrito")$, $F_"RES"$, passaggio al sistema globale $F_U, F_v$ con $M_T = F_U d_m / 2$), per poi introdurre progressivamente il _coefficiente d'attrito apparente_ $tan phi.alt' = (tan phi.alt)/(cos alpha)$ (effetto della doppia pendenza del filetto triangolare/trapezio) e l'addendo dell'_attrito al sottotesta_ $d_t tan phi.alt_s$. Ricordare inoltre la condizione di *autofrenamento* ($phi.alt' > alpha_m$, quindi $M_("svit") < 0$) rispetto a quella di *svitamento spontaneo* ($phi.alt' < alpha_m$).
]

#pagebreak(weak: true)
== Resistenza

=== Sollecitazioni e resistenza del fusto della vite

Nell'analisi delle sollecitazioni agenti sul fusto della vite durante il serraggio (nel tratto compreso fra il sottotesta e la madrevite), occorre considerare la sola quota parte del momento di serraggio che fotografa l'interazione tra i filetti della vite e quelli della madrevite. Scompare pertanto il contributo opposto dall'attrito tra il sottotesta e la superficie del pezzo serrato, in quanto tale dissipazione non si scarica sul fusto della vite. La vite sopporta quindi simultaneamente un carico assiale $F_v$ e un momento torcente $M_T^"*"$ dovuto all'attrito sui filetti, espresso dai primi due addendi della formulazione del momento di serraggio:

$ M_T^"*" = frac(F_v, 2) (d_m dot tan alpha_m + d_m dot tan phi.alt') = frac(F_v, 2) ( frac(p, pi) + d_m dot frac(tan phi.alt, cos alpha) ) $

Il primo termine rappresenta l'azione legata all'inclinazione dell'elica (angolo $alpha_m$, passo $p$), mentre il secondo tiene conto dell'attrito mediante l'angolo $phi.alt'$, che incorpora il fatto che le superfici di contatto sono doppiamente inclinate sia nella direzione dell'elica sia per l'inclinazione $alpha$ del fianco del filetto rispetto alla sezione trasversale del fusto.

Dal punto di vista del calcolo delle sollecitazioni, occorre stabilire quale sia la *sezione resistente* della vite. Nella letteratura tecnica più conservativa si assume che il filetto non concorra minimamente alla resistenza e non offra alcun effetto di rinforzo: si considera quindi utile la sola sezione minima interna alla filettatura, ossia il cilindro di nocciolo di *diametro di nocciolo* $d_n$ (corrispondente al diametro di fondo gola $d_3$, ricavabile dalle tabelle). L'area di nocciolo $A_n$ e il modulo di resistenza a torsione $W_t$ valgono dunque:

$ A_n = frac(pi d_n^2, 4), quad quad W_t = frac(pi d_n^3, 16) $

Altre normative (ad esempio la normativa tedesca) ritengono invece che una piccola porzione alla radice del filetto partecipi alla resistenza della sezione trasversale, definendo un diametro leggermente superiore al diametro di nocciolo, indicato come *diametro della sezione resistente* ($d_"res"$). In ogni applicazione progettuale ci si attiene alla sezione resistente prescritta dalla normativa tecnica adottata.

Durante la fase di serraggio, analogamente a quanto avviene in un albero di trasmissione soggetto a una coppia motrice contrastata da una coppia resistente, la coppia di serraggio viene contrastata dalle resistenze d'attrito e torce elasticamente il fusto della vite. Sul fusto agiscono dunque simultaneamente una tensione normale assiale $sigma_a$ (dove il pedice $a$ indica esclusivamente la direzione _assiale_ della vite, anche in condizioni statiche, e non una tensione alternata) e una tensione tangenziale torsionale $tau$ (calcolabile con la teoria della trave per sezione circolare utilizzando $M_T^"*"$):

$ sigma_a = frac(4 dot F_v, pi dot d_n^2), quad quad tau = frac(16 dot M_T^"*", pi dot d_n^3) $

Applicando il criterio di resistenza di *Von Mises*, la tensione ideale equivalente $sigma_("id")$ si scrive come:

$ sigma_("id") = sqrt(sigma_a^2 + 3 dot tau^2) = sigma_a dot sqrt(1 + 3 dot (frac(tau, sigma_a))^2) $

Esplicitando il rapporto $tau / sigma_a$ tramite l'espressione di $M_T^"*"$, si ottiene:

$ frac(tau, sigma_a) = frac(16 dot M_T^"*", pi dot d_n^3) dot frac(pi dot d_n^2, 4 dot F_v) = frac(4, d_n dot F_v) dot frac(F_v, 2) ( frac(p, pi) + d_m dot frac(tan phi.alt, cos alpha) ) = frac(2, d_n) ( frac(p, pi) + d_m dot frac(tan phi.alt, cos alpha) ) $

Definendo il *fattore adimensionale* $k$, che dipende esclusivamente dai parametri geometrici della filettatura e dal coefficiente d'attrito:

$ k = [ frac(2, d_n) ( frac(p, pi) + d_m dot frac(tan phi.alt, cos alpha) ) ] $

#block(width: 100%, breakable: false)[
  la tensione ideale equivalente assume la forma compatta:

  $ sigma_("id") = sigma_a dot sqrt(1 + 3 dot k^2) arrow.r.double sigma_a = frac(sigma_("id"), sqrt(1 + 3 dot k^2)) tilde.eq frac(sigma_("id"), 1.3) $
]

Per i valori geometrici e d'attrito tipici della bulloneria, infatti, il termine $sqrt(1 + 3 dot k^2)$ si attesta intorno a $1.3$; nella manualistica industriale si utilizza spesso questo fattore correttivo del $30\%$ per correlare rapidamente la tensione assiale sul fusto alla tensione equivalente comprensiva della torsione.

=== Forza assiale limite, momento di serraggio e coefficienti d'attrito

Il collegamento filettato deve lavorare in campo lineare elastico, poiché un eventuale snervamento (plasticizzazione) impedirebbe di garantire nel tempo l'interferenza, la pressione di contatto e l'attrito attesi tra le parti. La tensione limite di riferimento è pertanto il *limite elastico allo $0.2\%$*, $R_(p 0.2)$, ridotto tramite un fattore di scala $X$:

$ sigma_("id,lim") = X dot R_(p 0.2) arrow.r.double sigma_(a, "lim") = frac(X dot R_(p 0.2), sqrt(1 + 3 dot k^2)) $

Il fattore $X$ serve a sfruttare il più possibile il materiale in fase di precarico mantenendo al contempo un margine per assorbire l'incremento di forza che insorgerà durante l'esercizio. Tipicamente si assume $X = 0.9$ (pari al $90\%$ di $R_(p 0.2)$), sebbene in specifiche applicazioni o normative possa scendere a $0.80 div 0.85$.

Moltiplicando $sigma_(a, "lim")$ per l'area resistente $A_n$ si ottiene la *forza assiale limite* $F_(v, "lim")$ applicabile alla vite al montaggio, che rappresenta anche il punto di equilibrio nominale nel diagramma di interferenza, e il corrispondente *momento di serraggio totale* $M_T$ da prescrivere (comprensivo dell'attrito sotto testa):

$ F_(v, "lim") = sigma_(a, "lim") dot A_n = frac(X dot R_(p 0.2), sqrt(1 + 3 dot k^2)) dot frac(pi dot d_n^2, 4) $

$ M_T = frac(F_(v, "lim"), 2) ( frac(p, pi) + d_m dot frac(tan phi.alt, cos alpha) + d_t dot tan phi.alt_s ) $

Per i calcoli sulla bulloneria normale si assume un diametro medio di strisciamento sotto testa pari a $d_t tilde.eq 1.3 dot d$ (dove $d$ è il diametro nominale della vite), mentre in altri casi $d_t$ va valutato dal disegno costruttivo della vite.

Per quanto riguarda il *coefficiente d'attrito* $f = tan phi.alt$ nell'accoppiamento acciaio-acciaio, si riscontrano i seguenti intervalli sperimentali in funzione del trattamento superficiale e della lubrificazione:
- Viti brunite o fosfatate lubrificate con olio: $0.12 div 0.18$.
- Viti brunite o fosfatate lubrificate con $"MoS"_2$: $0.10 div 0.12$.
- Viti con zincatura galvanica: $0.12 div 0.18$.
- Viti con cadmiatura galvanica: $0.08 div 0.12$.

Nella valutazione della resistenza del fusto conviene assumere il *coefficiente d'attrito minimo* dell'intervallo sperimentale: a parità di momento di serraggio applicato, infatti, un attrito inferiore massimizza la forza assiale $F_v$ trasmessa al fusto e quindi la sollecitazione sul materiale. Al contrario, quando si valutano le condizioni funzionali o il rischio di svitamento autonomo in esercizio, occorre riferirsi al valore realistico dell'accoppiamento.

#nota[
  *Criteri di calcolo del fusto e scelta di $f$:* nella verifica di resistenza del fusto scegliere sempre $f_"min"$ nell'intervallo tabellato (condizione cautelativa che, a parità di $M_T$, massimizza $F_v$), mentre per funzionalità e rischio di svitamento adottare il valore realistico. Prestare inoltre attenzione ai simboli: qui $sigma_a$ indica la tensione normale _assiale_ (non alternata!) e la sezione resistente di riferimento è quella di nocciolo $d_n equiv d_3$ (oppure $d_"res"$ se prescritto dalla normativa tecnica adottata).
]

#block(width: 100%, breakable: false)[
  === Materiali per bulloneria (classi di resistenza)

  Nella normativa delle viti e dei bulloni i materiali sono identificati mediante *classi di resistenza* espresse da due numeri separati da un punto, nella forma $x.y$, dove:

  $ x = frac(R_m, 100), quad quad y = 10 dot frac(R_(p 0.2), R_m) $
]

Moltiplicando $x$ per $100$ si ottiene il carico unitario di rottura $R_m$ in $"MPa"$, mentre moltiplicando $R_m$ per $0.y$ (ovvero $y/10$) si ricava il limite di snervamento $R_(p 0.2)$ in $"MPa"$. Ad esempio, la classe $8.8$ indica $R_m = 800 "MPa"$ e $R_(p 0.2) = 0.8 dot 800 = 640 "MPa"$.

Le classi normalizzate previste sono: $3.6 - 4.6 - 4.8 - 5.6 - 5.8 - 6.6 - 8.8 - 10.9 - 12.9$, con un incremento progressivo sia della resistenza a rottura (da circa $300 "MPa"$ fino a $1200 "MPa"$) sia del rapporto tra snervamento e rottura. Per lavori di carpenteria nelle costruzioni sono prescritti una classe minima $8.8$ e un diametro minimo $"M"12$.

=== Resistenza dei filetti e distribuzione del carico sulle spire

#grid(
  columns: (1.2fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Le filettature unificate sono dimensionate in modo tale che la resistenza del filetto risulti superiore a quella del fusto; inoltre, all'interno dell'accoppiamento vite-madrevite, il filetto si trova sottoposto a un forte stato di compressione che tende a irrigidirlo. La sezione critica in cui si origina il cedimento è invece la sezione trasversale del fusto della vite, sia perché la sezione resistente è ridotta a quella del nocciolo, sia perché la gola del filetto agisce da intaglio producendo un'intensificazione locale delle tensioni. Per questi motivi, *di regola i filetti non devono essere verificati*.

  Il carico assiale applicato al collegamento non si ripartisce uniformemente su tutte le spire in presa, ma decresce rapidamente a partire dai primi filetti: *i primi $5 div 6$ filetti (spire) sostengono circa il $90\%$ del carico complessivo*. Non ha quindi utilità aumentare eccessivamente l'altezza della madrevite per incrementare la capacità portante, poiché il trasferimento del carico si esaurisce nei primi $5 div 6$ filetti.

  In un dado convenzionale, il primo filetto in presa sopporta circa il $35\%$ del carico, il secondo intorno al $20 div 25\%$, per poi scendere progressivamente fino a circa il $6\%$ sull'ultimo filetto; la zona di massima concentrazione tensionale alla base del dado costituisce quindi il punto critico dell'interazione. Un allungamento del dado comporta solo una modesta riduzione del picco iniziale. È invece molto efficace modificare geometricamente il dado per renderlo più deformabile nella zona iniziale di presa, ricavando una porzione alleggerita troncoconica (con parte piena superiore) alla base del dado stesso: invertendo o riducendo fortemente la compressione locale in tale zona cedevole (che si deforma a trazione/flessione locale sottraendosi al sovraccarico), il carico si ridistribuisce in modo molto più uniforme, abbattendo il picco sul primo filetto a circa il $15\%$ e portando le spire centrali e terminali a contribuire in misura significativa (oltre il $10\%$ sugli ultimi filetti per _effetto di bordo_).],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig13.typ"]
)

=== Effetto dei carichi assiali esterni e diagramma di forzamento

#block(breakable: false)[
  #grid(
    columns: (1fr, auto),
    column-gutter: 1.5em,
    align: (left + horizon, center + horizon),
    [In assenza di carichi assiali esterni, la forza di trazione nella vite $F_v$ e la forza di compressione esercitata sulle parti serrate $F_p$ si trovano in equilibrio:

    $ |F_v| = |F_p| $

    Se in esercizio si applica un *carico assiale esterno* $C$ (ad esempio nel sottotesta del dado o sugli elementi collegati) che tende a divaricare le parti serrate e ad allungare ulteriormente la vite, la forza sulla vite cresce mentre si allevia la compressione tra le parti.],
    [#include "figs/collegamenti-filettati/collegamenti-filettati-fig14.typ"]
  )
]

Il sistema raggiunge così una nuova condizione di equilibrio mantenendo *immutata l'interferenza geometrica complessiva* $i = u_v + u_p$:

$ |F'_p| + C = |F'_v| $

#block(breakable: false)[
  #grid(
    columns: (1fr, auto),
    column-gutter: 1.5em,
    align: (left + horizon, center + horizon),
    [Nel *diagramma di forzamento* (o di interferenza), che riporta sulle ordinate le forze $|F_p|, |F_v|$ e sulle ascisse gli spostamenti $u$ (allungamento $u_v$ della vite e accorciamento $u_p$ delle parti), il punto di equilibrio al serraggio corrisponde all'intersezione tra la caratteristica elastica della vite (retta passante per l'origine) e quella delle parti serrate (retta con pendenza negativa che interseca l'asse $u$ in $u = i$). Applicando il carico $C$, rappresentato da un segmento verticale inserito tra le due caratteristiche elastiche a destra del punto di equilibrio iniziale (corrispondente a un incremento di spostamento $Delta u$), la forza sulla vite aumenta di una quota parte $Delta C_v$ fino a $F'_v$, mentre la forza di compressione sulle parti si riduce di una quota parte $Delta C_p$ fino a $F'_p$:

    $ F'_v = |F_v| + Delta C_v, \ F'_p = |F_p| - Delta C_p, \ C = Delta C_v + Delta C_p $],
    [#include "figs/collegamenti-filettati/collegamenti-filettati-fig15.typ"]
  )
]

#block(breakable: false)[
  #grid(
    columns: (1fr, auto),
    column-gutter: 1.4em,
    align: (left + horizon, center + horizon),
    [Esprimendo gli spostamenti in funzione delle forze tramite le deformabilità (cedevolezze) $delta_v$ della vite e $delta_p$ delle parti serrate, si ricavano i *fattori di ripartizione del carico esterno*:

    $ C = Delta C_p + Delta C_v = frac(Delta u, delta_p) + frac(Delta u, delta_v) = Delta u frac(delta_v + delta_p, delta_p dot delta_v) $

    $ frac(Delta C_v, C) = frac(Delta u, delta_v) dot frac(delta_p dot delta_v, Delta u dot (delta_v + delta_p)) = frac(delta_p, delta_v + delta_p) $

    Da cui seguono le formule di ripartizione (analoghe a una _regola della leva_):

    $ Delta C_v = C frac(delta_p, delta_v + delta_p), quad quad Delta C_p = C frac(delta_v, delta_v + delta_p) $],
    [#include "figs/collegamenti-filettati/collegamenti-filettati-fig16.typ"]
  )
]

=== Stima della deformabilità della vite e dei pezzi serrati

#block(breakable: false)[
  #grid(
    columns: (1fr, auto),
    column-gutter: 1.5em,
    align: (left + horizon, center + horizon),
    [Per determinare analiticamente i fattori di ripartizione occorre calcolare le deformabilità $delta_v$ e $delta_p$. Applicando la teoria della trave caricata a sforzo normale $F_v$, la tensione assiale $sigma = F_v / A$ genera per la legge di Hooke una deformazione $epsilon.alt = sigma / E = F_v / (E A)$. Integrando la relazione $epsilon.alt = (d u)/(d x)$ lungo la lunghezza $L$ a sezione costante si ottiene lo spostamento $u = F_v L / (E A)$, da cui la *deformabilità* (reciproco della rigidezza assiale $K = E A / L$):],
    [#include "figs/collegamenti-filettati/collegamenti-filettati-fig17.typ"]
  )
]

$ delta = frac(u, F) = frac(L, E dot A) $

Poiché il fusto della vite presenta generalmente tratti a sezione diversa all'interno della lunghezza serrata $L_p$ (tratto non filettato $l_1, A_1$, eventuale tratto centrale alleggerito $l_2, A_2$, tratto filettato $l_3, A_3$ fino alla madrevite), la *deformabilità complessiva* $delta_v$ della vite (di diametro nominale $d$ e modulo elastico $E_v$) si calcola come somma dei contributi in serie:

$ delta_v = frac(u_v, F_v) = frac(L_v, E_v dot A_v) = sum frac(l_(i, "efficace"), E_v dot A_i) = frac(1, E_v) ( frac(l_1 + 0.4 dot d, A_1) + frac(l_2, A_2) + frac(l_3 + 0.4 dot d, A_3) ) $

I termini aggiuntivi $0.4 dot d$ tengono conto della cedevolezza elastica localizzata nella testa della vite e nella zona impegnata del dado (poiché la deformazione non termina bruscamente in corrispondenza dei piani di sottotesta e sottodado): si estende pertanto idealmente la lunghezza efficace del primo e dell'ultimo tratto di una quantità pari al $40\%$ del diametro, mantenendo le rispettive aree $A_1$ e $A_3$. L'area $A_3$ del tratto filettato è valutata utilizzando il diametro medio $d_m$ (_area media_). La formula va adattata alla specifica geometria della vite impiegata.

Per quanto riguarda i pezzi serrati, il calcolo esatto richiederebbe la conoscenza della distribuzione reale delle tensioni e deformazioni da schiacciamento. In prima approssimazione ci si riconduce a un *cilindro cavo equivalente* di area $A_p$ tale da produrre la stessa contrazione assiale del caso reale a parità di carico:

$ delta_p = frac(u_p, F_p) = frac(L_p, E_p A_p) quad "(materiali dei pezzi serrati uguali)" $

$ delta_p = frac(1, A_p) sum frac(L_(p i), E_(p i)) quad "(materiali dei pezzi serrati diversi)" $

Per la stima dell'area equivalente $A_p$, indicando con $D_p$ il diametro esterno del pezzo serrato, $d_f$ il diametro del foro, $d_(e t)$ (o $D_(e t)$) il diametro esterno della testa della vite e $D$ il diametro nominale della vite (equivalente a $d$), si distinguono tre casi in base al rapporto $D_p / d_(e t)$:

#grid(
  columns: (0.9fr, 1.15fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [*Caso a) $D_p / d_(e t) lt.eq 1$:* l'elemento serrato è contenuto all'interno della proiezione del sottotesta e si comporta come un corpo traviforme interamente soggetto a pressione, senza _cono d'ombra_ laterale. La sezione compressa coincide quindi uniformemente con l'intera corona circolare:

  $ A_p = frac(pi, 4) (D_p^2 - d_f^2) $],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig18.typ"]
)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [*Caso b) $D_p / d_(e t) = 1 div 3$:* la zona interessata dalla compressione si allarga a tronco di cono (*cono di pressione*), ma l'estensione trasversale del solido non è sufficiente a contenerlo interamente fino all'interfaccia centrale: il cono viene quindi _troncato_ dal bordo cilindrico esterno $D_p$ e delimitato in parte dall'inclinazione del cono e in parte dalla parete esterna. Definita la lunghezza efficace $L_p^"*" = min(L_p; 8D)$:],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig19.typ"]
)

$ A_p = frac(pi, 4)(d_(e t)^2 - d_f^2) + frac(pi, 8)(frac(D_p, d_(e t)) - 1)(0.2 dot d_(e t) dot L_p^"*" + frac(L_p^("*2"), 100)) $

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [*Caso c) $D_p / d_(e t) gt.eq 3$:* i pezzi serrati sono molto estesi trasversalmente, per cui il *cono di pressione* è completamente contenuto all'interno del volume del solido senza raggiungere i bordi laterali, raggiungendo la sua sezione massima all'interfaccia tra le parti. Con $L_p^"*" = min(L_p; 8D)$:

  $ A_p = frac(pi, 4)[(d_(e t) + 0.1 dot L_p^"*")^2 - d_f^2] $],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig20.typ"]
)

#nota[
  *Cosa ricordare a memoria su $delta_v$ e $delta_p$:* la deformabilità della vite $delta_v = sum l_(i, "eff") / (E_v A_i)$ *va saputa ricavare a memoria* dalla teoria della trave, identificando ciascun tratto del fusto, i termini aggiuntivi $0.4 d$ per la cedevolezza locale di testa e dado e l'_area media_ $A_3(d_m)$ del tratto filettato. Le formule analitiche di $A_p$ dei casi _b)_ e _c)_ *non vanno imparate a memoria* (sono fornite da manuale o nella traccia d'esame), ma è essenziale saper spiegare il modello fisico del *cono di pressione* (cilindro intero nel caso _a)_, cono troncato dal bordo esterno nel caso _b)_, cono interamente contenuto nel solido nel caso _c)_).
]

=== Accorgimenti costruttivi per diminuire il carico sulle viti

Dall'espressione $Delta C_v = C frac(delta_p, delta_v + delta_p)$ risulta che, a parità di carico esterno $C$, la quota parte di carico che grava sulla vite diminuisce all'aumentare della deformabilità $delta_v$ della vite stessa (mentre $Delta C_p$ aumenta). Ciò è particolarmente vantaggioso poiché la vite ha sezione minore ed è sollecitata a trazione, risultando più critica (specie a fatica) rispetto alle parti serrate in compressione, che beneficiano di una resistenza a fatica maggiore. Poiché $delta_v = L / (E A)$, per incrementare $delta_v$ si può agire aumentando la lunghezza $L$ a numeratore oppure riducendo la sezione $A$ a denominatore:

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [*Aumento della lunghezza della vite:* si interpone ad esempio un *distanziale* cilindrico impiegando una vite con gambo completamente filettato. Sebbene l'allungamento incrementi anche la lunghezza serrata e quindi la deformabilità $delta_p$ delle parti, dimensionando opportunamente la sezione del distanziale è possibile far crescere $delta_v$ in misura significativamente maggiore rispetto a $delta_p$.],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig21.typ"]
)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Nel diagramma di forzamento, $F_(v, "lim")$ rimane invariata (dipendendo dal diametro di nocciolo $d_n$), mentre l'aumento di $delta_v$ accresce l'angolo della retta della vite rispetto alla verticale, facendola _accasciare_ verso l'asse delle ascisse $u$. Per alloggiare lo stesso segmento di carico $C$, si guadagna margine a spese dei pezzi: $Delta C_v$ diminuisce a beneficio della vite (più debole e in trazione) mentre $Delta C_p$ aumenta.],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig22.typ"]
)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [*Impiego di viti con fusto alleggerito:* si riduce il diametro del gambo non filettato a un valore calibrato $d_g < d_n$ (area $A_g = pi d_g^2 / 4$). In questo caso la sezione critica non è più quella di nocciolo, bensì la sezione calibrata alleggerita $A_g$, in base alla quale devono essere ricalcolati il fattore $k$, la forza assiale limite $F_(v, "lim")$ e il momento di serraggio $M_T$.],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig23.typ"]
)

$ k = [frac(2, d_g)(frac(p, pi) + d_m dot frac(tan phi.alt, cos alpha))], quad quad F_(v, "lim") = sigma_(a, "lim") dot A_g = frac(X dot R_(p 0.2), sqrt(1 + 3 dot k^2)) dot frac(pi dot d_g^2, 4) $

$ M_T = frac(F_(v, "lim"), 2)(frac(p, pi) + d_m dot frac(tan phi.alt, cos alpha) + d_t dot tan phi.alt_s) $

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Nel diagramma di forzamento, a parità di deformabilità del pezzo $delta_p$, l'alleggerimento esercita un *doppio effetto*: la retta della vite si inclina maggiormente verso l'asse $u$ e il punto di intersezione iniziale scende a un livello inferiore $F_(v, "lim") " (alleggerita)"$. Nonostante la riduzione della sezione resistente $A_g$ sembri apparentemente svantaggiosa, la corrispondente diminuzione percentuale della quota parte di carico $Delta C_v$ scaricata sulla vite in esercizio (e soprattutto sui filetti intagliati) compensa la riduzione d'area, rendendo tale soluzione particolarmente efficace a fatica.],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig24.typ"]
)

=== Incertezze di montaggio e allentamenti in esercizio

Il carico iniziale di trazione sulla vite e di compressione sui pezzi serrati è imposto tramite il momento di serraggio $M_T$ riferito alla condizione nominale di equilibrio $F_v = F_p$. In esercizio, tuttavia, il carico residuo di compressione sui pezzi $F_p$ può ridursi significativamente per tre cause:
- incertezze sulla forza $F_v$ al montaggio e sul momento applicato;
- allentamento del collegamento dovuto ad assestamenti superficiali indotti da vibrazioni o carichi ciclici;
- azione del carico esterno ($Delta C_p$).

=== Incertezze sulla forza al montaggio

Le incertezze al serraggio derivano da due fattori principali:
- *Incertezza sul coefficiente d'attrito:* soprattutto in presenza di lubrificazione o rivestimenti, il valore reale dell'attrito non è noto con precisione; all'aumentare del coefficiente d'attrito, a parità di momento applicato, diminuisce la forza assiale effettiva sulla vite.
- *Incertezza sulla misura del momento applicato:* l'attrezzatura utilizzata dall'operatore può introdurre errori di misura o di lettura, oppure presentare una deriva di taratura; le attrezzature di officina sono tarate in modo che eventuali scostamenti portino a un momento applicato inferiore a quello impostato.

Si definisce l'*indice di incertezza al serraggio* $I$ come il rapporto tra la forza massima nominale (desiderata) e la forza minima effettivamente trasmissibile sullo strumento:

$ I = frac(F_(v, "max"), F_(v, "min")) = frac(F_(v, "lim"), F_(v, "min")) $

I valori tipici di $I$ dipendono dalla tecnica e dallo strumento di serraggio adottati:
- Serraggio con chiave dinamometrica: $I = 1.6$.
- Serraggio con avvitatore con taratura periodica: $I = 2.5$.
- Serraggio manuale o senza taratura periodica: $I = 4$.

Dal punto di vista metrologico e strumentale, è bene distinguere tra due utensili spesso confusi nel linguaggio comune di officina: l'*avvitatore (o chiave a scatto) con taratura periodica* ($I = 2.5$, impropriamente chiamato "chiave dinamometrica" nell'uso quotidiano) non misura istantaneamente la coppia, ma funge da limitatore tramite una frizione o meccanismo di stop che scatta ("clic") e va in folle al raggiungimento del valore preimpostato con ghiera/pomello, risultando vulnerabile a derive di taratura per temperatura, vibrazioni o manomissioni. La *chiave dinamometrica vera e propria* ($I = 1.6$) esegue invece una misura istantanea e diretta della coppia applicata in tempo reale: nei modelli meccanici a scala graduata permane il rischio di errore di lettura da parte dell'operatore, sensibilmente ridotto nelle moderne chiavi dinamometriche elettroniche a display digitale. Nell'impiego pratico (come nel serraggio delle viti di piastre di sterzo motociclistiche alla coppia prescritta, ad esempio $17 "Nm"$), tali utensili rispondono alla doppia esigenza di non eccedere la resistenza della vite evitandone la rottura e, al tempo stesso, di non scendere sotto il carico minimo necessario a mantenere serrate le parti senza perdita delle viti o slittamenti.

=== Allentamento del collegamento per assestamento

Nel tempo, sotto l'azione di forze esterne e vibrazioni (assiali o trasversali/tangenziali), le micro-asperità delle superfici a contatto si schiacciano e si assestano modificando la rugosità. Ciò comporta una *perdita di interferenza* $Delta i$ (espressa in $mu"m"$) e una conseguente perdita di forza sulla vite $Delta F_v$. I valori di $Delta i$ dipendono dal numero di superfici di interfaccia ($"N° superfici"$), dalla direzione delle forze esterne e dalla rugosità media $R_a$:

#align(center)[
  #table(
    columns: 5,
    align: center + horizon,
    stroke: 0.5pt + luma(140),
    inset: 6pt,
    fill: (_, y) => if y < 3 { luma(240) },
    table.header(
      table.cell(colspan: 5)[*Valori di $Delta i$ in $mu"m"$*],
      table.cell(rowspan: 2)[*N° superfici*],
      table.cell(colspan: 2)[*Forze assiali*],
      table.cell(colspan: 2)[*Forze tangenziali*],
      [$R_a = 1.6 thin mu"m"$], [$R_a = 0.8 thin mu"m"$], [$R_a = 1.6 thin mu"m"$], [$R_a = 0.8 thin mu"m"$],
    ),
    [2], [13], [10], [20], [13],
    [3], [16], [12], [28], [16],
    [4], [20], [14], [35], [20],
    [5], [25], [16], [42], [25],
    [6], [30], [18], [50], [30],
  )
]

Occorre prestare particolare attenzione al conteggio del numero di superfici ($"N° sup"$), che corrisponde al numero di interfacce di contatto lungo il serraggio e non al numero di corpi serrati: per un singolo corpo bloccato fra sottotesta e dado si hanno $"N° sup" = 2$ (sottotesta e sottodado), mentre per due corpi impilati si hanno $"N° sup" = 3$ (sottotesta, interfaccia tra i due corpi e sottodado); in generale, il numero di superfici supera di un'unità il numero dei corpi serrati. Inoltre, lavorando abitualmente in millimetri, è indispensabile convertire $Delta i$ da micrometri ($mu"m"$) a millimetri ($"mm"$).

#nota[
  *Errori ricorrenti negli esercizi d'esame:*
  1. *Conteggio delle superfici di assestamento:* $"N° superfici" = N_"corpi" + 1$ (per 2 blocchi impilati le interfacce sono $3$: sottotesta, interfaccia interna e sottodado).
  2. *Conversione delle unità:* i valori tabellati di $Delta i$ sono espressi in $mu"m"$ e vanno sempre convertiti in $"mm"$ ($1 thin mu"m" = 10^(-3) "mm"$) prima del calcolo di $Delta F_v$.
  3. *Ripartizione del carico tra più bulloni:* verificare sempre se il testo fornisce il carico globale $F_"tot"$ del collegamento (es. testa di biella con $2$ bulloni $arrow.r.double C = F_"tot" / 2$), dividendolo per il numero di viti prima delle verifiche.
]

=== Effetto globale di incertezze e allentamento sul diagramma

#grid(
  columns: (1fr, 1fr),
  column-gutter: 2em,
  align: (left + horizon, center + horizon),
  [Combinando l'incertezza al montaggio e la perdita di interferenza per assestamento, sul diagramma di forzamento compaiono *tre triangoli di interferenza concentrici*:
  1. Il *triangolo esterno* (nominale), con vertice a $F_(v, "lim") = |F_p| = |F_v|$ e interferenza nominale $i$.
  2. Il *triangolo intermedio*, con vertice abbassato a $F_(v, "min") = frac(F_(v, "lim"), I)$ per effetto dell'incertezza di serraggio.
  3. Il *triangolo interno*, ottenuto traslando verso sinistra di $Delta i$ la caratteristica del pezzo parallelamente a se stessa, il cui vertice corrisponde a una perdita aggiuntiva di forza $Delta F_v$:

  $ frac(Delta F_v, Delta i) = frac(F_v, i) = frac(F_v, F_v (delta_v + delta_p)) arrow.r.double Delta F_v = frac(Delta i, delta_v + delta_p) $],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig25.typ"]
)

Il precarico minimo residuo prima dell'applicazione del carico esterno diventa pertanto $frac(F_(v, "lim"), I) - Delta F_v$. Il *triangolo esterno* più grande viene impiegato per la verifica di resistenza statica della vite (condizione più gravosa per il materiale), mentre il *triangolo interno* più piccolo viene impiegato per la verifica di funzionalità / carico minimo di serraggio (condizione più sfavorevole per la tenuta e l'aderenza tra le parti).

=== Procedura iterativa di progetto dei collegamenti filettati

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Nel calcolo progettuale di un collegamento filettato (che può comprendere più viti o bulloni, per cui il carico agente sul singolo elemento è $C = F_"tot" / n_"viti"$, ad esempio $C = F_"tot" / 2$ per i due bulloni di una testa di biella), si segue una *procedura iterativa* articolata nelle seguenti fasi:
  1. *Scelte iniziali:* definizione del numero di viti, della classe e tipologia del materiale e della dimensione della vite. In prima approssimazione, per dimensionare l'area resistente minima in modo da contenere le iterazioni anche in vista della fatica (in analogia al fattore $10$ usato nel predimensionamento degli alberi, ma qui con un margine ridotto), si adotta:

  $ A_"min" = (3 div 4) frac(C_"max", R_(p 0.2)) $],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig26.typ"]
)

2. *Calcolo dei parametri caratteristici:* determinazione di $k$, $F_(v, "lim")$, $M_T$, $delta_v$, $delta_p$, $Delta F_v$, $Delta C_v$ e $Delta C_p$.
3. *Verifiche:* esecuzione della verifica statica della vite, della verifica del carico minimo di serraggio e della verifica a fatica della vite.
4. *Iterazione:* qualora anche una sola delle verifiche non risulti soddisfatta, si apportano modifiche costruttive o dimensionali (sulle deformabilità, sul numero di viti, sul diametro o sulla classe del materiale) e si ripete il calcolo fino al soddisfacimento di tutte le condizioni.

=== Verifica statica della vite

La *verifica statica* viene condotta nelle condizioni peggiori per la sollecitazione del fusto, ovvero:
- supponendo applicata la forza limite $F_(v, "lim")$ calcolata al montaggio;
- senza considerare allentamenti né incertezze di montaggio (che ridurrebbero la forza agente);
- con il carico esterno massimo applicato $C_"max"$.

#block(width: 100%, breakable: false)[
  In teoria occorre verificare che la tensione equivalente di Von Mises non superi il limite di snervamento $R_(p 0.2)$:

  $ sigma_("id") = sqrt(sigma_v^2 + 3 dot tau_v^2) lt.eq R_(p 0.2) $
]

dove la tensione normale totale somma il contributo di precarico al serraggio $sigma_(a, "lim")$ e l'incremento di tensione assiale dovuto alla quota parte di carico esterno $Delta C_("max", v)$, mentre la tensione tangenziale resta quella immagazzinata al serraggio tramite $M_T^"*"$:

$ sigma_v = sigma_(a, "lim") + Delta sigma_("max", v) = frac(4 dot F_(v, "lim"), pi dot d_n^2) + frac(4 dot Delta C_("max", v), pi dot d_n^2), quad quad tau_v = frac(16 dot M_T^"*", pi dot d_n^3) $

In pratica, tenendo conto del fatto che $sigma_("id,lim") = X dot R_(p 0.2)$ è stata scelta appositamente al montaggio, nella manualistica si ritiene sufficiente verificare la disuguaglianza semplificata:

$ sigma_("id,lim") + Delta sigma_("max", v) lt.eq R_(p 0.2) quad "cioè" quad X dot R_(p 0.2) + Delta sigma_("max", v) lt.eq R_(p 0.2) $

Da cui derivano le espressioni immediate di controllo in termini di tensione o di carico:

$ Delta sigma_("max", v) lt.eq (1 - X) R_(p 0.2), quad quad Delta C_("max", v) lt.eq (1 - X) F_(p 0.2) $

dove $F_(p 0.2) = R_(p 0.2) dot A_n$ indica il carico assiale corrispondente al raggiungimento della tensione di snervamento $R_(p 0.2)$. Ad esempio, con un precarico al $90\%$ dello snervamento ($X = 0.9$), l'incremento di carico in esercizio sulla vite deve restare entro il residuo $10\%$.

Qualora la verifica statica non sia soddisfatta, i possibili interventi correttivi sono:
- cambiare la classe del materiale aumentandone la resistenza;
- aumentare il numero di viti (diminuendo così il carico $C$ per singola vite);
- diminuire la percentuale di utilizzo $X$ del materiale al montaggio (es. scendendo all'$80\%$);
- utilizzare viti più lunghe, quindi più deformabili, per ridurre $Delta C_v$.

Si osserva inoltre che *aumentare il diametro della vite non è sempre efficace*: sebbene aumenti l'area resistente diminuendo le tensioni a parità di forza, aumenta contemporaneamente la rigidezza della vite con la stessa legge quadratica (riducendo $delta_v$), facendo crescere la quota parte di carico $Delta C_v$ assorbita dalla vite, col rischio che le tensioni risultanti restino elevate o addirittura aumentino.

=== Caso delle viti alleggerite

L'impiego di *viti alleggerite* diminuisce la quota parte di carico $Delta C_v$ assorbita dalla vite, ma riduce la sezione resistente di riferimento a quella alleggerita ($d_g$, $A_g$), dove le tensioni restano comunque elevate. Nelle sezioni alleggerite la verifica statica va quindi eseguita calcolando la tensione ideale rispetto al diametro $d_g$:

$ sigma_("id") = sqrt(sigma_g^2 + 3 dot tau_g^2) lt.eq R_(p 0.2) $

$ sigma_g = frac(4 dot (F_(v, "lim") + Delta C_("max", v)), pi dot d_g^2), quad quad tau_g = frac(16 dot M_T^"*", pi dot d_g^3) $

In pratica, nel regime statico la diminuzione del carico $Delta C_v$ e la contestuale riduzione dell'area resistente $A_g$ tendono a bilanciarsi, per cui le viti alleggerite non offrono un vantaggio statico marcato rispetto alle viti normali; come si vedrà nella parte seguente, la loro convenienza diventa invece molto elevata nella *verifica a fatica*, perché scaricano l'intaglio critico della filettatura trasferendo le tensioni maggiori sul tratto di gambo liscio privo di intagli.

=== Sollecitazioni di flessione per errori di planarità

#grid(
  columns: (1.15fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Un fattore potenzialmente molto pericoloso per l'integrità della vite è la presenza di errori di montaggio o imperfezioni geometriche tali per cui le superfici di appoggio del sottotesta e dei pezzi non risultino perfettamente parallele. In tal caso, oltre a trazione e torsione, la vite si incurva subendo *sollecitazioni di flessione* parassite significative.],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig27.typ"]
)

Dall'equazione della linea elastica per una trave di lunghezza $L$ e diametro $D$ le cui sezioni terminali subiscono una rotazione relativa $alpha$, la curvatura è $frac(1, R) = frac(M, E J) = frac(alpha, L)$, da cui la tensione massima di flessione vale:

$ sigma_"max" = frac(M, J) dot frac(D, 2) = E dot frac(alpha, L) dot frac(D, 2) $

Considerando ad esempio una vite in acciaio con $E = 2 dot 10^5 "MPa"$, un errore di parallelismo di appena $alpha = 0.5 degree = frac(1, 114.6) "rad"$ e un rapporto $frac(D, L) = frac(1, 10)$, si sviluppa una tensione di flessione parassita pari a $sigma tilde.eq 87 "MPa"$, che si somma alle tensioni dovute al serraggio e ai carichi di esercizio. Per contenere questo effetto conviene impiegare *viti snelle* (rapporto $D/L$ ridotto) e prescrivere tolleranze di planarità sulle superfici di appoggio.

=== Verifica del carico minimo di serraggio

La *verifica di funzionalità* assicura che, anche nelle condizioni più sfavorevoli, la forza residua di compressione tra le parti serrate $F_(p, "min")$ non scenda mai al di sotto di un valore minimo prescritto $F_(p, "lim")$, necessario ad esempio per garantire la tenuta delle guarnizioni o per assicurare per attrito l'assenza di scorrimenti relativi tra i componenti.

Per tale verifica si opera sul *triangolo più interno* (il più piccolo) del diagramma di forzamento, che cumula sia la peggiore incertezza di serraggio (forza iniziale ridotta a $F_(v, "lim")/I$) sia la perdita completa per assestamento ($Delta F_v$). Applicando il carico esterno $C$ su tale triangolo, il punto di lavoro della parte serrata scende di $Delta C_p$ fino a $F_(p, "min")$, che deve soddisfare la condizione:

$ F_(p, "lim") lt.eq F_(p, "min") = frac(F_(v, "lim"), I) - Delta F_v - Delta C_p $

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Operativamente sul grafico, partendo dal vertice nominale $F_(v, "lim")$ si scende dapprima al vertice intermedio $F_(v, "lim")/I$, si sottrae poi il salto verticale $Delta F_v$ dovuto all'assestamento raggiungendo il vertice del triangolo più piccolo e infine si inserisce il carico esterno $C$, scendendo di $Delta C_p$ fino al punto di lavoro dei pezzi (triangolino blu), che deve restare al di sopra della soglia orizzontale blu $F_(p, "lim")$.

  Se si giunge a $F_(p, "min") = 0$, si verifica il *distacco completo* fra le parti serrate: vengono meno la tenuta e l'attrito del collegamento e l'intero carico esterno $C$ grava esclusivamente sulla vite, condizione da evitare assolutamente. Valori compresi tra $F_(p, "lim")$ e $0$ mantengono ancora il contatto fisico, ma con pressione insufficiente a garantire la tenuta o l'aderenza richieste.],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig28.typ"]
)

Se la verifica del carico minimo di serraggio non è soddisfatta, i possibili interventi correttivi consistono nel:
- diminuire le incertezze di montaggio utilizzando chiavi dinamometriche;
- lavorare più accuratamente le superfici dei pezzi serrati (riducendo la rugosità $R_a$ e quindi $Delta i$ e $Delta F_v$);
- cambiare la classe del materiale passando a una classe superiore (innalzando $F_(v, "lim")$);
- utilizzare viti meno deformabili (con cautela, poiché ciò aumenta $Delta C_v$ avvicinando il punto di lavoro alla verifica di resistenza);
- aumentare il numero di viti (diminuendo $C$);
- aumentare la deformabilità del pezzo (con attenzione, cercando un compromesso tra le esigenze di resistenza della vite e di funzionalità del giunto, valutabile graficamente sul diagramma di interferenza).

#nota[
  *Sintesi dei tre triangoli nelle due verifiche:*
  - *Verifica statica (resistenza della vite):* si usa il *triangolo esterno* (grande, vertice $F_(v, "lim")$), senza incertezze né allentamenti, verificando $Delta C_("max", v) lt.eq (1 - X) F_(p 0.2)$.
  - *Verifica di funzionalità (tenuta dei pezzi):* si usa il *triangolo interno* (piccolo, vertice $F_(v, "lim")/I - Delta F_v$), verificando $F_(p, "min") gt.eq F_(p, "lim") > 0$ ed evitando assolutamente il *distacco* ($F_(p, "min") = 0$).
  Il diagramma di interferenza permette di calibrare graficamente il compromesso tra resistenza della vite (che beneficia di viti più deformabili) e funzionalità dei pezzi (che richiede di mantenere alto il precarico residuo).
]

#pagebreak(weak: true)
== Fatica e casi particolari

=== Verifica a fatica della vite e diagramma di Haigh
#block(breakable: false)[
  #grid(
    columns: (1fr, auto),
    column-gutter: 1.4em,
    align: (left + horizon, center + horizon),
    [La *verifica a fatica* delle viti nelle normative tecniche (in particolare nella normativa tedesca _VDI 2230_) si basa sull'utilizzo di un *diagramma di Haigh* specifico per filettature di classi $8.8 div 12.9$, costruito per classi di resistenza dei materiali e per fasce dimensionali di vite piuttosto che per singoli materiali.

    Sul diagramma sono riportate in ascissa le tensioni medie adimensionalizzate rispetto al limite di snervamento ($sigma_m \/ R_(p 0.2)$, con estensione fino a $0.9$ nel diagramma considerato) e in ordinata la tensione alternata ammissibile a fatica $sigma_D$ espressa in $"MPa"$.],
    [#include "figs/collegamenti-filettati/collegamenti-filettati-fig29.typ"]
  )
]

Il grafico presenta due scale verticali distinte: la scala di sinistra ($40 div 80 "MPa"$) si riferisce alle *viti non rullate*, mentre la scala di destra ($80 div 160 "MPa"$) si riferisce alle viti sottoposte a *rullatura a freddo*, trattamento meccanico superficiale che raddoppia il valore di resistenza in $"MPa"$.

Le diverse rette decrescenti presenti sul diagramma rappresentano l'_effetto scala_ legato alle dimensioni del fusto e al diametro nominale della filettatura, suddivise in tre fasce: $"M"4 div "M"8$ (valori più elevati), $"M"10 div "M"16$ (valori intermedi) e $"M"18 div "M"30$ (valori più bassi). Pur essendo rappresentato un diagramma in termini di tensioni normali assiali, la componente di torsione risulta comunque inclusa attraverso il parametro $k$ che consente di esprimere la tensione equivalente direttamente in funzione della tensione assiale $sigma$. In questo contesto $sigma_a$ indica la *tensione assiale alternata*.

La condizione di verifica a fatica richiede che la tensione alternata di esercizio non superi il $90\%$ del limite $sigma_D$ individuato sulla curva corrispondente alla propria dimensione e tensione media:

$ sigma_a lt.eq 0.9 sigma_D $

Ad esempio, considerando una vite $"M"30$ non rullata soggetta a una tensione media pari al $40\%$ dello snervamento ($sigma_m \/ R_(p 0.2) = 0.4$), si legge sulla curva inferiore un valore di $sigma_D tilde.eq 52.5 div 53 "MPa"$, rispetto al quale la tensione alternata $sigma_a$ deve mantenersi al di sotto del $90\%$.

=== Determinazione dei cicli di carico sul diagramma di interferenza
Per caratterizzare il ciclo di fatica agente sulla vite (elemento più critico rispetto alle parti serrate poiché presenta la sezione resistente più piccola e lavora a trazione anziché a compressione), si individuano le forze massima ($F_(v, "max")$), minima ($F_(v, "min")$), media ($F_(v, m)$) e alternata ($F_(v, a)$) direttamente dal diagramma di interferenza, in funzione dell'andamento nel tempo del carico esterno $C(t)$. Le tensioni alternata e media si calcolano quindi dividendo le rispettive forze per l'area resistente della filettatura $A_n$ (area di nocciolo o alla radice del filetto, a seconda della normativa tecnica adottata):

$ sigma_a = frac(F_(v, a), A_n), quad sigma_m = frac(F_(v, m), A_n) $

#nota[
  *Richieste d'esame sulla fatica:* saper tracciare qualitativamente il *diagramma di Haigh VDI 2230* (tre fasce per _effetto scala_ $"M"4 div "M"8$, $"M"10 div "M"16$, $"M"18 div "M"30$, doppia scala per viti non rullate e rullate a freddo, condizione di verifica $sigma_a lt.eq 0.9 sigma_D$), saper ricavare graficamente e analiticamente $F_(v, "max"), F_(v, "min"), F_(v, m), F_(v, a)$ in almeno uno dei tre casi di ciclo $C(t)$ sotto riportati e motivare perché l'_alleggerimento del gambo_ è vantaggioso a fatica (riduce $Delta C_v$ sull'intaglio della zona filettata).
]

#block(breakable: false)[
  Si distinguono tre casi operativi principali:

  *Caso a) – Ciclo all'origine ($0 lt.eq C(t) lt.eq C_"max"$):*
  #grid(
    columns: (1fr, auto),
    column-gutter: 1.4em,
    align: (left + horizon, center + horizon),
    [Il carico esterno oscilla tra $0$ e un massimo $C_"max"$. Sul diagramma di interferenza la forza minima sulla vite coincide con il precarico iniziale nella condizione di equilibrio $F_(v, "lim")$, mentre la forza massima si ottiene sommando la quota parte di carico massimo spettante alla vite ($Delta C_("max", v)$):

    $ F_(v, "max") = F_(v, "lim") + Delta C_("max", v), quad F_(v, "min") = F_(v, "lim") $

    $ F_(v, m) = F_(v, "lim") + frac(Delta C_("max", v), 2), quad F_(v, a) = frac(Delta C_("max", v), 2) $],
    [#include "figs/collegamenti-filettati/collegamenti-filettati-fig30.typ"]
  )
]

#block(breakable: false)[
  *Caso b) – Ciclo pulsante positivo ($C_"min" lt.eq C(t) lt.eq C_"max"$ con $C_"max" > 0$ e $C_"min" > 0$):*
  #grid(
    columns: (1fr, auto),
    column-gutter: 1.4em,
    align: (left + horizon, center + horizon),
    [La fluttuazione avviene tra due valori entrambi positivi, senza annullarsi. La condizione minima non coincide più con il punto di equilibrio ma include la quota parte di carico minimo $Delta C_("min", v)$:

    $ F_(v, "max") = F_(v, "lim") + Delta C_("max", v), quad F_(v, "min") = F_(v, "lim") + Delta C_("min", v) $

    $ F_(v, m) = frac(F_(v, "max") + F_(v, "min"), 2), quad F_(v, a) = frac(F_(v, "max") - F_(v, "min"), 2) $],
    [#include "figs/collegamenti-filettati/collegamenti-filettati-fig31.typ"]
  )
]

#block(breakable: false)[
  *Caso c) – Ciclo con inversione di carico ($C_"min" lt.eq C(t) lt.eq C_"max"$ con $C_"max" > 0$ e $C_"min" < 0$, ossia $C_"min" lt.eq 0 lt.eq C_"max"$):*
  #grid(
    columns: (1fr, auto),
    column-gutter: 1.4em,
    align: (left + horizon, center + horizon),
    [Il carico esterno inverte il proprio segno durante il ciclo. In corrispondenza di $C_"max" > 0$ la vite subisce un sovraccarico al di sopra del livello $F_(v, "lim")$; in corrispondenza di $C_"min" < 0$ il segmento di carico si colloca a sinistra del punto di equilibrio, per cui la vite si scarica al di sotto di $F_(v, "lim")$ mentre le parti risultano ulteriormente compresse. La variazione $Delta C_("min", v)$ assume quindi segno negativo:

    $ Delta C_("min", v) = C_"min" frac(delta_p, delta_v + delta_p) < 0 $],
    [#include "figs/collegamenti-filettati/collegamenti-filettati-fig32.typ"]
  )
]

Le forze del ciclo mantengono le espressioni generali, tenendo conto del segno negativo di $Delta C_("min", v)$:

$ F_(v, "max") = F_(v, "lim") + Delta C_("max", v), quad F_(v, "min") = F_(v, "lim") + Delta C_("min", v) $

$ F_(v, m) = frac(F_(v, "max") + F_(v, "min"), 2), quad F_(v, a) = frac(F_(v, "max") - F_(v, "min"), 2) $

=== Interventi per migliorare la resistenza a fatica
Per ridurre l'incidenza del carico affaticante sul collegamento filettato è possibile intervenire attraverso le seguenti soluzioni progettuali:

- utilizzare *viti rullate a freddo* (non a caldo);
- utilizzare *viti più deformabili*, in particolare ricorrendo all'_alleggerimento del gambo_;
- aumentare il numero di viti in modo da diminuire il carico $C$ agente sul singolo elemento;
- cambiare la classe del materiale (intervento tuttavia meno efficace rispetto al caso statico).

L'impiego di viti alleggerite risulta particolarmente conveniente a fatica poiché riduce la quota parte di carico assorbita dalla vite e quindi le tensioni nella zona filettata. Sebbene le tensioni nella porzione di gambo alleggerita risultino più elevate a causa della sezione minore, in tale zona non sono presenti gli intagli dovuti alla filettatura e la resistenza a fatica è sensibilmente maggiore (considerando che il diagramma di Haigh di riferimento è valido per la zona filettata).

In ambito esclusivamente aeronautico si impiegano inoltre le viti *MJ - ISO 3161 (1977)*, caratterizzate da un profilo del filetto modificato per ridurre l'effetto di intaglio locale (prodotte esclusivamente mediante rullatura).

=== Dispositivi antisvitamento e sistema dado-controdado
In condizioni statiche lo svitamento spontaneo della vite è impedito se $phi.alt' > alpha_m$ (ovvero $phi.alt > alpha_m$ nel modello semplificato di sola inclinazione dell'elica, in coerenza con la Sez. 1.1; si noti che nelle slide del corso è presente un refuso con verso invertito); tuttavia, in esercizio, l'azione di sovraccarichi, vibrazioni e scosse può comunque innescare lo svitamento spontaneo.

Esistono diversi dispositivi unificati contro lo svitamento (da conoscere principalmente nella loro esistenza e funzione come accessori di sicurezza):

- rosette elastiche UNI 1751 (1988);
- rosette con nasello UNI 6599 (1969);
- rosette con linguetta UNI 6600 (1969);
- piastrine UNI 6601 (1969);
- dadi esagonali ad intagli UNI 5593-5594-5596;
- dadi esagonali autobloccanti unificati in campo aerospaziale UNI EN 3377 e UNI EN 3723 (1996);
- prodotti adesivi _frenafiletti_.

#block(breakable: false)[
  #grid(
    columns: (1fr, auto),
    column-gutter: 1.2em,
    align: (left + horizon, center + horizon),
    [Una soluzione tradizionale è rappresentata dal sistema *dado-controdado*. Quando il dado è serrato e il controdado viene portato al primo contatto, entrambi presentano i filetti appoggiati sullo stesso fianco rispetto alla vite. Serrando successivamente il controdado contro il dado, il dado viene progressivamente scaricato e compresso verso l'alto, invertendo il fianco di contatto con i filetti della vite.],
    [#include "figs/collegamenti-filettati/collegamenti-filettati-fig33.typ"]
  )
]

Il tratto di gambo compreso fra dado e controdado si comporta così come una molla che ostacola il movimento relativo aumentando le forze d'attrito alle interfacce. Nella pratica costruttiva si utilizzano spesso dado e controdado di altezza diversa: poiché il carico viene sopportato prevalentemente dal controdado (che lavora contro il dado esattamente come un dado singolo contro il pezzo, concentrando la pressione sui primi filetti), il *controdado deve essere realizzato di altezza maggiore* per rendere più uniforme la distribuzione del carico sui filetti. Il dado, invece, beneficia dell'inversione di carico indotta dal controdado e risulta meno sollecitato sui primi filetti, potendo quindi avere altezza minore.

=== Casi particolari: carico applicato non sottotesta
#block(breakable: false)[
  #grid(
    columns: (1fr, auto),
    column-gutter: 1.2em,
    align: (left + horizon, center + horizon),
    [Quando il carico esterno non è applicato al sottotesta della vite (*configurazione A*), bensì a sezioni interne delle parti serrate (*configurazione B*), la condizione di equilibrio e la ripartizione del carico subiscono una modifica sostanziale.

  ],
    [#include "figs/collegamenti-filettati/collegamenti-filettati-fig34.typ"]
  )
]
  Indicando con $L_p$ lo spessore complessivo delle parti (pari a $L_v$ nella configurazione A), nella configurazione B il pezzo viene suddiviso dai piani di applicazione del carico in tre porzioni di lunghezza $L_a$, $L_b$ (compresa tra i due punti di applicazione del carico) e $L_c$. Si definisce il rapporto geometrico:

    $ n = frac(L_b, L_p) < 1, quad (1 - n) = frac(L_a + L_c, L_p) $
#block(breakable: false)[
  #grid(
    columns: (1fr, auto),
    column-gutter: 1.2em,
    align: (left + horizon, center + horizon),
    [Per comprendere la ripartizione delle deformazioni si ricorre all'*analogia delle molle* prima e dopo il montaggio: nella configurazione A la vite e i pezzi sono rappresentati da due molle ($delta_v$ e $delta_p$) che al serraggio si incontrano a metà strada (la prima in trazione, la seconda in compressione); nella configurazione B il pezzo viene scomposto in tre molle in serie tra sottotesta, piani interni di carico e sottodado, con deformabilità complessiva:

    $ delta_p = delta_p^a + delta_p^b + delta_p^c $],
    [#include "figs/collegamenti-filettati/collegamenti-filettati-fig35.typ"]
  )
]

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Nella configurazione nominale al sottotesta (*A*), il carico esterno $C$ è applicato direttamente alle estremità del giunto: l'intero spessore serrato $L_p = L_v$ lavora uniformemente in compressione come un'unica molla $delta_p$ disposta in parallelo alla molla della vite $delta_v$ tra i due punti di applicazione del carico:

  $ delta_v = frac(L_v, E_v dot A_v), quad delta_p = frac(L_p, E_p dot A_p) $],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig36.typ"]
)

#grid(
  columns: (1.25fr, 1fr),
  column-gutter: 1.5em,
  align: (left + horizon, center + horizon),
  [Nel caso di carico *non al sottotesta (B)*, osservando lo schema equivalente come un _circuito elettrico_ in cui i punti di applicazione del carico $C$ fungono da poli (e considerando le azioni uguali e contrarie sulle singole molle), la sola zona centrale $L_b$ resta in compressione opponendosi all'apertura, mentre le due porzioni esterne $L_a$ e $L_c$ vengono scaricate e lavorano *in serie con la vite*. Di conseguenza, la deformabilità equivalente del pezzo diminuisce mentre quella equivalente della vite aumenta:],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig37.typ"]
)

$ delta_p^* equiv delta_p^b = frac(L_b, E_p dot A_p) = frac(n dot L_p, E_p dot A_p) < delta_p $

$ delta_v^* = frac(L_v, E_v dot A_v) + frac(L_a, E_p dot A_p) + frac(L_c, E_p dot A_p) = delta_v + (1 - n) delta_p > delta_v $

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Sul diagramma di interferenza questo equivale a una *rotazione rigida di uguale ampiezza* delle due rette caratteristiche attorno al punto di equilibrio $F_v$: la caratteristica della vite ruota diventando meno ripida (vite più deformabile) e la caratteristica del pezzo ruota della medesima quantità diventando più ripida (pezzo più rigido). Il segmento del carico esterno $C$ trasla quindi verso il basso lungo il diagramma senza mutare lunghezza, riducendo la quota parte di carico sulla vite ma abbassando sensibilmente il punto di lavoro del pezzo.],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig38.typ"]
)

Le conseguenze progettuali di tale rotazione sono duali:
- *per la vite*, la quota parte di carico assorbita si riduce rispetto al caso (A); pertanto, ai fini della resistenza della vite è sempre cautelativo assumere il carico come applicato al sottotesta (A);
- *per le parti serrate*, invece, il carico minimo residuo $F_(p, "min")$ scende drasticamente, aumentando in modo critico la possibilità di *distacco* tra le superfici ($F_(p, "min") = 0$). In tale eventualità viene meno la tenuta o la forza di attrito tra le parti e l'intero carico esterno grava sulla vite, condizione assolutamente da evitare dal punto di vista funzionale.

=== Casi particolari: elemento elastico tra i pezzi (flange con guarnizione)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [L'interposizione di un elemento elastico morbido tra le parti serrate, come una *guarnizione*, provoca un incremento molto elevato della deformabilità complessiva del pezzo $delta_p$ rispetto alla rigidezza della vite in acciaio. Sul diagramma di interferenza la caratteristica del pezzo assume una pendenza estremamente dolce, comportando che il carico esterno $C$ venga sopportato quasi interamente dalla vite ($Delta C_v tilde.eq C$), condizione particolarmente critica per la resistenza del bullone.],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig39.typ"]
)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [Nelle applicazioni industriali, quali le *flange bullonate* per tubazioni o recipienti in pressione contenenti gas o liquidi, si adotta una configurazione che prevede l'alloggiamento della guarnizione in una specifica sede ricavata tra le due flange. Durante la fase iniziale del serraggio la coppia applicata comprime la guarnizione (che dilata trasversalmente riempiendo la sede, evitando tuttavia che sbordi nella luce tra le flange impedendone la chiusura), finché le superfici metalliche delle due flange non giungono a contatto diretto. Da tale istante in poi, la deformabilità dominante del sistema diventa quella dei due metalli a contatto e non più quella della guarnizione.],
  [#include "figs/collegamenti-filettati/collegamenti-filettati-fig40.typ"]
)

Sul diagramma di interferenza questo comportamento si traduce in una *caratteristica poligonale (bilineare)* per la parte: a partire dal punto di equilibrio $F_(v, "lim")$ verso destra si ha un primo tratto molto ripido (regime di contatto metallo-metallo), seguito da un cambio di pendenza oltre il quale la curva prosegue con inclinazione molto dolce (regime governato dalla sola guarnizione in seguito al distacco dei metalli). In esercizio è fondamentale dimensionare il collegamento affinché il carico esterno non porti il sistema oltre il punto di cambio di pendenza, evitando il distacco delle flange metalliche che causerebbe eccessiva cedevolezza e perdita di tenuta.

#nota[
  *Due domande aperte ricorrenti allo scritto — Casi particolari:*
  1. *Carico non sottotesta (B):* saper disegnare gli schemi A e B con l'analogia delle molle, motivare qualitativamente l'aumento di $delta_v^*$ e la diminuzione di $delta_p^*$ e rappresentare la rotazione delle due rette sul diagramma di interferenza (A cautelativo per la vite, B critico per il *distacco* dei pezzi).
  2. *Flange bullonate con guarnizione:* saper schematizzare l'alloggiamento della guarnizione in sede e disegnare il *diagramma di interferenza poligonale* a due pendenze, spiegando perché il carico esterno non deve mai superare il ginocchio di cambio pendenza (distacco metallo-metallo e perdite di fluido).
]

=== Viti con carico trasversale
Le viti non devono lavorare direttamente a taglio poiché, qualora si verifichi un movimento relativo tra i pezzi serrati, oltre alla sollecitazione di taglio insorge anche un'elevata sollecitazione di flessione sul fusto. Quando i collegamenti bullonati sono impiegati per prevenire movimenti reciproci trasversali dovuti a una forza tagliante $F_T$, si ricorre a tre possibili soluzioni costruttive:

#block(breakable: false)[
  *Viti passanti (collegamento ad attrito):*
  #grid(
    columns: (1fr, auto),
    column-gutter: 1.4em,
    align: (left + horizon, center + horizon),
    [Si sfrutta il precarico assiale per generare tra le superfici a contatto delle parti una forza d'attrito $f dot F_(p, "min")$ sufficiente a impedire lo scorrimento relativo. Il carico minimo sul pezzo da garantire come soglia $F_(p, "lim")$ sul diagramma di interferenza risulta:

    $ F_(p, "min") = frac(F_T dot "CS", f dot n dot m) $

    dove $F_T$ è la forza trasversale totale, $"CS"$ è il coefficiente di sicurezza ($1.25 div 1.6$), $f$ è il coefficiente di attrito tra le superfici, $n$ è il numero di bulloni e $m$ è il numero di *superfici di attrito fra i pezzi* (ad esempio $m = 1$, ben distinto da $"N° superfici"$ della tabella di assestamento che include sottotesta e sottodado).],
    [#include "figs/collegamenti-filettati/collegamenti-filettati-fig41.typ"]
  )
]

#block(breakable: false)[
  *Viti con gambo calibrato:*
  #grid(
    columns: (1fr, auto),
    column-gutter: 1.4em,
    align: (left + horizon, center + horizon),
    [È una soluzione molto costosa nella quale il gambo della vite viene calibrato nello spessore per estendersi attraverso le superfici interne dei blocchi e fungere da ostacolo meccanico diretto allo scorrimento (analogamente a una spina). Le viti calibrate vengono calcolate come i chiodi, verificando il taglio e la pressione specifica di contatto riferiti al materiale della vite:

    $ tau = frac(F_T, m dot n dot A) = frac(F_T dot 4, m dot n dot pi dot d^2) lt.eq tau_("amm") $

    $ sigma = frac(F_T, n dot d dot s) lt.eq sigma_("amm") $

    $ tau_("amm") = (0.4 div 0.6) R_(p 0.2), quad sigma_("amm") = (0.6 div 0.75) R_m $

    dove $d$ è il diametro del gambo calibrato e $s$ è la lunghezza della superficie d'appoggio (spessore del pezzo sollecitato).],
    [#include "figs/collegamenti-filettati/collegamenti-filettati-fig43.typ"]
  )
]

#block(breakable: false)[
  *Inserzione di bussole:*
  #grid(
    columns: (1fr, auto),
    column-gutter: 1.4em,
    align: (left + horizon, center + horizon),
    [Per proteggere la sezione della vite dall'azione di taglio si interpone una *bussola cilindrica cava* che sopporta lo sforzo trasversale al posto del gambo della vite. Anche la bussola viene calcolata come un chiodo cavo (con riferimento al materiale della bussola), verificando il taglio sulla sezione resistente anulare di diametro esterno $d_e$ e diametro interno $d_i$ e la pressione specifica sulla lunghezza di appoggio $L_p$:

    $ tau = frac(F_T, m dot n dot A) = frac(F_T dot 4, m dot n dot pi dot (d_e^2 - d_i^2)) lt.eq tau_("amm") $

    $ sigma = frac(F_T, d_e dot L_p dot n) lt.eq sigma_("amm") $

    $ tau_("amm") = (0.4 div 0.6) R_(p 0.2), quad sigma_("amm") = (0.6 div 0.75) R_m $

    _(Nota: l'area resistente della corona circolare è $A = pi (d_e^2 - d_i^2) / 4$; nelle slide del corso è presente il refuso $(d_e - d_i)^2$.)_],
    [#include "figs/collegamenti-filettati/collegamenti-filettati-fig42.typ"]
  )
]

#nota[
  *Carichi trasversali all'esame e distinzione tra $m$ e $"N° sup"$:* la relazione delle *viti passanti* $F_(p, "min") = (F_T dot "CS") / (f dot n dot m)$ è fondamentale perché fornisce il valore della soglia inferiore $F_(p, "lim")$ da tracciare sul diagramma di interferenza. Fare massima attenzione a non confondere $m$ (numero di superfici di attrito *tra i pezzi*, ad esempio $m = 1$ per due blocchi) con $"N° superfici"$ della tabella di assestamento (che include anche sottotesta e sottodado, ad esempio $3$). Per *viti calibrate* e *bussole* non è richiesta la memorizzazione meccanica delle formule, ma la padronanza del principio costruttivo e delle due verifiche fisiche dirette (taglio sulla sezione resistente + schiacciamento a pressione specifica di contatto).
]

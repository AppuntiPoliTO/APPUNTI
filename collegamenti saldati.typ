#import "@preview/cetz:0.3.4": canvas, draw
#import "figs/comuni/_helpers.typ": nota
#set page(margin: 1.5cm)
#set text(lang: "it", size: 11pt)
#set par(justify: true)

#set heading(numbering: "1.")
#set figure(numbering: none)
#show figure.caption: it => it.body

= Collegamenti Saldati
== Introduzione e Tecnologie

=== Introduzione generale e quadro normativo
In molte applicazioni meccaniche e strutturali è necessario realizzare un collegamento più rigido e stabile rispetto ai collegamenti filettati, che non debba essere smontato in esercizio: in questi casi si ricorre ai collegamenti saldati.

Dal punto di vista progettuale, l'approccio alla saldatura richiede di considerare due aspetti fondamentali:
1. La saldatura è un *processo tecnologico*. A differenza di altri collegamenti basati esclusivamente su componenti a catalogo (come cuscinetti, filettature, viti, bulloni, rivetti, giunti o innesti), nei quali geometria e materiale definiscono interamente il comportamento, nel giunto saldato la deposizione del cordone influenza direttamente la resistenza meccanica e le prestazioni in esercizio, introducendo un margine di incertezza legato anche all'esecuzione da parte dell'operatore.
2. Proprio in quanto processo tecnologico, la saldatura è soggetta a *difettosità caratteristiche* strettamente correlate alla tecnologia impiegata. Comprendere il processo originario consente quindi di prevedere quali tipologie di difetti possono insorgere e di orientare correttamente le operazioni di diagnosi e controllo.

Per questi motivi è indispensabile una normativa esaustiva che copra sia la progettazione del giunto (inclusa la previsione della vita a fatica), sia l'esecuzione del processo: in particolare la qualificazione e certificazione degli operatori (saldatori muniti di patentini a diversi livelli, sottoposti a verifiche periodiche della capacità professionale) e la qualificazione del prodotto finito. I principali riferimenti normativi e tecnici del settore includono:
- *UNI 1307/1* (_Terminologia per la saldatura dei metalli – Procedimenti di saldatura_, 1986);
- *UNI 1307/2* (_Terminologia per la saldatura dei metalli – Tipi di giunti_, 1987);
- *UNI EN 1993 1-8 (Eurocode 3)* (_Design of steel structures – Part 1-8: Design of joints_, 2005);
- *UNI EN 1993 1-9 (Eurocode 3)* (_Design of steel structures – Part 1-9: Fatigue_, 2005);
- *A. De Paulis, E. Manfredi* (_Costruzione di Macchine_, Pearson Milano, 2012).

=== Definizione di saldatura e categorie principali
La *saldatura* è un processo che consiste nell'unire due o più parti di un giunto utilizzando come agenti di giunzione il calore (temperatura), la pressione o una combinazione di entrambi. Essa realizza la continuità dei materiali di base uniti, costituendo un collegamento *stabile e permanente*: a differenza dei collegamenti filettati, un giunto saldato non è smontabile e per separare le parti è necessario distruggere il giunto stesso.

Nel processo può essere impiegato o meno un *materiale d'apporto*, caratterizzato da una temperatura di fusione prossima (o inferiore) a quella del *materiale base* (il materiale delle parti da collegare). In ogni caso, il giunto deve garantire caratteristiche meccaniche almeno pari o confrontabili con quelle del materiale base.

#block(breakable: false)[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left + horizon, center + horizon),
    [I procedimenti affini vengono raggruppati in quattro categorie principali:
    - saldatura *per fusione*;
    - saldatura *a resistenza* (elettrica);
    - saldatura *per pressione*;
    - *brasatura*, in cui il materiale d'apporto ha un basso punto di fusione tale per cui il materiale base non fonde.],
    [#include "figs/collegamenti-saldati/collegamenti-saldati-fig01.typ"],
  )
]

=== Architettura delle tecnologie principali di saldatura
Una prima classificazione generale distingue tra *saldatura autogena* (in cui il materiale base partecipa alla fusione o subisce un passaggio di stato/giunzione sotto elevata pressione) e *saldatura eterogenea*.

Le principali tecnologie si articolano come segue:
#block(breakable: false)[
  #grid(
    columns: 2,
    gutter: 1em,
    [- *Saldatura autogena per fusione*:
      - _alla fiamma_ (ossiacetilenica, ossidrica, ecc., molto diffusa anche nelle operazioni di manutenzione degli impianti);
      - _ad arco_: con elettrodi rivestiti; con elettrodo infusibile in atmosfera inerte (TIG); ad arco sommerso; a filo continuo (in atmosfera inerte MIG, in atmosfera attiva MAG, oppure senza protezione di gas); a elettrogas; al plasma;
      - _ad elettroscoria_, _alluminotermica_, _a fascio elettronico_, _a laser_.],
    [- *Saldatura autogena per pressione*:
      - _a fuoco_ (bollitura);
      - _elettrica_: a resistenza (a punti, a rilievi, a rulli, di testa), a scintillio, a induzione;
      - _ad attrito_;
      - _a esplosione_;
      - _a ultrasuoni_.
    - *Saldatura eterogenea*:
      - _brasatura capillare_ (alla fiamma, elettrica a resistenza, a induzione);
      - _saldobrasatura_ (alla fiamma, all'arco).],
  )
]

Nell'analisi di queste tecnologie, due aspetti risultano cruciali per la qualità del giunto: la presenza di una *protezione della zona di saldatura* per impedire l'ingresso di gas atmosferici (causa di difetti interni) e la tendenza del processo e del materiale d'apporto a generare *cricche a caldo o a freddo*. Mentre difetti quali imperfette incollature, porosità o soffiature possono essere parzialmente tollerati se di dimensioni ridotte e sufficientemente distribuiti, le cricche — soprattutto se emergenti — non sono tollerate poiché rappresentano già la nucleazione di un danneggiamento in grado di propagare rapidamente verso la rottura.

=== Saldatura per fusione
La saldatura per fusione ad arco è ampiamente utilizzata nelle costruzioni di carpenteria e nei recipienti in pressione, con procedure e tipi di giunti codificati dalle norme UNI 1307/1 e UNI 1307/2. Il calore necessario alla fusione è fornito da uno o più archi elettrici che scoccano tra l'elettrodo e i pezzi di materiale base; il processo si effettua senza intervento di pressione, con o senza aggiunta di materiale d'apporto.

#block(breakable: false)[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left + horizon, center + horizon),
    [Questo procedimento provoca la fusione localizzata del materiale base in corrispondenza del cianfrino, generando nelle regioni immediatamente adiacenti una *zona termicamente alterata (ZTA)* in cui il ciclo termico modifica le proprietà del materiale e altera lo stato di tensione.],
    [#include "figs/collegamenti-saldati/collegamenti-saldati-fig02.typ"],
  )
]

Le cinque tecnologie di saldatura per fusione ad arco più diffuse sono:
1. saldatura manuale con elettrodi rivestiti;
2. saldatura ad arco sommerso;
3. saldatura a filo continuo MIG (gas inerte);
4. saldatura a filo continuo MAG (gas attivo $"CO"_2$, ossidante);
5. saldatura TIG (elettrodo infusibile in tungsteno e bacchetta separata per il materiale d'apporto).

=== Saldatura manuale con elettrodi rivestiti
È un procedimento manuale in cui la sorgente termica è costituita dall'arco elettrico che, scoccando tra un elettrodo rivestito e il materiale base, provoca un surriscaldamento che fonde entrambi. L'esecuzione richiede notevole abilità da parte dell'operatore nel mantenere l'arco fermo e preciso lungo la linea di saldatura, nonché idonei dispositivi di protezione individuale contro l'intensa luminosità dell'arco e il calore, preservando al contempo il controllo visivo del bagno.

#block(breakable: false)[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left + horizon, center + horizon),
    [Durante il processo, il rivestimento dell'elettrodo fonde formando una *scoria protettiva* sul metallo fuso, la quale svolge quattro funzioni fondamentali:
    - *protettiva*: impedisce il contatto tra l'ossigeno ($"O"_2$) dell'atmosfera esterna e il bagno di fusione;
    - *disossidante*: assorbe eventuali tracce di $"O"_2$ presenti all'interno del bagno liquido;
    - *scorificante*: assorbe sostanze indesiderate come zolfo e fosforo;
    - *di sostegno*: sostiene il bagno di fusione, risultando particolarmente utile nelle posizioni di saldatura scomode quali quelle ad asse verticale o sopratesta.],
    [#include "figs/collegamenti-saldati/collegamenti-saldati-fig03.typ"],
  )
]

In base alla composizione del rivestimento, si distinguono due principali tipologie di elettrodi, con importanti implicazioni sulla difettosità del giunto:
- *Elettrodi rutilici*: il rivestimento è costituito prevalentemente da biossido di titanio (o rutilo), che conferisce al bagno di fusione una notevole fluidità e un ottimo aspetto superficiale dopo la solidificazione. Tuttavia, questi rivestimenti sviluppano una notevole quantità di *idrogeno*, che tende a infragilire il materiale e a favorire l'apertura e la propagazione di difetti; per questo non possono essere utilizzati quando sussiste il pericolo di cricche a caldo e a freddo. Grazie alla facilità esecutiva, trovano impiego in carpenteria di modesto spessore.
- *Elettrodi basici*: il rivestimento è composto da ossidi di ferro, ferroleghe di manganese ($"Mn"$) e silicio ($"Si"$), silicati e soprattutto carbonati di calcio e magnesio, con l'aggiunta di fluoruro di calcio (fluorite) per facilitarne la fusione. Sono gli unici rivestimenti in grado di sopportare elevate temperature di essiccazione (fino a circa $400 degree"C"$), garantendo la quasi totale eliminazione dell'idrogeno e quindi dell'acqua. Risultano pertanto più versatili e universalmente impiegati nelle saldature strutturali importanti.

=== Saldatura ad arco sommerso
#block(breakable: false)[
  #grid(
    columns: (1fr, auto),
    column-gutter: 1.2em,
    align: (left + horizon, center + horizon),
    [La saldatura ad arco sommerso è un procedimento autogeno per fusione in cui l'arco elettrico scocca tra un filo elettrodo fusibile, alimentato automaticamente, e il pezzo da saldare. L'arco risulta completamente sommerso e invisibile, poiché la zona di saldatura è ricoperta da un *flusso* granulare (simile a polvere/sabbia) che svolge le medesime funzioni protettive della scoria nella saldatura a elettrodo rivestito, proteggendo il bagno dall'ossidazione dell'aria.],
    [#include "figs/collegamenti-saldati/collegamenti-saldati-fig04.typ"],
  )
]
Un impianto ad arco sommerso è costituito dai seguenti elementi:
- un *generatore di corrente* (analogo a quello per elettrodo rivestito) di elevato amperaggio (1000–3000 A);
- un *traina-filo* che alimenta automaticamente il filo di apporto, di diametro almeno pari a $2" mm"$;
- una *tramoggia* contenente il flusso di protezione, che viene depositato anteriormente all'elettrodo tramite un ugello di alimentazione e raccolto/aspirato posteriormente dopo il passaggio, lasciando il cordone pulito.

Trattandosi di un processo automatizzato (in cui il sistema movimenta l'elettrodo senza intervento manuale diretto), garantisce elevata precisione, ma risulta particolarmente lento e spesso richiede più passate successive per riempire cianfrini profondi. È universalmente impiegato nelle *saldature di forti spessori*.

=== Saldatura a filo continuo (MIG/MAG)
#block(breakable: false)[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left + horizon, center + horizon),
    [Il principio di funzionamento è lo stesso della saldatura ad arco sommerso: un filo continuo viene svolto da una bobina mediante un motore elettrico (alimentatore filo), passa attraverso una guaina fino alla torcia impugnata dall'operatore e scocca l'arco andando in corto circuito sul pezzo da saldare.],
    [#include "figs/collegamenti-saldati/collegamenti-saldati-fig05.typ"],
  )
]

L'unica differenza risiede nel sistema di protezione dall'aria, che non è affidato a un flusso solido ma a un *flusso di gas in pressione* convogliato attraverso un'intercapedine attorno all'elettrodo centrale:
- *MIG (Metal Inert Gas)*: utilizza un gas inerte (tipicamente Argon) che non partecipa alla fusione. L'Argon puro si impiega prevalentemente nella saldatura dell'alluminio, del rame e delle sue leghe (come il bronzo).
- *MAG (Metal Active Gas)*: utilizza un gas attivo (anidride carbonica, $"CO"_2$) oppure miscele di $"Ar–CO"_2$ contenenti una frazione attiva anche minima, che partecipa alla fusione. Le miscele $"Ar–CO"_2$ in diverse percentuali si utilizzano per tutti gli altri materiali (ferro, acciaio inossidabile, ecc.).

In funzione della modalità con cui si staccano le gocce di materiale d'apporto, si distingue tra trasferimento a corto circuito (_short-arc_) e trasferimento in _spray-arc_.
Rispetto all'arco sommerso, l'assenza del flusso solido da distribuire e recuperare rende la manipolazione molto più agile e la deposizione assai rapida, permettendo di eseguire riporti di dimensioni importanti. Le applicazioni spaziano dai particolari meccanici alle riparazioni di stampi anche di notevoli dimensioni.

=== Saldatura TIG (Tungsten Inert Gas)
#block(breakable: false)[
  #grid(
    columns: (1fr, auto),
    column-gutter: 1.2em,
    align: (left + horizon, center + horizon),
    [La saldatura TIG è un procedimento ad arco in cui il calore è generato da un arco elettrico che scocca tra un *elettrodo infusibile in tungsteno* (che mantiene costanti lunghezza e diametro) e il pezzo da saldare, in atmosfera di gas inerte (Argon).],
    [#include "figs/collegamenti-saldati/collegamenti-saldati-fig06.typ"],
  )
]

L'arco fonde i lembi del pezzo mentre il materiale da riporto viene aggiunto manualmente dall'esterno mediante una bacchetta separata, avente caratteristiche paragonabili a quelle del materiale base. Per evitare pericolose inclusioni di tungsteno nel giunto, l'elettrodo non deve mai venire a contatto con il pezzo.
Il processo consente di saldare un'ampia gamma di materiali: acciai, acciai inossidabili, acciai temperati, leghe di alluminio, magnesio e titanio. Le sue caratteristiche principali sono:
- arco molto concentrato e facilmente controllabile;
- elevata regolarità di fusione, con cordoni di altissima qualità e penetrazione;
- trasferimento molto preciso del materiale d'apporto;
- impiego praticamente universale.

Il principale difetto del procedimento è la *lentezza esecutiva*, dovuta alla necessità di un controllo puntuale da parte dell'operatore, che lo rende inadatto a lavorazioni grossolane e rapide.

Tra le applicazioni tipiche figurano la riparazione di stampi (anche per materie plastiche), il settore automotive e la costruzione di *scambiatori di calore a fascio tubiero*, dove la saldatura TIG — spesso eseguita con sistemi automatizzati — permette di fissare ciascun tubo nei fori relativamente piccoli della piastra tubiera garantendo tenuta e precisione senza occludere i condotti. A seconda delle esigenze di tenuta, esistono diversi posizionamenti dei tubi nei fori della piastra, alcuni dei quali prevedono anche la saldatura interna al foro.

#nota[
  *Indicazione d'esame (tecnologie di saldatura):* per questa parte introduttiva è richiesto di conoscere le definizioni, le differenze principali e le difettosità caratteristiche delle cinque tecnologie ad arco più diffuse (elettrodo rivestito, arco sommerso, MIG, MAG, TIG), sapendone esemplificare almeno una con il relativo schema dei dispositivi e delle parti coinvolte.
]

=== Terminologia e architettura del giunto saldato
Il *giunto saldato* è la regione in cui avviene il collegamento dei pezzi mediante saldatura. Nella sua geometria si definiscono i seguenti elementi:
- *lembi, bordi o teste*: le superfici minori che limitano i pezzi (superfici laterali rispetto allo sviluppo del cordone);
- *facce*: le superfici maggiori (superiori e inferiori) che limitano i pezzi;
- *cianfrino*: la cavità predisposta tra i lembi che viene riempita dal cordone di saldatura (può avere forma a V, a U, a X, ecc.);
- *ZTA (Zona Termicamente Alterata)*: la regione del metallo base adiacente al cordone di saldatura nella quale il raggiungimento di temperature elevate ha indotto variazioni nella microstruttura e nelle proprietà meccaniche, chimiche e fisiche del metallo.

#block(breakable: false)[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left + horizon, center + horizon),
    [Nel caso dell'acciaio, il cordone di saldatura risulta normalmente più resistente del metallo adiacente a causa dell'*ingrossamento del grano* nella ZTA, che riduce la resistenza dell'acciaio rispetto a una struttura a grano fine.],
    [#include "figs/collegamenti-saldati/collegamenti-saldati-fig07.typ"],
  )
]

=== Effetti della tecnica di saldatura e controlli non distruttivi
Nella progettazione di un collegamento saldato occorre tenere conto di tre effetti principali derivanti dal processo:
1. L'influenza del riscaldamento localizzato e del successivo raffreddamento sulla microstruttura e sulle proprietà meccaniche del metallo base (ZTA) e del metallo d'apporto.
2. L'insorgenza di *tensioni residue* conseguenti al raffreddamento non uniforme del giunto. In generale, i giunti saldati presentano una resistenza a fatica e alle sollecitazioni di natura impulsiva inferiore rispetto a un getto di fusione correttamente progettato o a un pezzo stampato a caldo.
3. Le potenziali maggiori difettosità (interne al cordone o localizzate all'interfaccia con il materiale base), che impongono controlli rigorosi del processo e ispezioni periodiche documentate durante la vita in esercizio per prevenire la propagazione di danneggiamenti critici.

Tali verifiche vengono eseguite tramite *controlli non distruttivi (CND)*, capaci di monitorare lo stato del giunto in modo quantitativamente significativo senza alterare il materiale, ad esempio mediante *ultrasuoni*, *radiografie* e *gammagrafie*.

=== Tensioni residue nel cordone e interventi per ridurre le deformazioni
Le *tensioni residue* sono tensioni presenti nel giunto al termine del processo anche in totale assenza di carichi esterni applicati. Esse originano dalla dilatazione e dalla contrazione impedita che si verificano durante il riscaldamento e il successivo raffreddamento di parti vincolate. La loro entità dipende dal disegno del collegamento, dai vincoli impiegati durante la saldatura, dai materiali e dalla tecnica di fusione adottata.

#block(breakable: false)[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1.4em,
    align: (left + horizon, center + horizon),
    [In un giunto saldato si instaura tipicamente uno stato di coazione autoequilibrato lungo la sezione trasversale, caratterizzato da:
    - *tensioni residue di trazione* nella zona del cordone di saldatura, con il punto più sollecitato localizzato a centro cordone;
    - *tensioni residue di compressione* nelle zone adiacenti del metallo base.

    Durante il raffreddamento successivo al processo, tale stato di tensione provoca inevitabili assestamenti nel tempo e distorsioni tanto più marcate quanto maggiore è lo sviluppo del cordone.],
    [#include "figs/collegamenti-saldati/collegamenti-saldati-fig08.typ"],
  )
]

#block(breakable: false)[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left + horizon, center + horizon),
    [Le tensioni residue inducono deformazioni della struttura (quali imbarcamenti e disallineamenti), tanto più marcati quanto più lungo è il cordone. Per contenere questi fenomeni in fase di assemblaggio, il progettista può prescrivere specifici interventi:
    - *Azione meccanica*: mantenere le parti di materiale base perfettamente allineate mediante vincoli esterni (morse) fino al completo assestamento del cordone, prevenendo imbarcamenti e disallineamenti (pratica molto diffusa nelle costruzioni navali).
    - *Ordine di ripresa per cordone a X*: nei forti spessori, deporre il cordone mediante passate successive simmetriche rispetto al piano mediano (ad esempio prima passata centrale 1, poi passate 2 e 3 sui lati opposti, quindi 4 e 5 a completamento, ed eventuali ulteriori passate simmetriche) per bilanciare l'introduzione del calore.
    - *Ordine di esecuzione di un cordone lungo*: anziché procedere in modo continuo da un'estremità all'altra (che causerebbe raffreddamenti asimmetrici e tensioni non uniformi), eseguire la saldatura per tratti simmetrici — ad esempio fissando prima il tratto centrale (1), poi i due tratti esterni simmetrici (2 e 3) e completando infine i tratti intermedi mancanti (4 e 5).
    - *Deformazione imposta preventiva (compensazione)*: nei casi in cui l'entità della distorsione sia nota a priori (tipicamente nelle costruzioni navali), si predeforma l'elemento in direzione opposta a quella indotta dalle tensioni residue, in modo che a saldatura completata i due effetti si compensino portando il componente in piano.],
    [#include "figs/collegamenti-saldati/collegamenti-saldati-fig09.typ"],
  )
]

=== Effetto di intaglio nelle saldature
Nelle saldature coesistono due distinti meccanismi di concentrazione delle tensioni:
- *Intaglio geometrico*: dovuto alla discontinuità geometrica della sezione trasversale al piede del cordone di saldatura (dove si forma uno spigolo rispetto alla faccia della lamiera, sia sul lato superiore sia su quello inferiore) nonché a eventuali fessure interne.

#block(breakable: false)[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (left + horizon, center + horizon),
    [- *Intaglio metallurgico*: nella zona di transizione tra metallo base e metallo d'apporto (ZTA) si ha una variazione brusca e localizzata delle caratteristiche meccaniche, chimico-fisiche ed elastiche del materiale, che ne accresce la disomogeneità e l'anisotropia. Ciò perturba il flusso delle tensioni generando picchi locali di tensione. Anche qualora il cordone venga molato a filo per eliminare completamente l'intaglio geometrico, l'effetto di intaglio metallurgico permane in quanto legato all'alterazione microstrutturale.],
    [#include "figs/collegamenti-saldati/collegamenti-saldati-fig10.typ"],
  )
]

=== Tipi di giunti saldati
#block(breakable: false)[
  #grid(
    columns: (1.5fr, 1fr),
    column-gutter: 1em,
    align: (left + horizon, center + horizon),
    [La normativa tecnica riconduce la grande varietà di soluzioni costruttive a due paradigmi fondamentali di analisi: il *giunto testa a testa* e il *cordone d'angolo* (che collega due superfici orientate tra loro a $90 degree$). Una selezione dei principali tipi di giunti comprende:
    1. *Giunto testa a testa (1)*: unisce due elementi complanari mediante un cianfrino praticato sui lembi.
    2. *Giunto a T a completa penetrazione (2)*: combina entrambi i paradigmi, poiché la parte interna lavora come un giunto testa a testa mentre i due triangoli esterni lavorano come cordoni d'angolo.
    3. *Giunto a T con cordone d'angolo (3)*: unisce due piastre perpendicolari tramite cordoni d'angolo.
    4. *Giunto a croce con cordoni d'angolo (4)*: costituito da quattro cordoni d'angolo che collegano due piastre ad una piastra passante perpendicolare.
    5. *Giunto a sovrapposizione (5)* (_overlap_): collega due lamiere sovrapposte mediante cordoni d'angolo deposti tra il lembo di una piastra e la faccia dell'altra; presenta una marcata asimmetria.
    6. *Giunto a semplice coprigiunto (6)*: mantiene allineate due piastre mediante una piastra di banda superiore collegata con cordoni d'angolo, rimanendo comunque asimmetrico.
    7. *Giunto a doppio coprigiunto (7)*: impiega due coprigiunti uguali e opposti saldati su entrambi i lati; aumenta lo spessore complessivo ma garantisce simmetria di comportamento e bilanciamento delle masse.],
    [#include "figs/collegamenti-saldati/collegamenti-saldati-fig11.typ"],
  )
]

=== Principali criteri per il progetto di giunti saldati ed esempi costruttivi
Una corretta progettazione dei collegamenti saldati deve rispettare una serie di criteri geometrici e tecnologici volti a garantire eseguibilità, integrità strutturale e contenimento delle tensioni residue:

- *Uniformità degli spessori*: non si devono collegare direttamente lamiere di spessore molto differente; occorre rastremare la lamiera più spessa in corrispondenza del giunto fino a portarla allo spessore dell'altra (sia nei collegamenti piani asimmetrici o simmetrici, sia nei collegamenti ad angolo). Analogamente, un profilato o un tubo non può essere saldato direttamente a un parallelepipedo o a un disco di dimensioni rilevanti senza un'opportuna preparazione tecnologica della superficie di raccordo (operazione che può tuttavia risultare costosa).
- *Divieto di terminazioni "a punta"*: una lamiera sottile non deve terminare a spigolo vivo (angolo acuto) nella zona di saldatura, poiché lo spigolo fonde completamente con il materiale base/d'apporto perdendo la propria funzione geometrica.
- *Divieto di incrocio o sovrapposizione delle saldature*: una volta eseguito un cordone, non bisogna rifonderlo per deporne un altro. Nel caso dell'incontro di più tubi angolati su una stessa piastra, lo spazio residuo renderebbe estremamente difficile l'esecuzione dei cordoni d'angolo: è preferibile interporre un tubo di diametro maggiore che offra una superficie di riscontro più ampia e accessibile. Allo stesso modo, quando una costola di rinforzo incontra una giunzione a T già saldata, si pratica uno scarico (foro o smusso) nell'angolo della costola affinché i cordoni della costola non intersechino il cordone principale della T.
- *Accessibilità e geometria delle superfici di riscontro*: prima di definire il disegno tecnico occorre valutare l'accessibilità per l'esecuzione dei cordoni, gli ingombri delle attrezzature (portaelettrodi/materiale d'apporto) e la modalità esecutiva (manuale, semiautomatica o automatizzata tramite robot). Ad esempio, per fissare un tubo spesso su una piastra, adagiarlo direttamente sul piano è errato per la difficoltà di saldatura; appiattire la base del tubo rappresenta una soluzione buona (poiché sostituisce la linea di contatto con una superficie rettangolare), ma l'accesso nell'angolo rimane disagevole; la soluzione migliore consiste nell'utilizzare un cosiddetto "tubo quadrato" (condotto interno circolare con involucro esterno a sezione parallelepipeda), che consente di deporre agevolmente i cordoni d'angolo.
- *Evitare lunghi cordoni continui allineati*: nella realizzazione di cilindri lunghi o recipienti in pressione, eseguire saldature longitudinali continue allineate lungo la medesima generatrice concentra le tensioni residue da un solo lato della struttura. È preferibile suddividere il cilindro in tronchi e sfalsare (ruotare angolarmente) la posizione del cordone longitudinale tratto per tratto, ottenendo una naturale compensazione delle tensioni residue attorno all'asse e facilitando l'accesso dell'operatore.
- *Centraggio e stabilizzazione*: per elementi di notevole sviluppo verticale o soggetti a momenti ribaltanti (come un perno filettato o un'attrezzatura di supporto su una piastra di base), la semplice saldatura perimetrale in appoggio risulta poco precisa e vulnerabile al ribaltamento sia durante la saldatura sia in esercizio. È preferibile praticare un foro nella parete di base in cui inserire e centrare l'elemento, eseguendo la saldatura anche nella zona centrale inferiore.
- *Riduzione del numero di cordoni*: occorre evitare per quanto possibile di frazionare un componente in molte lamiere distinte da saldare tra loro, soluzione che richiede attrezzature complesse per il posizionamento e aumenta il rischio di distorsioni geometriche dovute alle tensioni residue. Quando possibile, è preferibile ricavare il corpo principale mediante piegatura di un'unica lamiera e limitare le saldature ai soli fondi.

#include "_parts/collegamenti saldati/p2.typ"

#include "_parts/collegamenti saldati/p3.typ"

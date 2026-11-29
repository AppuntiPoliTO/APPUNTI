#import "@preview/cetz:0.3.4": canvas, draw
#set page(margin: 1.5cm)
#set text(lang: "it", size: 11pt)
#set par(justify: true)
#let nota(body) = block(
  width: 100%, fill: luma(240), inset: 8pt, radius: 3pt, breakable: false, body,)
#let circ = sym.degree
#let varphi = $phi$

#set heading(numbering: "1.")

= *Cuscinetti a corpi volventi*

== Introduzione e Funzione dei Cuscinetti
Un elemento fondamentale nella trasmissione di potenza e nel supporto degli alberi di trasmissione è il *cuscinetto a corpi volventi* (o *cuscinetto a rotolamento*). A differenza di altri organi di macchine che vengono progettati ad hoc con dimensioni dedicate alla specifica applicazione, i cuscinetti sono *prodotti commerciali standardizzati*: vengono realizzati dai costruttori in diverse taglie e architetture normalizzate, e il progettista li seleziona direttamente da *catalogo* (es. SKF, FAG) in base ai parametri di progetto, ai calcoli di durata e alle prestazioni richieste.

Lo scopo principale del cuscinetto è permettere la *rotazione relativa* di un componente (generalmente un albero, ovvero il *rotore*) rispetto a un altro (l'alloggiamento o *statore*), sostenendo al contempo le azioni scambiate (forze e momenti) ed evitando l'attrito di strisciamento. Nelle *bronzine*, ad esempio, l'interposizione di un materiale soggetto a frizione genera una notevole dissipazione di energia, un'usura rapida e una sensibile resistenza alla rotazione. Nei cuscinetti volventi, invece, il moto relativo avviene tramite il *libero rotolamento* di appositi corpi volventi all'interno di piste dedicate: questa condizione offre una resistenza alla rotazione nettamente inferiore, paragonabile concettualmente all'attrito di puro rotolamento che si instaura tra lo pneumatico di un autoveicolo e il manto stradale.

=== Componenti e Geometria
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, right + horizon),[Un cuscinetto a corpi volventi è un sistema meccanico composto da elementi ben precisi:
- *Anello interno:* solitamente solidale alla parte in rotazione (l'albero). La sua superficie periferica esterna funge da pista di rotolamento interna.
- *Anello esterno:* generalmente solidale alla parte fissa (l'alloggiamento o statore). La sua superficie interna costituisce la pista di rotolamento esterna.
- *Corpi volventi:* possono essere *sfere*, *rulli* o *rullini*. Organizzati in una o più corone, hanno il compito di trasmettere le sollecitazioni meccaniche (forze e momenti) rotolando sulle piste.
],[
#image("images/fig_cuscinetti_7288.png", width: 85%)

])
- *Gabbia rotante:* struttura (spesso costituita da due semigusci accostati dai due lati e fissati tramite rivettatura) che ha la funzione fondamentale di mantenere i corpi volventi *equidistanziati* lungo la direzione circonferenziale. Evita che i corpi volventi entrino in contatto reciproco sfregando tra loro e garantisce che il carico si distribuisca uniformemente, impedendo l'addensamento degli elementi in una singola porzione della circonferenza. La gabbia è solidale all'insieme dei corpi volventi e ruota con essi.
- *Schermi e guarnizioni:* elementi laterali di protezione che servono a trattenere il *lubrificante* (olio o, più frequentemente, grasso — indispensabile al funzionamento) nella regione di contatto e a proteggere i meccanismi interni dalla contaminazione di sporco, umidità e detriti provenienti dall'ambiente esterno.

Le superfici di contatto tra piste e corpi volventi possiedono *curvature specifiche*: nella sezione trasversale, la curvatura della pista avvolge il corpo volvente (soprattutto nel caso delle sfere) ma presenta un *raggio di curvatura leggermente superiore* rispetto a quello del corpo volvente stesso. Le due superfici non aderiscono quindi in tutti i punti, pur mantenendo una differenza tra i raggi contenuta; nella sezione frontale, invece, le curvature sono dettate dai raggi circonferenziali dei due anelli.

=== Fasi di Assemblaggio
Il processo di assemblaggio di un classico *cuscinetto radiale a sfere* sfrutta la *deformabilità elastica* dei materiali. Inizialmente, l'anello interno viene posizionato eccentricamente all'interno dell'anello esterno; i corpi volventi vengono inseriti uno ad uno nello spazio a mezzaluna compreso tra le due piste e raggruppati da un solo lato della circonferenza.

Per inserire le ultime sfere e chiudere il sistema, si applica una forza controllata che deforma e ovalizza moderatamente l'anello esterno, *senza oltrepassare il limite elastico* del materiale. Questa deformazione elastica crea il gioco necessario per accogliere i corpi restanti e centrare l'anello interno. Successivamente, le sfere vengono distribuite in modo uniforme lungo l'intera circonferenza; infine, le due semiparti della gabbia vengono accostate dai lati opposti e vincolate tra loro (ad esempio tramite rivettatura), imprigionando le sfere e fissandone stabilmente la spaziatura relativa.

=== Criteri di Scelta e Tipologie di Carico
La scelta del tipo di cuscinetto è dettata dallo *spazio disponibile* (ingombri radiali e assiali), dalle *velocità massime di rotazione* e, soprattutto, dalla *direzione del carico applicato*. Le azioni scambiate si suddividono in:
- *Carico radiale:* forza diretta perpendicolarmente all'asse di rotazione.
- *Carico assiale:* forza diretta parallelamente all'asse di rotazione.
- *Carico combinato:* azione simultanea di forze radiali e assiali.
- *Momenti flettenti (o di ribaltamento):* sollecitazioni che tendono a far ruotare e disassare l'anello interno rispetto a quello esterno attorno a un diametro perpendicolare all'asse. A seconda delle esigenze, si scelgono architetture che bloccano il ribaltamento oppure cuscinetti orientabili che lo assecondano.

=== Cuscinetti per Carichi Radiali
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),[Il *cuscinetto radiale a sfere* è simmetrico rispetto al piano diametrale e nasce per sopportare spinte radiali. Tuttavia, grazie alla curvatura avvolgente delle piste a sezione circolare, è in grado di gestire anche *carichi assiali moderati*. Se, ad esempio, l'albero subisce una dilatazione termica, si genera una spinta laterale: la sfera viene premuta contro un lato della pista interna e trasferisce la pressione sul lato opposto della pista esterna, creando una reazione inclinata senza smontare il sistema, purché la spinta resti moderata.
],[#align(center)[
  #image("images/fig_cuscinetti_9708.png", width: 90%)
]

])
Per carichi radiali molto elevati si utilizzano i *cuscinetti a rulli cilindrici*. In questo caso il contatto è di tipo *lineare* (lungo una generatrice del cilindro), permettendo di distribuire pressioni nettamente superiori rispetto al contatto concentrato della sfera. Il comportamento assiale dipende dalla presenza dei *bordini* (orletti) sugli anelli:
- Se un anello (es. l'anello esterno) possiede entrambi i bordini e l'altro (l'anello interno) ne è privo — o viceversa in modo duale — il cuscinetto permette lo *scorrimento assiale relativo*. Questa configurazione è preziosa per assecondare le dilatazioni termiche dell'albero senza generare tensioni assiali parassite.
- Se entrambi gli anelli presentano i bordini, il rullo è vincolato e il cuscinetto non consente spostamenti assiali liberi.

I *cuscinetti a rullini* impiegano corpi volventi cilindrici di *piccolo diametro* e *notevole lunghezza*. Si adottano quando lo *spazio radiale* a disposizione è estremamente ridotto (alberi di grande diametro in alloggiamenti stretti) oppure su cuscinetti di grande diametro e alta velocità, dove la massa ridotta e concentrata del rullino mitiga gli effetti della *forza centrifuga*.

I *cuscinetti a rulli orientabili a botte* presentano rulli con profilo laterale leggermente bombato e una pista dell'anello esterno *sferica*. Questa geometria unisce un'elevata capacità di carico radiale (grazie all'estesa linea di contatto) alla possibilità di *autoadattamento* in presenza di momenti flettenti o errori di allineamento dell'albero, consentendo all'anello interno di basculare senza sovraccaricare i bordi dei rulli.

=== Cuscinetti per Carichi Assiali
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),[Quando l'azione è unicamente *assiale*, l'architettura del cuscinetto viene orientata perpendicolarmente all'asse del rotore: i due anelli sono montati in sequenza lungo la linea d'asse con i corpi volventi (sfere o rulli disposti radialmente) interposti. Collegando un anello in battuta al rotore e l'altro allo statore (con foro passante largo sull'anello fisso), il sistema sviluppa una reazione vincolare in un *unico verso* (*semplice effetto*).],[#align(center)[
  #image("images/fig_cuscinetti_5181.png", width: 100%)
]
])
Per gestire *carichi assiali bidirezionali* (*doppio effetto*) si ricorre a un sistema multiplo a *tre anelli*: un anello centrale calettato sull'albero e due anelli laterali (superiore e inferiore, con foro passante) vincolati allo statore. A seconda del verso di applicazione della spinta, l'anello centrale comprime la corona di sfere superiore oppure quella inferiore, garantendo in entrambi i casi la reazione vincolare.

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),[=== Cuscinetti per Carichi Combinati (Obliqui)
  Per sopportare carichi cospicui che presentano simultaneamente componenti *assiali* e *radiali*, si impiegano i *cuscinetti obliqui* (_angular contact_, a sfere o a rulli conici). Le piste sono sagomate in modo *asimmetrico*: presentano uno spallamento pronunciato su un lato e risultano più libere sul lato opposto, cosicché la *retta d'azione* della forza di contatto tra corpi volventi e piste risulti inclinata di un angolo $alpha$ rispetto al piano radiale.],[

  #image("images/fig_cuscinetti_7991.png", width: 90%)
]
)
Data l'asimmetria geometrica, un singolo cuscinetto obliquo reagisce a spinte assiali cospicue (*frecce nere* in figura) in un *solo verso*; una spinta nel verso opposto tenderebbe a sfilare l'anello privo di bordino di ritegno. Nel caso del classico radiale a sfere, invece, la capacità assiale bidirezionale è solo moderata (*frecce bianche*): un carico assiale eccessivo farebbe risalire la sfera sul bordo della pista portando al disassemblaggio del cuscinetto. Per ottenere una reazione assiale *bidirezionale* elevata e bloccare eventuali *momenti di ribaltamento*, si adottano cuscinetti a *doppia corona* (a sfere o a rulli) oppure il montaggio in coppia di due cuscinetti obliqui singoli in opposizione (configurazioni a *"O"* o ad *"X"*).

=== Montaggio e Precarico
I cuscinetti obliqui lavorano al meglio quando sottoposti a un *precarico assiale*. Il precarico forza gli anelli a chiudersi sui corpi volventi annullando i giochi interni, distribuendo uniformemente le tensioni sulle superfici di contatto e garantendo la massima precisione della retta d'azione inclinata. In presenza di una spinta assiale esterna, inoltre, il cuscinetto che tenderebbe a scaricarsi perde solo una parte del proprio precarico e continua comunque a collaborare alla reazione, alleggerendo il cuscinetto opposto. Durante l'accoppiamento, la taratura del precarico viene eseguita serrando opportunamente *ghiere filettate* o interponendo distanziali calibrati che spingono in direzione assiale.

Esiste una *regola aurea* nel montaggio (e nello smontaggio) dei cuscinetti: la *forza di piantaggio* (applicata tramite presse o martello e bussole/distanziali che non danneggino la superficie frontale) deve agire *esclusivamente sull'anello accoppiato con interferenza*. Se si monta il cuscinetto nell'alloggiamento si spinge sull'*anello esterno*; se si pianta sull'albero si spinge sull'*anello interno*.

#nota[
  *Importante per l'esame (regola aurea del montaggio):* non scaricare *mai* la forza di piantaggio passando attraverso i corpi volventi (es. battendo sull'anello esterno mentre si forza l'anello interno sull'albero). Questo errore provoca la *punzonatura* (improntatura plastica) delle piste, innescando precocemente fatica da contatto e rottura in esercizio.
]

== Danneggiamento
Per impostare correttamente il calcolo di durata e la verifica di sicurezza dei cuscinetti a corpi volventi è fondamentale analizzare le principali *modalità di cedimento* e danneggiamento in esercizio. Comprendere queste fenomenologie consente di collegare i meccanismi fisici ai due calcoli progettuali principali: la *durata a fatica* (carichi dinamici) e la *verifica statica* (coefficiente di sicurezza statico).

=== Cedimento per fatica
Il cedimento principale e più tipico nei cuscinetti volventi è il *cedimento per fatica da contatto* (_Rolling Contact Fatigue_, lo stesso meccanismo che interessa il contatto ruota–rotaia in ambito ferroviario). Durante il rotolamento, ogni porzione delle piste e dei corpi volventi attraversa ciclicamente la zona di contatto hertziano, subendo tensioni locali fortemente variabili nel tempo.

Tali tensioni di contatto raggiungono il loro massimo nella *zona subsuperficiale* ("sottopelle"). L'affaticamento progredisce attraverso una sequenza caratteristica:
- *Nucleazione subsuperficiale:* si formano micro-cricche nel "sottopelle" delle piste, dove le tensioni tangenziali cicliche sono più intense.
- *Sfaldamento (_flaking_):* le cricche propagano gradualmente verso l'esterno fino ad affiorare, provocando il distacco e l'asportazione di piccole zolle di materiale dalla pista.
- *Rumorosità e vibrazioni:* compromessa la regolarità geometrica della pista, il passaggio dei corpi volventi sulla zona butterata genera urti e moti sussultori (analogamente a un'auto che incontra una buca sull'asfalto), causando un netto incremento di vibrazioni e rumore anomalo (sintomo classico, ad esempio, nei cuscinetti di una lavatrice a fine vita).
- *Formazione di crateri (_pitting_):* il lubrificante in pressione durante il rotolamento si insinua nelle cricche aperte agendo da cuneo idraulico, accelerando l'asportazione di materiale e ampliando i crateri superficiali.
- *Grippaggio:* i detriti metallici asportati possono trascinarsi nella zona di contatto tra corpi volventi e piste, causando danneggiamenti severi fino al *grippaggio* o alla rottura del cuscinetto.

La *durata del cuscinetto*, in definite condizioni di esercizio, è definita proprio come il *numero di giri al quale compaiono le prime cricche affioranti in superficie*. Una volta raggiunta o superata la durata a fatica e comparsi i sintomi di _flaking_ e vibrazione, l'unico rimedio consiste nel *sostituire il cuscinetto*, eventualmente installandone uno con *capacità di carico maggiore*.

#grid(
  columns: (1.2fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + top),[=== Cedimento per sovraccarico statico
  Un'altra forma di danneggiamento deriva da *carichi eccessivi* applicati quando il cuscinetto è fermo ($omega = 0$) o in moto lentissimo. Un sovraccarico statico elevato può derivare da urti in esercizio, inceppamenti o impuntamenti della linea di trasmissione, carichi eccessivi allo spunto oppure dal peso stesso dell'albero in fase di montaggio. L'effetto principale è un'*indentazione* o *improntatura*: i corpi volventi vengono premuti contro la pista producendo *deformazioni permanenti (plastiche)*, localizzate o distribuite, sulla pista o sul corpo volvente stesso.],[#include "figs/cuscinetti/cuscinetti-fig04.typ"
])

Tali deformazioni alterano la regolarità geometrica delle piste di rotolamento, innescando vibrazioni, rumorosità, maggiore attrito e una drastica riduzione della durata utile in esercizio.

Poiché un livello minimo di deformazione plastica è fisicamente inevitabile sotto contatti hertziani molto caricati, si fissa una *soglia di deformazione plastica ammissibile* pari a circa $1/10000$ della dimensione del corpo volvente. A titolo di esempio, per una sfera di diametro $D_w = 10 thin "mm"$, la deformazione plastica massima tollerata equivale a $1 thin mu"m"$.

#grid(
  columns: (1.2fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),[L'*analisi visiva delle piste* permette di diagnosticare l'origine del sovraccarico:
- *Sovraccarico radiale fisso:* quando una forza radiale insiste sempre nella stessa direzione sull'anello statorico (fermo), il carico si ripartisce su un arco di corpi volventi: l'improntatura è massima nella zona direttamente caricata e sfuma gradualmente ai lati.
- *Sovraccarico ovalizzante:* carichi eccessivi e opposti lungo un diametro (es. sede ovalizzata) concentrano le impronte *specularmente* sui due lati opposti dello stesso diametro sull'anello fermo (mentre sull'anello rotante il danno appare distribuito lungo la circonferenza).],[#include "figs/cuscinetti/cuscinetti-fig05.typ"
])

#nota[
  *Indicazione d'esame (verifica statica):* come sottolineato a lezione, i calcoli di verifica di un cuscinetto devono sempre affiancare alla *durata a fatica* anche la *verifica statica* contro l'improntatura plastica (soglia $D_w / 10000$): quest'ultima non va mai omessa negli esercizi né nella relazione tecnica.
]

=== Cedimento per disallineamento e Cuscinetti Orientabili

#grid(
  columns: (1fr, 1fr),
  column-gutter: 3em,
  align: (left + horizon, center + horizon),[È molto frequente, specialmente su rotori lunghi (come negli alberi delle turbine idroelettriche), che i piani di appoggio dei supporti non siano perfettamente allineati e complanari (*disassamento*). In altri casi, la snellezza dell'albero sotto carico produce una linea elastica molto pronunciata (*flessione*). In entrambe le situazioni, la *rotazione flessionale relativa* fra l'anello interno e quello esterno può superare il limite geometrico tollerato dal cuscinetto. Il contatto si altera drasticamente: sulle piste compare una *traccia di usura asimmetrica e diagonale* (da un bordino all'altro), insorgono rumorosità e sovraccarichi locali fino al possibile *"sgabbiamento"*, ossia la perdita spontanea della configurazione di assemblaggio.],[
#image("images/fig_cuscinetti_0506.png", width: 120%)

])

Per prevenire questo cedimento si impone una rigorosa *verifica della rotazione flessionale degli alberi* in corrispondenza dei supporti e, come rimedio costruttivo, l'adozione di *cuscinetti orientabili*, capaci di autoadattarsi.

Le architetture orientabili compensano il momento di ribaltamento lasciando ruotare liberamente l'anello interno senza generare impuntamenti o reazioni vincolari anomale:
- *Cuscinetti a rulli a botte:* impiegano rulli con superficie laterale bombata che rotolano su una pista esterna a geometria sferica; l'anello interno può inclinarsi seguendo la deformata dell'albero mantenendo un contatto regolare.
- *Cuscinetti orientabili a doppia corona (a sfere o a rulli):* offrono un adattamento sferico complessivo con elevata stabilità e capacità di carico (spesso detti anche _cuscinetti sferici_).
- *Cuscinetti assiali con piastra di orientabilità (e orientabili a rullini):* impiegano piste tradizionali appoggiate su anelli di contenimento o piastre di supporto sagomate sfericamente (oppure rullini che lavorano direttamente sull'albero con anello esterno orientabile), permettendo all'intero gruppo di allinearsi alla direzione del carico.

=== Usura sede/anello: Fretting Corrosion
L'*usura delle superfici di contatto* tra il cuscinetto e le sue sedi di montaggio (interfaccia albero–anello interno o sede–anello esterno) rappresenta un difetto particolarmente grave. Nasce quando il *forzamento (interferenza)* non riesce a mantenere un vincolamento completamente stabile: anche in presenza di interferenza nominale, carichi elevati, forze centrifughe o variazioni termiche fra materiali dissimili possono ridurre il calettamento e innescare *microscorrimenti relativi* (vibrazioni di strisciamento) all'interfaccia. Questo strisciamento microscopico continuo, amplificato dalla rugosità superficiale, provoca una vera e propria abrasione meccanica (_fretting_, paragonabile a un'azione di "grattugiamento" del materiale). In presenza di agenti atmosferici o ambienti aggressivi, l'abrasione si combina con l'ossidazione generando *ruggine di contatto* e degradazione chimico-meccanica accelerata: il fenomeno completo è noto come *_fretting corrosion_* e produce superfici diffusamente erose, macchie scure e cricche superficiali sull'anello.

Per prevenire la _fretting corrosion_ è essenziale individuare quale anello richieda l'*interferenza più stretta*, analizzando la *cinematica dei carichi*:
1. *Carico rotante:* si verifica quando la direzione del carico è fissa nello spazio ma l'anello ruota, oppure quando l'anello è fermo ma la direzione del carico ruota nel tempo. Tutti i punti della circonferenza dell'anello attraversano ciclicamente la zona di massimo carico, sollecitando fortemente lo scorrimento relativo dell'anello sulla propria sede: l'anello soggetto a *carico rotante* necessita inderogabilmente di un'*interferenza forte e garantita*.
2. *Carico fisso:* si verifica quando anello e carico sono entrambi fermi oppure ruotano alla stessa velocità angolare. Il carico insiste sempre sulla stessa zona dell'anello: la condizione non innesca moti relativi critici ed è meno severa (può ammettere un accoppiamento più libero).
3. *Direzione indeterminata:* si presenta in configurazioni cinematiche incerte o con carichi oscillanti/variabili senza una direzione prevalente definita; richiede cautela progettuale e generalmente interferenza su *entrambi gli anelli*.

*Esempi schematici di applicazione:*
- _Assale fisso e ruota rotante_ (es. ruota non motrice di un veicolo): il peso del veicolo è una forza verticale fissa. L'anello interno è fermo sull'assale e sente il carico sempre nel punto inferiore (*carico fisso*). L'anello esterno ruota solidale al mozzo della ruota e vede il peso percorrere tutta la sua circonferenza (*carico rotante*): l'*interferenza critica* va quindi garantita tra *anello esterno e sede della ruota*.
- _Assale rotante e supporto fisso_ (es. albero di trasmissione supportato dal telaio): il carico verticale è fisso nello spazio. L'anello esterno è bloccato nella sede statorica (*carico fisso*), mentre l'anello interno ruota con l'albero attraversando ciclicamente la zona di massima reazione (*carico rotante*): l'*interferenza critica* va quindi applicata tra *anello interno e albero*.

Il principio generale di mitigazione del _fretting_ si estende a tutta la meccanica (ad esempio nei connettori elastici in microelettronica): dove esistono vibrazioni all'interfaccia, occorre eliminare lo scorrimento relativo locale o tramite un vincolo rigido ad alta interferenza (nel caso dei cuscinetti) oppure rendendo flessibile il corpo del vincolo stesso affinché segua solidalmente le oscillazioni senza strisciare sul punto di contatto.

#nota[
  *Importante per l'esame (fretting corrosion e interferenza):* la regola fondamentale è associare l'*interferenza forte* all'anello soggetto a *carico rotante* (cioè quello in moto relativo rispetto alla direzione del carico). Se la direzione del carico è *indeterminata*, entrambi gli anelli devono essere montati con interferenza.
]

== Calcoli e prestazioni in esercizio

#grid(
  columns: (1.4fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),[=== Calcolo della durata dei cuscinetti: Formula base (ISO)
  La previsione della durata a fatica del cuscinetto si basa su *curve di durata $S"-"N"-"P$* che correlano il carico applicato $P$ al numero di cicli (espressi in *milioni di cicli*, indicati con $L$). In analogia alla seconda regione (vita a termine) della *curva di Wöhler* e all'equazione di Basquin — espressa però in termini di *forza* anziché di tensione — si assume che in scala doppio-logaritmica (log-log) tali curve siano rette di inclinazione $p$. La curva di riferimento è la *$B_(10)$*, associata a un livello di *affidabilità del $90\%$* (ossia probabilità di cedimento del $10\%$).],[
#include "figs/cuscinetti/cuscinetti-fig06.typ"
])

La relazione teorica è espressa dalla *Formula base (ISO)*, che impone la costanza del prodotto tra il numero di cicli $N$ e il carico elevato alla potenza $p$:
$ P^p dot N = "cost" = C^p dot 10^6 $

Da cui si ricava la *durata di base in milioni di cicli* $L_(10)$:
$ L_(10) = frac(N, 10^6) = ( frac(C, P) )^p $

Dove:
- *$P$* è il *carico dinamico equivalente* agente sul cuscinetto;
- *$C$* è il *coefficiente di carico dinamico* fornito dai cataloghi, definito come il carico costante sopportato per esattamente $10^6$ cicli con affidabilità del $90\%$;
- *$p$* è l'*esponente di durata* legato alla geometria del contatto: vale *$p = 3$* per i *cuscinetti a sfere* (contatto puntuale) e *$p = 10/3$* per i *cuscinetti a rulli* (contatto lineare).

Se la velocità di rotazione $n$ (espressa in $"giri/min"$ o $"rpm"$) è costante, la durata può essere convertita direttamente in *ore di funzionamento* $L_(10 h)$:
$ L_(10 h) = frac(10^6, 60 dot n) ( frac(C, P) )^p $

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),[In diverse applicazioni meccaniche (come meccanismi pendolari, articolazioni, leveraggi di sterzo o dispositivi tipici della meccanica dell'orologeria), il cuscinetto non compie rotazioni complete di $360 degree$, ma *oscilla periodicamente* attorno alla posizione media con un'escursione angolare di $plus.minus gamma$ (ampiezza totale di ciascuna corsa pari a $2 gamma$, espressa in gradi).

  Poiché a ogni corsa il percorso compiuto dai corpi volventi sulla pista corrisponde a una frazione della rivoluzione completa, la durata non si esprime più in milioni di giri ma in *milioni di oscillazioni* $L_(10 "osc")$, scalando la formula base tramite il fattore geometrico $180 / (2 gamma)$:],[#include "figs/cuscinetti/cuscinetti-fig07.typ"])
  
  $ L_(10 "osc") = frac(180, 2 gamma) ( frac(C, P) )^p $
 
 A parità di carico $P$, quanto più piccola è l'ampiezza angolare $2 gamma$, tanto maggiore risulta il numero di oscillazioni sopportabili prima del cedimento a fatica.
=== Durata di base corretta
La formula teorica di base non tiene conto delle reali condizioni operative del cuscinetto né della presenza di un *limite di fatica* del materiale $P_u$. Per ottenere una stima realistica si introducono dei fattori correttivi che definiscono la *durata corretta* $L_(n m)$ (in milioni di cicli):
$ L_(n m) = a_1 dot a_(x y z) dot ( frac(C, P) )^p $

Il fattore *$a_1$* corregge la durata per livelli di *affidabilità superiori al $90\%$* (dove l'affidabilità percentuale richiesta vale $100 - n$, cosicché $n = 10$ corrisponde al $90\%$, $n = 5$ al $95\%$, $n = 1$ al $99\%$). Al crescere dell'affidabilità richiesta, la durata statistica garantita sulla popolazione di cuscinetti diminuisce sensibilmente:

#align(center)[
  #table(
    columns: 7,
    align: center,
    stroke: 0.6pt,
    inset: 5pt,
    [*Affidabilità (%)*], [$90$], [$95$], [$96$], [$97$], [$98$], [$99$],
    [*Fattore $a_1$*], [$1.00$], [$0.62$], [$0.53$], [$0.44$], [$0.33$], [$0.21$],
  )
]

Il fattore *$a_(x y z)$* (indicato a seconda della fonte come *$a_("SKF")$* sul catalogo SKF o *$a_("ISO")$* nella normativa internazionale) tiene conto delle reali condizioni tribo-meccaniche nel contatto tra corpi volventi e piste. Esso è funzione del *carico limite di fatica* ($P_u$), del *rapporto di viscosità* ($k$) e del *fattore di contaminazione* ambientale ($eta_c$):
$ a_("SKF") = f( eta_c frac(P_u, P) ; k ) $

#nota[
  *Indicazione d'esame (durata base e corretta):* memorizzare i valori dell'esponente *$p = 3$* (sfere) e *$p = 10/3$* (rulli), il significato del pedice $n$ in $L_(n m)$ (affidabilità $= 100 - n$) e tenere presente che $a_("SKF")$ può agire in *entrambi i sensi*: in condizioni gravose può ridurre la durata sotto il valore teorico (es. $0.1"–"0.5$), mentre in condizioni ben lubrificate, pulite e con carico moderato può aumentarla anche di $2"–"20$ volte.
]

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),[=== Viscosità e lubrificazione
  Il comportamento a fatica del cuscinetto dipende strettamente dalla lubrificazione. Si definisce innanzitutto la *viscosità cinematica necessaria* *$nu_1$* (in $"mm"^2/"s"$), ricavabile dal diagramma SKF a lato entrando in ascissa con il *diametro medio* del cuscinetto $d_m = 0.5 (d + D)$ (diametro su cui giacciono i centri dei corpi volventi) e intercettando la retta corrispondente alla *velocità di rotazione* $n$ (in $"giri/min"$).

  Il diagramma riflette il compromesso fisico tra velocità e carico: nei *cuscinetti veloci* (area $n d_m$ superiore) si richiede una viscosità contenuta per limitare la resistenza viscosa e l'eccessivo sviluppo di calore; nei *cuscinetti lenti* e maggiormente caricati (area $n d_m$ inferiore) serve invece una viscosità più elevata per sostenere il carico ed evitare la rottura del meato lubrificante.],[#include "figs/cuscinetti/cuscinetti-fig08.typ"])

Si introduce quindi la *viscosità cinematica effettiva* *$nu$* (in $"mm"^2/"s"$) del lubrificante nelle reali condizioni di funzionamento, che dipende fortemente dalla *temperatura di esercizio* e dalla classe di viscosità normalizzata *ISO VG* (diagramma seguente). Il rapporto tra viscosità effettiva e viscosità necessaria definisce il *rapporto di viscosità* $k$:
$ k = frac(nu, nu_1) $

Di norma si seleziona un lubrificante tale da ottenere *$1 < k < 4$* (in caso di valori $k > 4$, nel diagramma per il calcolo di $a_("SKF")$ si utilizza convenzionalmente *$k = 4$*). Il parametro $k$ descrive fisicamente il regime di contatto all'interno del meato:
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),[
- *$k = 0.1$ (contatto prevalentemente solido):* il meato è molto esiguo e le asperità superficiali del corpo volvente e della pista entrano diffusamente in contatto diretto. Si ottiene un contatto stabile e ben conosciuto con elevata aderenza, ma la dissipazione energetica e l'usura superficiale risultano severe.
- *$k = 1$ (lubrificazione mista):* solo alcune asperità entrano in contatto locale, mentre la gran parte dell'interfaccia è occupata dal lubrificante in pressione che esercita una significativa azione di sostentamento, realizzando un buon compromesso tra aderenza e contenimento dell'attrito.
- *$k = 4$ (separazione fluida completa):* le asperità non si toccano e la pressione è trasferita interamente dal meato fluido (il corpo volvente "flotta" sul film di lubrificante). Ciò riduce drasticamente l'usura e agevola l'asportazione del calore, ma introduce effetti non lineari di smorzamento fluido che rendono meno prevedibile la dinamica del sistema; valori eccessivi di $k$ comportano inoltre maggiore attrito interno nel fluido e forte riscaldamento.],[#include "figs/cuscinetti/cuscinetti-fig09.typ"])

=== Contaminazione e determinazione di $a_("SKF")$
L'influenza dell'ambiente esterno e del grado di pulizia del lubrificante è quantificata dal *fattore di contaminazione* *$eta_c$*. In condizioni di massima pulizia (assenza di particelle solide significative, come in laboratorio o con filtrazione estrema e schermi efficaci) $eta_c$ vale $1$; al peggiorare delle condizioni ambientali verso contaminazioni elevate o estreme il fattore decresce sensibilmente. A parità di contaminazione, la penalizzazione è *più severa nei cuscinetti di piccolo diametro* ($d_m$ ridotto), poiché lo spazio ristretto accentua l'azione abrasiva della singola particella contaminante.

Il coefficiente correttivo *$a_("SKF")$* si legge infine su appositi diagrammi di catalogo (distinti per famiglia di cuscinetto, es. SKF p. 96 per i radiali a sfere) entrando in ascissa con il parametro combinato $eta_c frac(P_u, P)$ e scegliendo la curva corrispondente al valore di $k$ calcolato (usando $k = 4$ se $k > 4$).

=== Tipologie di lubrificante
Per operare in modo affidabile i cuscinetti devono essere adeguatamente lubrificati; la scelta del lubrificante dipende da tre fattori principali: *temperatura*, *velocità di rotazione* e *influenza dell'ambiente circostante*. Le temperature di lavoro più favorevoli si ottengono impiegando la *minima quantità di lubrificante* compatibile con la continuità del film: un quantitativo eccessivo aumenterebbe la dissipazione viscosa e altererebbe il meccanismo di contatto volvente. Poiché il lubrificante degrada nel tempo, occorre ripristinarlo periodicamente (se grasso) o filtrarlo (se olio), fatta eccezione per i cuscinetti dotati di *protezioni incorporate* (schermi o guarnizioni striscianti) pre-lubrificati a vita con grassi ad alta durata.
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  row-gutter: 1em,
  align: (left + horizon, center + horizon),[
- *Lubrificazione a grasso:* ideale per sistemi autonomi e confinati senza circuiti esterni. Il grasso è trattenuto facilmente, protegge da contaminanti, umidità e acqua e lavora tra una temperatura minima (*LTL*, avviamento agevole) e una massima (*HTL*, perdita di consistenza). Ad alte velocità un eccesso di grasso provoca rapidi picchi termici; con ingrassaggi ripetuti (figura a lato) si prevede una camera in basso a sinistra da cui rimuovere il *grasso esausto*.],[#image("images/fig_cuscinetti_6020.png", width: 75%)],[
- *Lubrificazione a olio:* impiegata quando alte velocità o temperature escludono il grasso, oppure quando componenti adiacenti (es. ingranaggi) usano già olio. Può essere a *bagno d'olio / sbattimento* (cuscinetto orientabile a rulli in figura, che pesca periodicamente nella coppa cedendo calore) oppure a *ricircolo* (pompe, iniettori e filtrazione continua), preferibile ad altissime velocità per smaltire calore e prevenire l'invecchiamento dell'olio.],[
#image("images/fig_cuscinetti_4101.png", width: 70%)
])

#block(breakable: false)[
=== Carico dinamico equivalente (costante nel tempo)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),[Per carico puramente radiale (o assiale) vale $P = F_r$ (oppure $P = F_a$). In presenza di *carichi combinati* (forza radiale $F_r$ e assiale $F_a$ a risultante costante nel tempo), si definisce un *carico dinamico equivalente* *$P$* — ossia il carico puramente radiale fittizio che produce la stessa durata a fatica:
  $ P = X dot F_r + Y dot F_a $

  I coefficienti *$X$* e *$Y$* sono tabulati a catalogo (es. SKF pp. 255–257) in funzione del parametro $f_0 dot frac(F_a, C_0)$ e del *gioco interno* del cuscinetto (dove $C_0$ è il coefficiente di carico statico e $f_0$ è un fattore tabulato).

  Se la componente assiale è modesta e resta entro la soglia *$e = f(f_0 dot F_a / C_0)$*, cioè per *$F_a / F_r lt.eq e$*, il contributo assiale si trascura e si pone direttamente *$P = F_r$*.],[#align(center)[
  #image("images/fig_cuscinetti_9150.png", width: 75%)
]
])
]

=== Condizioni di lavoro variabili (Regola di Miner)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),[In molti casi reali il carico sul cuscinetto non è costante ma varia lungo la missione operativa. Scomponendo lo spettro di lavoro utile in intervalli a carico equivalente costante $P_1, P_2, dots.h$ (come nella curva a gradini in figura), ciascuno agente per una *frazione di durata* $U_i$ (con $sum U_i = 1$), si applica l'ipotesi di accumulo lineare del danno analoga alla *regola di Palmgren-Miner*:
  $ sum frac(U_i dot L_(10 m), L_(10 m i)) = 1 $

],[#include "figs/cuscinetti/cuscinetti-fig12.typ"])
  Risolvendo rispetto alla durata complessiva in milioni di cicli si ottiene:
  $ L_(10 m) = frac(1, sum frac(U_i, L_(10 m i))) $
Dove *$L_(10 m i) = a_1 a_(x y z) (C / P_i)^p$* rappresenta la durata corretta SKF (o ISO) che il cuscinetto avrebbe se operasse interamente nella singola condizione di carico $P_i$. In alternativa, la stessa logica consente di definire un carico equivalente medio di missione da inserire direttamente nella formula di durata.

=== Calcolo statico ed equivalente statico
La selezione e la verifica in base al *coefficiente di carico statico* *$C_0$* sono obbligatorie quando il cuscinetto:
- *non ruota* ($omega = 0$);
- compie *movimenti lenti* di oscillazione o allineamento;
- opera a *basse velocità* con richiesta di durata modesta;
- ruota in condizioni ordinarie ma può subire *severi urti o sovraccarichi transitori*.

In ogni caso, anche quando il dimensionamento principale è a fatica, è sempre necessaria una *verifica statica* considerando il *massimo carico statico* che può manifestarsi in esercizio o al montaggio. In presenza di carichi combinati si determina il *carico statico equivalente* *$P_0$*:
$ P_0 = X_0 dot F_r + Y_0 dot F_a $
dove $X_0$ e $Y_0$ sono coefficienti tabulati a catalogo per ciascuna tipologia di cuscinetto. La *verifica statica* (e la corrispondente scelta a catalogo) impone che il rapporto tra $C_0$ e $P_0$ superi il fattore di sicurezza statico *$s_0$*:
$ frac(C_0, P_0) gt.eq s_0 quad arrow.r.double quad C_0 gt.eq s_0 dot P_0 $

#block(breakable: false)[
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),[Il *fattore di sicurezza statico* *$s_0$* (tabella SKF p. 106 a lato) viene scelto incrociando tre parametri operativi:
  - la *certezza del livello di carico* (elevata per carichi gravitazionali noti senza vibrazioni; bassa in presenza di carichi di picco o urti incerti);
  - il *regime di movimento* (continuo oppure poco frequente);
  - l'*accettabilità di deformazioni permanenti* sulle piste (*Sì*, *Limitata*, *No*, legata ai requisiti di silenziosità e precisione).

],[#let tabella-carico = block(breakable: false)[
  #set text(size: 7.5pt, hyphenate: false)
  #set par(justify: false, leading: 0.45em)

  #table(
    columns: (1.6fr, auto, auto, auto, 1.1fr),
    fill: rgb("#d8eff5"),
    stroke: none,
    align: left + top,
    inset: (x: 3.5pt, y: 3.5pt),

    table.header(
      table.cell(rowspan: 3)[*Certezza del livello di carico*],
      table.cell(colspan: 3)[*Movimento continuo*],
      [*Movimento poco frequente*],

      table.cell(colspan: 3)[Accettabilità deformazione permanente],
      [Accettazione deformazione permanente],

      [Sì], [Limitata], [No], [Sì],
      table.hline(stroke: 0.8pt + rgb("#222222")),
    ),

    [*Elevata certezza* \ Ad esempio, carichi gravitazionali e nessuna vibrazione],
    [0,5], [1], [2], [0,4],

    [*Bassa certezza* \ Per esempio, carichi di picco.],
    [≥~1,5], [≥~1,5], [≥~2], [≥~1],
  )
]

#tabella-carico])
]
  A differenza dei classici coefficienti di sicurezza strutturali (sempre $> 1$), *$s_0$ può assumere valori inferiori all'unità* (fino a $0.4"–"0.5$) nei casi in cui le deformazioni plastiche siano tollerate e il carico sia noto con elevata certezza.
=== Limitazioni operative: carico minimo, velocità massima e momento di attrito
Durante la rotazione deve essere sempre garantito un *carico minimo* che mantenga i corpi volventi saldamente a contatto con le piste: in caso contrario, le forze d'inerzia dei corpi volventi e della gabbia possono innescare dannosi *strisciamenti* e vibrazioni irregolari (peggiorando usura, _fretting_ e invalidando i modelli di durata). Empiricamente, in prima approssimazione si richiede:
- *$P_("min") = 0.01 dot C$* per i *cuscinetti a sfere*;
- *$P_("min") = 0.02 dot C$* per i *cuscinetti a rulli*.

La soglia è doppia per i rulli poiché l'estensione lineare della loro area di contatto richiede una forza maggiore per assicurare una pressione di contatto uniforme e stabile, laddove la sfera concentra naturalmente il carico su una regione ristretta. Indicazioni più puntuali sono riportate a catalogo per ciascuna serie.

La *velocità di rotazione massima* è imposta principalmente dalla *temperatura limite di esercizio* del lubrificante e del materiale del cuscinetto, nonché dagli effetti centrifughi ad alte velocità. Tale limite dipende dall'equilibrio termico tra il calore generato per attrito interno e la capacità di smaltimento termico del sistema; i diagrammi di catalogo permettono di determinare la velocità ammissibile in funzione del carico applicato e della viscosità del lubrificante.

Per dimensionare correttamente l'attuazione motrice e valutare la *resistenza all'avviamento* (coppia di spunto necessaria per mettere in rotazione l'albero dalla quiete), in prima approssimazione per carichi modesti ($P < 0.1 C$) si stima il *momento di attrito*:
$ M_("attrito") = 0.5 dot mu dot F dot d $
dove *$mu$* è il coefficiente di attrito equivalente (compreso tra $0.0015$ e $0.0050$ a seconda della tipologia di cuscinetto), *$F$* è il carico dinamico equivalente e *$d$* è il diametro del foro interno del cuscinetto (cosicché $0.5 d$ rappresenta il braccio di riferimento). Nel bilancio complessivo allo spunto occorre sommare a $M_("attrito")$ anche il momento resistente di eventuali *guarnizioni striscianti* e la coppia inerziale del rotore.

#pagebreak()
== Criteri di Montaggio
=== Regole Essenziali e Gradi di Libertà
I *criteri di montaggio* definiscono le regole con cui si selezionano, si posizionano e si vincolano i cuscinetti tra l'albero (rotore) e l'alloggiamento (statore). Poiché in esercizio l'albero è soggetto a spinte assiali e dilatazioni termiche, le scelte progettuali si muovono tra due esigenze opposte: *vincolare strettamente* l'albero per ottenere massima precisione e rigidezza, oppure *lasciare opportuni gradi di libertà* (assiali o rotazionali) affinché il sistema si adatti a dilatazioni termiche e inflessioni senza generare forze parassite che abbatterebbero la durata dei cuscinetti.

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),[Le *regole essenziali* (SKF 70–77) per il montaggio di una coppia di cuscinetti radiali prevedono che:
- *Uno dei due cuscinetti* deve essere *fissato assialmente* (lato di vincolo) per definire la posizione dell'albero e sopportare i carichi assiali (se non assorbiti da altro dispositivo).
- *L'altro cuscinetto* deve permettere gli *spostamenti assiali* dell'albero (dilatazioni termiche o tolleranze costruttive).
- Per *alberi corti* si può adottare un *montaggio in opposizione*, in cui ciascun cuscinetto guida assialmente l'albero in un solo verso.
],[#image("images/fig_cuscinetti_1222.png", width: 100%)

])
- Gli anelli soggetti a *carico rotante* devono essere montati con *interferenza*.
- I cuscinetti soggetti a carichi con *direzione indeterminata* devono avere *entrambi gli anelli* montati con interferenza.

Lo spostamento assiale sul lato libero può essere realizzato secondo due modalità distinte (illustrate nello schema precedente):
- *Movimento assiale interno al cuscinetto:* si impiega un cuscinetto a rulli cilindrici (o a rullini) in cui uno dei due anelli (tipicamente l'anello interno) è privo di bordini laterali, consentendo ai rulli di scorrere assialmente sulla pista pur mantenendo entrambi gli anelli bloccati sulle rispettive sedi.
- *Movimento assiale esterno (tra cuscinetto e alloggiamento):* quando i corpi volventi sono vincolati assialmente tra le piste (sfere o rulli orientabili), l'adattamento si ottiene lasciando l'*anello esterno libero di scorrere* assialmente nella sede statorica (*accoppiamento libero*).

#pagebreak()
=== Configurazioni di Montaggio: Vincolo e Adattamento
L'articolazione dei supporti combina diverse architetture per gestire spinte assiali, carichi radiali elevati e momenti di ribaltamento. Analizzando le principali configurazioni di riferimento:
#grid(
  columns: (1fr, 1fr),
  rows: (8),
  column-gutter: 1em,
  row-gutter: 0.9em,
  align: (left + horizon, center + horizon),[*1. Vincolo/libero a spostamento interno (sfere + rulli):* l'albero è supportato da un cuscinetto radiale a sfere a sinistra e da uno a rulli cilindrici a destra. Il cuscinetto a sfere è totalmente bloccato: l'anello esterno è fissato da coperchio e anello elastico, quello interno da spallamento e ghiera filettata; le piste semicircolari impediscono moti assiali rendendo il supporto fisso. Il grado di libertà termico è fornito dal cuscinetto a rulli opposto, con anello interno privo di bordini.],[#image("images/fig_cuscinetti_6021.png", width: 75%)

],[*2. Configurazione a tre cuscinetti (4 punti di contatto + rulli):* per carichi radiali elevati si impiegano due cuscinetti a rulli cilindrici, affidando il vincolo assiale bidirezionale a un *cuscinetto a sfere a quattro punti di contatto* affiancato al rullo di sinistra. Avendo l'anello interno diviso in due metà, esso funge da obliquo compatto reversibile; un *gioco radiale* sull'anello esterno lo scarica dalle forze radiali (sostenute dal rullo), mentre la dilatazione dell'albero è affidata al rullo di destra.],[

#image("images/fig_cuscinetti_8772.png", width: 90%)

],[*3. Coppia di cuscinetti obliqui a "X" + rulli cilindrici:* sul lato vincolato si può montare una *coppia di cuscinetti obliqui a sfere* a *"X"* (rette d'azione convergenti), che sostituisce in forma compatta il cuscinetto a quattro punti garantendo reazioni radiali, assiali bidirezionali e una coppia anti-ribaltamento — essenziale per mantenere perfettamente verticali ingranaggi massivi ed evitarne l'usura. Il grado di libertà assiale resta sul cuscinetto a rulli opposto.],[#align(center)[
  #image("images/fig_cuscinetti_0264.png", width: 90%)
]

],[*4. Configurazione orientabile (rulli a botte + CARB):* quando occorre lasciare che l'albero si infletta liberamente senza sovraccaricare i supporti, si usa sul lato bloccato un *cuscinetto orientabile a rulli a botte* (pista esterna sferica che consente la rotazione della sezione sostenendo carichi radiali e assiali). Dal lato opposto si monta un *cuscinetto toroidale (tipo CARB)*, la cui pista curva asseconda l'inflessione e, priva di bordini, permette l'adattamento assiale.],[
#align(center)[
  #image("images/fig_cuscinetti_4983.png", width: 90%)
]

],[*5. Vincolo/libero a spostamento esterno (coppia a sfere):* un'alternativa consiste nello *spostamento esterno*: il cuscinetto radiale a sfere di sinistra è completamente bloccato sia sull'albero sia sullo statore, mentre sul cuscinetto di destra l'anello esterno è lasciato libero di traslare assialmente nella sede. In presenza di dilatazioni termiche, l'anello interno trascina le sfere facendo scorrere l'intero cuscinetto nella sede statorica; le sfere consentono inoltre una moderata rotazione della sezione.],[
#image("images/fig_cuscinetti_1048.png", width: 90%)

],[*6. Spostamento esterno con orientabili a rulli a botte:* la stessa architettura a *spostamento esterno* si realizza simmetricamente con due *cuscinetti orientabili a rulli a botte*: uno è totalmente vincolato assialmente, mentre sull'altro l'anello esterno scorre liberamente nella sede statorica. Rispetto alla coppia a sfere, pista sferica e rulli a botte offrono capacità di carico nettamente superiore e arco di oscillazione più ampio per assecondare le inflessioni.],[
#image("images/fig_cuscinetti_4166.png", width: 90%)

],[*7. Configurazioni in opposizione (alberi corti / alta rigidezza):* utilizzate per ingranaggi lunghi e massivi che richiedono precisione e orizzontalità, impiegano due *cuscinetti obliqui a sfere* o a *rulli conici* montati alle estremità con piste asimmetriche specchiate. Ciascun cuscinetto guida assialmente l'albero in un verso; le rette d'azione inclinate offrono elevata reazione anti-ribaltamento e il sistema viene *precaricato* per annullare i giochi.],[
#image("images/fig_cuscinetti_3163.png", width: 90%)

],[*8. Configurazioni in opposizione flottanti:* usate quando il vincolo assiale è affidato ad altri organi o le esigenze sono modeste, lasciano un grado di libertà controllato a *entrambi* i cuscinetti per un adattamento bidirezionale senza sovraccarichi. Si ottiene con un gioco assiale sugli anelli esterni nella sede statorica (a sinistra) oppure con cuscinetti a rulli aventi un solo bordino sull'anello interno (a destra), suddividendo lo scorrimento fra i due supporti.],[
#image("images/fig_cuscinetti_1249.png", width: 100%)

])

=== Bloccaggio Assiale e Radiale
#grid(
  columns: (0.75fr, 1fr),
  column-gutter: 2em,
  align: (left + horizon, center + horizon),[Il *bloccaggio assiale* degli anelli sfrutta soluzioni costruttive analoghe a quelle del collegamento albero–mozzo (illustrate nelle sei varianti a lato):
- *Anello filettato (ghiera)* sull'albero per serrare l'anello interno (anche su codoli o bussole coniche);
- *Piastra terminale* fissata con viti in testa all'albero e *coperchio terminale* avvitato allo statore per trattenere l'anello esterno;
- *Anelli di ancoraggio (elastici)* inseriti in apposite cave (che indeboliscono meno la sezione rispetto a fori filettati prossimi al foro dell'albero);
- *Collari di spallamento* e *bussole distanziali* per definire con precisione le battute assiali.],[#align(center)[
  #image("images/fig_cuscinetti_1679.png", width: 100%)
]

])

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),[È cruciale che il bloccaggio assiale rispetti i *raggi di raccordo* agli spallamenti. La superficie smussata dell'anello *non deve mai interferire* con il raccordo dello spallamento dell'albero: nella zona d'angolo deve sempre rimanere un *vuoto (passaggio d'aria)* per evitare fenomeni di incollamento/sottovuoto e assicurare una battuta perfetta dell'anello sulla superficie piana verticale. Se il raccordo dell'albero è troppo ampio rispetto allo smusso del cuscinetto (es. per ridurre l'effetto d'intaglio sull'albero), si interpone un *collare distanziale sagomato* che offre una superficie di riscontro piana compatibile.

 ],[
#image("images/fig_cuscinetti_4691.png", width: 95%)
])
 Per il *bloccaggio radiale*, invece, si ricorre a un *accoppiamento con interferenza*, particolarmente critico in presenza di carichi rotanti: nella trattazione del forzamento albero–mozzo l'anello interno funge da mozzo sull'albero, mentre l'anello esterno si comporta come un albero forato calettato nel corpo statorico (mozzo).
 
Gli accoppiamenti consigliati a catalogo (SKF 140–175) consentono di ottenere il *gioco radiale interno* appropriato (partendo da un cuscinetto con gioco iniziale normale) nel caso di *alberi pieni* in cui *un solo anello* sia montato con interferenza e le condizioni termiche siano ordinarie. Per *alberi cavi* occorre applicare apposite formule correttive (SKF 146); qualora invece *entrambi gli anelli* siano accoppiati con interferenza o le condizioni termiche non siano normali, si devono selezionare cuscinetti con *gioco interno iniziale diverso dal normale*.

La scelta delle tolleranze agisce sulle sedi secondo lo schema *foro base* o *albero base*. Va ricordato che *l'interferenza non serve per bloccare assialmente i cuscinetti*, bensì per evitare che l'anello si allenti o slitti sulla propria sede in esercizio per effetto di carichi rotanti, centrifugazione o dilatazioni termiche. Le interferenze (o i giochi) dei vari accoppiamenti normalizzati sono riportati nei cataloghi indicando per ciascuno:
- gli *scostamenti* dimensionali (dell'anello e della relativa sede);
- il *campo di interferenza (o gioco) teorico*, calcolato combinando gli estremi delle fasce di tolleranza;
- il *campo di interferenza (o gioco) probabile (al $99\%$)*, valutato su base statistica in base alla distribuzione reale delle lavorazioni nella fascia di tolleranza.

Poiché gli anelli dei cuscinetti hanno spessore ridotto e tendono a copiare le irregolarità geometriche della sede, *le sedi dei cuscinetti* devono garantire anche adeguate *precisioni di forma* e *di posizione* (tolleranze geometriche a disegno), unitamente alle *rugosità* superficiali prescritte.

Le condizioni di interferenza (o di accoppiamento libero) devono essere *verificate in condizioni di esercizio*. Assimilando l'anello del cuscinetto a un *anello sottile*, la perdita di calettamento tra cuscinetto e albero fornisce l'*interferenza effettiva*:
$ i_("effettivo") = i_("min") - Delta i^R - Delta i^T - Delta i^omega $

Dove $i_("min")$ è ricavata dalle tabelle di catalogo e i tre termini di perdita valgono:
- *Perdita per rugosità ($Delta i^R$):*
  $ Delta i^R = 2 dot 0.4 dot (R_a^("albero") + R_a^("anello")) quad [mu"m"] $
  Durante il calettamento le creste delle asperità superficiali di albero e anello vengono spianate plasticamente, riducendo l'interferenza iniziale. Il fattore $2$ riporta la perdita sul diametro (due lati opposti), mentre il coefficiente adimensionale $0.4$ quantifica lo spianamento delle creste. Per l'anello del cuscinetto si assume il valore di catalogo *$R_a^("anello") = 0.4 thin mu"m"$*, mentre $R_a^("albero")$ dipende dalla finitura della sede sull'albero.
- *Perdita per dilatazione termica ($Delta i^T$):*
  $ Delta i^T = D_c (alpha_m - alpha_a) Delta T $
  Dove $D_c$ è il diametro di calettamento, $alpha_m$ è il coefficiente di dilatazione termica lineare del mozzo (anello del cuscinetto, in acciaio), $alpha_a$ quello dell'albero e $Delta T$ la variazione di temperatura rispetto al montaggio. Se anche l'albero è in acciaio ($alpha_m = alpha_a$), non vi è dilatazione differenziale e risulta *$Delta i^T = 0$*.
- *Perdita per centrifugazione ($Delta i^omega$)* (considerando l'albero indeformabile):
  $ Delta i^omega = frac(d dot rho dot omega^2 dot d_("e anello")^2, 4 dot E) $
  Assimilando l'anello a un anello sottile di diametro interno $d$, diametro esterno dell'anello interno $d_("e anello")$, densità $rho$ e modulo elastico $E$, l'espansione radiale centrifuga alla velocità angolare $omega$ riduce l'interferenza di $Delta i^omega$.

La *velocità limite di "scalettamento"* (perdita totale di aderenza tra anello e albero) si determina ponendo *$i_("effettivo") = 0$*:
$ omega^2 = frac(4 dot E dot (i_("min") - Delta i^R - Delta i^T), d dot rho dot d_("e anello")^2) $

#nota[
  *Attenzione (punti chiave su spallamenti e interferenza):* (1) in corrispondenza dello spallamento deve sempre rimanere *aria* tra lo smusso dell'anello e il raggio di raccordo dell'albero; (2) l'*interferenza radiale non blocca assialmente* il cuscinetto, ma previene slittamento, _fretting corrosion_ e *scalettamento* in esercizio.
]

=== Esecuzione del Montaggio
Le procedure di montaggio (illustrate nei cataloghi, es. SKF 176, e distinte tra cuscinetti scomponibili e non) si dividono in *montaggio a freddo* (alla pressa, dimensionando la forza necessaria per vincere l'attrito da interferenza) e *montaggio a caldo* (riscaldando l'anello o raffreddando l'albero). Per il montaggio a caldo, il salto termico necessario si calcola come nel collegamento albero–mozzo:
$ Delta T = frac(i_("max") + s, alpha dot d dot 10^3) $

Dove *$i_("max")$* è l'interferenza massima in $mu"m"$ e *$s$* è il gioco aggiuntivo di montaggio (tipicamente *$30 div 100 thin mu"m"$*).

Esistono *limiti termici stringenti* per il riscaldamento, dettati soprattutto dalle proprietà chimico-fisiche dei lubrificanti più che dal materiale metallico: i cuscinetti *non devono essere riscaldati oltre i 120°C* e, se dotati di *lubrificazione a vita*, *non oltre gli 80°C* (indicativamente 70–80°C).

=== Disposizioni Particolari: Cuscinetti Obliqui e Precarico

#grid(
  columns: 2,
  gutter: 1em,
  align: (left + horizon, center + horizon),
  [I *cuscinetti obliqui* (a sfere o a rulli conici) sopportano simultaneamente carichi radiali e assiali. A causa della loro geometria inclinata, un carico radiale genera una *forza assiale interna* che deve essere equilibrata da una reazione opposta; per questo motivo vengono generalmente montati in coppia (la coppia di cuscinetti appaiati è denominata *"gruppo"*).

  Le disposizioni fondamentali dei gruppi appaiati sono tre — *in tandem*, *ad "O"* e *ad "X"* — distinte dalla geometria delle *rette d'azione* delle forze di contatto e dalla modalità di registrazione del precarico (riassunte nello schema a lato e dettagliate di seguito).],
  [#align(center)[
  #image("images/fig_cuscinetti_4314.png", width: 100%)
]],
)

- *In tandem:* rette d'azione parallele; entrambi i cuscinetti collaborano nel sopportare carichi assiali elevati in un *solo verso*.
- *Ad "O":* rette d'azione *divergenti* verso l'asse di rotazione; sopportano spinte assiali nei due versi e offrono un'elevata resistenza ai *momenti ribaltanti* (soluzione più rigida, che richiede la registrazione sull'*anello interno*, solitamente bloccato).
- *Ad "X":* rette d'azione *convergenti* (incrociate verso l'asse); sopportano carichi assiali nei due versi ma sono meno rigide e non adatte a momenti ribaltanti elevati (richiedono la registrazione sull'*anello esterno*).

Le coppie di cuscinetti possono essere fornite con *gioco* o con *precarico* (inteso come un *gioco negativo* assiale iniziale predeterminato). Per regolare gioco o precarico si impiegano spesso *distanziali* calibrati tra gli anelli oppure si portano a contatto diretto gli anelli sfruttando fino in fondo la conicità, registrando simultaneamente i due cuscinetti secondo opportune procedure d'officina.

Gli effetti di un *opportuno precarico* sono:
- *Aumento di rigidezza:* il sistema risulta compatto e privo di cedimenti iniziali.
- *Riduzione della rumorosità:* eliminando i giochi si impedisce ai corpi volventi di "ballare" sotto carichi dinamici.
- *Maggiore precisione di guida dell'albero:* la posizione assiale e radiale del rotore è definita con estrema accuratezza.
- *Compensazione di usure e assestamenti:* limita i microscorrimenti relativi (riducendo il rischio di _fretting_).
- *Più lunga durata e migliore distribuzione del carico:* in presenza di una forza assiale esterna, il cuscinetto precaricato che tenderebbe a scaricarsi mantiene comunque una quota di reazione, alleviando il carico sul cuscinetto opposto.

Tuttavia, un *precarico eccessivo* induce maggiore attrito, temperature di lavoro più elevate e riduzione della durata; all'opposto, un *gioco eccessivo* impedisce di sfruttare appieno la capacità di carico, riduce la durata e genera non linearità nella risposta dinamica del sistema.

A causa dell'inclinazione delle rette d'azione, un carico radiale $R$ applicato a un cuscinetto obliquo (o a un gruppo in tandem) induce una *forza assiale interna* su metà circonferenza. Tale azione si somma al *carico assiale esterno* ($K_a$) e deve essere inclusa nella forza assiale totale $F_a$ per il calcolo del carico dinamico equivalente $P$ e della durata (le formule per i diversi casi di montaggio sono tabellate sui cataloghi, es. SKF 401 per obliqui a sfere e SKF 682 per rulli conici, spesso affiancate a *diagrammi di precarico* per tarare l'interferenza in funzione dei carichi esterni). Ai fini dell'equilibrio dell'albero, occorre inoltre ricordare che le reazioni radiali agiscono nei *centri di pressione* dei cuscinetti — spostati assialmente rispetto al centro geometrico del singolo cuscinetto (individuando la distanza effettiva $H$ tra i vincoli) — e che nella taratura del precarico rivestono un ruolo decisivo esperienza progettuale e sperimentazione (SKF 182–187).

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),[I *cuscinetti assiali (reggispinta)*, sia a semplice sia a doppio effetto, *non sopportano carichi radiali*. Quando un'applicazione richiede un vincolo a *cerniera pura* — ovvero completa libertà di orientamento angolare dell'albero unita alla capacità di sostenere simultaneamente carichi assiali e radiali elevati — un singolo cuscinetto non è sufficiente.

  In questi casi il progettista combina nello stesso tratto di albero due architetture distinte: un *cuscinetto assiale a sede sferica* (a sinistra in figura, dedicato alla spinta assiale) e un *cuscinetto radiale orientabile a rulli a botte* (a destra, dedicato al carico radiale), avendo cura di *far coincidere esattamente i rispettivi centri di oscillazione* delle due superfici sferiche. Pur comportando costi e ingombri maggiori, l'assieme ruota liberamente attorno al centro comune garantendo tutte le reazioni vincolari richieste senza impuntamenti.],[
#align(center)[
  #image("images/fig_cuscinetti_9911.png", width: 80%)
]

])
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),[La risposta al *momento di ribaltamento* $M_f$ dipende fortemente dalla disposizione scelta. Le rette d'azione delle forze di contatto proiettano la propria intersezione sull'asse del rotore in due punti che fungono da *"fuochi"* (centri di pressione) per le forze di reazione $F$:
  - Nella *configurazione ad "O"* le rette d'azione sono divergenti e la distanza tra i fuochi (*braccio $h_2$*) è ampia. A parità di momento esterno $M_f$, le forze di reazione $F$ richieste ai corpi volventi per generare la coppia equilibrante risultano minori (oppure, a parità di forza, il momento resistente è molto maggiore): la disposizione ad *"O"* resiste quindi nettamente meglio al momento flettente.
  - Nella *configurazione ad "X"* le rette d'azione sono convergenti, il *braccio $h_1$* è molto più ridotto (*$h_2 > h_1$*) e la capacità anti-ribaltamento è inferiore. Risulta tuttavia più compatta assialmente ed è preferibile quando si desidera evitare di sovraccaricare i cuscinetti opponendosi in modo troppo rigido alla flessione dell'albero.],[#align(center)[
  #image("images/fig_cuscinetti_0276.png", width:85%)
]
])

#nota[
  *Importante per l'esame (nomenclatura "O" e "X"):* la denominazione *"O"* o *"X"* si riferisce *esclusivamente alla geometria delle rette d'azione* (risultanti delle forze di contatto tra corpi volventi e piste), *mai agli assi geometrici dei rulli*. Nei cuscinetti a rulli conici gli assi dei corpi volventi disegnano anzi la figura opposta rispetto alle rette d'azione: è quindi sempre dalle rette d'azione che si ricavano i fuochi e il braccio anti-ribaltamento ($h_2 > h_1$).
]

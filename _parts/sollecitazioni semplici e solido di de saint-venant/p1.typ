#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Sollecitazioni semplici e solido di De Saint-Venant

#domanda-esame(numero: 7)[Descrivere la prova di trazione (provino e diagramma tensione-deformazione) e spiegare come se ne ricavano i parametri elastici del materiale.]
== Trazione uniassiale e prova di trazione

In una trave soggetta a trazione o compressione semplice lungo l'asse $x$, nell'ipotesi di #ipotesi[trave omogenea, lontano dai punti di applicazione del carico e da variazioni brusche della geometria], tutte le fibre subiscono lo stesso allungamento e le sezioni rette traslano parallelamente a sé stesse. Le tensioni interne risultano pertanto uniformemente distribuite sull'area $A$ della sezione retta; indicando con $N$ lo sforzo normale (pari al carico applicato $P$), la *tensione normale uniassiale* vale:

$ sigma_(x x) = N / A $

Il primo pedice di $sigma_(x x)$ indica la direzione della normale alla sezione considerata, il secondo la direzione della tensione; con il carico espresso in $"N"$ e l'area in $"mm"^2$, l'unità di misura è $"N/mm"^2 = "MPa"$. L'allungamento assoluto $Delta l$ della trave di lunghezza iniziale $l$ definisce la *deformazione unitaria* (o allungamento relativo):

$ epsilon_(x x) = (Delta l) / l $

Per caratterizzare staticamente la risposta meccanica dei materiali si eseguono prove sperimentali di trazione e compressione mediante macchine idrauliche o elettromeccaniche, costituite da una struttura fissa e da una struttura mobile dotate di ganasce di serraggio per il provino. La prova di trazione è condotta preferibilmente in _controllo di deformazione_, applicando il carico lentamente in modo da rimanere in regime statico (per i metalli si imposta una velocità di deformazione compresa tra $2.5 dot 10^(-4) "s"^(-1)$ e $2.5 dot 10^(-3) "s"^(-1)$), secondo le prescrizioni delle normative tecniche (ad esempio UNI EN ISO).

#figrid(

  [
    I provini per la prova di trazione presentano due *teste di serraggio* raccordate a un tratto utile calibrato di lunghezza iniziale $L_0$ e sezione iniziale $S_0$. Si impiegano di norma provini a sezione circolare con rapporto $L_0 \/ d approx 15$, oppure provini piatti a sezione rettangolare ($S_0 = a b$). Al termine della prova si rilevano la lunghezza finale $L_u$ e l'area ristretta $S_u$ nella zona di rottura. Per le prove di compressione si adottano invece provini cilindrici corti.
  ],
  [
    #include "../../figs/sollecitazioni-semplici-e-solido-di-de-saint-venant/sollecitazioni-semplici-e-solido-di-de-saint-venant-fig01.typ" /* figura materiale-c6-p1-01, pagina 8: Ridisegna i tre schemi del provino di trazione: provino cilindrico con sezione $S_0$, diam */
  ],
)

=== Diagramma tensione-deformazione e parametri elastici

Dalla prova di trazione si ricava il *diagramma tensione-deformazione* $sigma$-$epsilon$, che lega la tensione nominale all'allungamento relativo ed è convenzionalmente suddiviso in quattro zone principali, illustrate nella figura seguente.

#fig-safe(include "../../figs/sollecitazioni-semplici-e-solido-di-de-saint-venant/sollecitazioni-semplici-e-solido-di-de-saint-venant-fig02.typ", caption: [Diagramma tensione-deformazione $sigma$-$epsilon$ di un materiale duttile con le quattro zone caratteristiche.]) /* figura materiale-c6-p1-02, pagina 10: Ridisegna la curva $sigma$-$epsilon$ con assi etichettati $sigma$ (verticale) ed $epsilon$ */

Le quattro regioni del diagramma descrivono l'evoluzione del comportamento meccanico del provino al crescere della deformazione:

- *tratto O-A (zona di elasticità)*: il materiale segue una legge lineare con diretta proporzionalità tra tensione e deformazione;
- *tratto A-B (zona di snervamento)*: il provino subisce un sensibile allungamento senza apprezzabile incremento del carico (questo tratto non è evidente in tutti i materiali);
- *tratto B-C (zona di incrudimento)*: l'allungamento prosegue con un aumento del carico fino al valore massimo nel punto $C$, ma con pendenza molto inferiore rispetto al tratto elastico;
- *tratto C-D (zona di snervamento locale)*: in una sezione del provino si innesca un restringimento localizzato (*strizione*) che conduce al cedimento finale nel punto $D$.

Scaricando il provino da un punto nel tratto elastico O-A, la deformazione si annulla completamente ($epsilon_"pl" = 0$). Se invece lo scarico avviene da un punto $K$ oltre il limite elastico, la curva di scarico segue una retta parallela al tratto O-A: il recupero elastico è pari a $epsilon_"el"$, mentre a carico nullo permane nel provino una *deformazione plastica residua* $epsilon_"pl"$.

Dal diagramma $sigma$-$epsilon$ e dalle misure geometriche sul provino si estraggono i parametri meccanici ed elastici fondamentali:

- *modulo elastico* (o modulo di Young) $E = sigma \/ epsilon$, definito dalla pendenza del tratto lineare elastico O-A;
- *limite di proporzionalità* $R_p$, tensione oltre la quale cessa la proporzionalità lineare, e *limite di elasticità*, tensione massima senza deformazioni residue; nei materiali privi di snervamento evidente ($R_(e H)$, $R_(e L)$) la normativa definisce $R_p$ convenzionalmente in corrispondenza di una piccola deformazione plastica residua $epsilon_"pl"$ prescritta (ad esempio $R_"p0.2"$, determinata graficamente tracciando la retta parallela al tratto elastico O-A a partire da $epsilon_"pl" = 0.2%$ fino a intersecare la curva $sigma$--$epsilon$);
- *tensione di rottura* $R_m = F_"max" \/ S_0$, rapporto tra la forza massima raggiunta nel punto $C$ e l'area iniziale $S_0$ della sezione retta;
- *allungamento percentuale a rottura* $A$, che misura la deformazione plastica residua al cedimento finale (punto $D$):

  $ A = (L_u - L_0) / L_0 dot 100 $

_Integrazione (non presente nelle slide):_ nel tratto elastico lineare si ricava anche il *coefficiente di Poisson* $nu$, definito come il rapporto cambiato di segno tra la deformazione trasversale di contrazione e quella longitudinale di allungamento, $nu = - epsilon_t \/ epsilon_l = - (Delta d \/ d) \/ (Delta l \/ L_0)$. Per un materiale _isotropo_, determinati $E$ e $nu$ dalla prova di trazione, il modulo di elasticità tangenziale segue dalla relazione $G = E \/ (2 (1 + nu))$.

L'allungamento percentuale a rottura $A$ quantifica l'ampiezza del campo plastico e consente di classificare convenzionalmente i materiali rispetto alla soglia indicativa $A = 5%$: al di sotto di tale valore il comportamento si definisce *fragile* (come nelle ghise), mentre al di sopra si definisce *duttile* (come nella maggior parte dei metalli), con differenze evidenti anche nell'aspetto della superficie di frattura: nei materiali *fragili* la rottura avviene per decoesione frontale lungo una superficie piatta ortogonale all'asse di trazione (governata da $sigma$), mentre nei materiali *duttili* avviene per scorrimento lungo piani inclinati a $45 degree$ con caratteristica frattura a *coppa-cono* (governata da $tau$).

== Tensione e deformazione ingegneristiche e reali

Le normative utilizzano i *valori ingegneristici* (o nominali), riferiti all'area iniziale $S_0$ e alla lunghezza iniziale $L_0$ del provino:

$ sigma = F / S_0, quad epsilon = (l - L_0) / L_0 = (Delta l) / L_0 $

Durante la strizione, tuttavia, l'area effettiva $A$ della sezione ristretta diminuisce sensibilmente. Tenendo conto della sezione istantanea e dell'allungamento incrementale, la *tensione reale* $sigma'$ e la *deformazione reale* $epsilon'$ risultano:

$ sigma' = F / A, quad epsilon' = integral_(L_0)^l (dif l) / l = ln (l / L_0) $

#nota-attenzione(titolo: "Attenzione — Tratto discendente del diagramma ingegneristico")[Nel diagramma ingegneristico il tratto C-D decresce perché la forza è divisa per l'area iniziale $S_0$ anziché per quella reale ristretta $A$. In termini di tensione reale $sigma'$, invece, la curva continua a crescere oltre $C$ fino al cedimento effettivo.]

== Coefficiente di sicurezza e tensione ammissibile

Per progettare un componente meccanico evitando il cedimento statico, si definisce la *tensione ammissibile* (o di sicurezza) $sigma_"amm"$ come rapporto tra una tensione limite $sigma_L$ del materiale e un *coefficiente di sicurezza* $s > 1$:

$ sigma_"amm" = sigma_L / s $

La scelta della tensione limite $sigma_L$ dipende dal comportamento del materiale:

- per i *materiali duttili* si assume il limite di snervamento, $sigma_L = R_p$ (oppure $R_(e H)$), ottenendo $sigma_"amm" = R_p \/ s$;
- per i *materiali fragili* (e in alcuni casi per materiali moderatamente plastici) si assume il limite di rottura, $sigma_L = R_m$, ottenendo $sigma_"amm" = R_m \/ s$.

=== Esempio: dimensionamento a trazione di un'asta

Si vuole determinare l'area $A$ di un corpo cilindrico in acciaio S235 ($R_p = 235 "MPa"$) sottoposto a uno sforzo di trazione $P = 100 thin 000 "N"$, assumendo un coefficiente di sicurezza $s = 1.5$ rispetto allo snervamento. La tensione ammissibile e l'area minima richiesta valgono:

$ sigma_"amm" = R_p / s = 235 / 1.5 approx 157 "MPa", quad A = P / sigma_"amm" = (100 thin 000) / 157 approx 637 thin "mm"^2 $

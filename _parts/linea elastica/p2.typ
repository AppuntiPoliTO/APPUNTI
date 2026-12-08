#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Integrazione a tratti per carichi concentrati

Quando una trave inflessa è soggetta a carichi concentrati, a coppie concentrate o a variazioni di sezione lungo l'asse, la funzione momento flettente $M_(f z) (x)$ non è rappresentabile con un'unica espressione analitica su tutta la luce, ma risulta definita a tratti. Per applicare il metodo della doppia integrazione si divide la trave in tratti nei quali $M_(f z) (x)$ è continuo e si integra l'equazione differenziale separatamente su ciascuno di essi.

Ogni tratto introduce due costanti di integrazione. Oltre alle condizioni di vincolo agli estremi, per determinare tutte le costanti occorre imporre le *condizioni di continuità* nei punti di raccordo tra tratti adiacenti: in assenza di cerniere interne o cedimenti, sia lo spostamento trasversale $v (x)$ sia la rotazione flessionale $theta (x)$ devono assumere lo stesso valore da sinistra e da destra.

=== Esempio: trave appoggiata con carico concentrato

Consideriamo una trave prismatica $A B$ di lunghezza $L$ e rigidezza flessionale $E I_z$ costante, semplicemente appoggiata agli estremi $A$ ($x = 0$) e $B$ ($x = L$) e sottoposta a un carico concentrato $P$ rivolto verso il basso nel punto $D$ ad ascissa $x = L \/ 4$. Si vogliono determinare l'equazione della linea elastica, la rotazione $theta_D$ e la freccia $v_D$ nel punto di applicazione del carico.

#fig-safe(include "../../figs/materiale-c7-p2-01.typ", caption: [Trave semplicemente appoggiata con carico concentrato asimmetrico: schema di carico e deformata.]) /* figura materiale-c7-p2-01, pagina 1: Due schemi affiancati della trave semplicemente appoggiata $A B$ con cerniera in $A$, carr */

Dall'equilibrio statico le reazioni verticali agli appoggi valgono $R_A = 3 P \/ 4$ e $R_B = P \/ 4$. Il momento flettente è continuo ma lineare a tratti, con espressioni distinte in $A D$ ($0 lt.eq x lt.eq L \/ 4$) e in $D B$ ($L \/ 4 lt.eq x lt.eq L$):

$ M_(A D) (x) = (3 P) / 4 x quad "e" quad M_(D B) (x) = (3 P) / 4 x - P (x - L / 4) = - 1 / 4 P x + 1 / 4 P L $

Sostituendo $M_(A D) (x)$ nell'equazione differenziale della linea elastica e integrando due volte nel tratto $A D$, si ottengono le leggi di rotazione e freccia in funzione delle costanti $C_1$ e $C_2$:

$ E I_z (dif^2 v_(A D)) / (dif x^2) &= 3 / 4 P x \
  E I_z theta_(A D) (x) = E I_z (dif v_(A D)) / (dif x) &= 3 / 8 P x^2 + C_1 \
  E I_z v_(A D) (x) &= 1 / 8 P x^3 + C_1 x + C_2 $

Analogamente, integrando due volte nel tratto $D B$ si introducono le costanti $C_3$ e $C_4$:

$ E I_z (dif^2 v_(D B)) / (dif x^2) &= - 1 / 4 P x + 1 / 4 P L \
  E I_z theta_(D B) (x) = E I_z (dif v_(D B)) / (dif x) &= - 1 / 8 P x^2 + 1 / 4 P L x + C_3 \
  E I_z v_(D B) (x) &= - 1 / 24 P x^3 + 1 / 8 P L x^2 + C_3 x + C_4 $

Le quattro costanti di integrazione si determinano imponendo le due condizioni di vincolo agli appoggi e le due condizioni di continuità in $D$ ($x = L \/ 4$):

- spostamento nullo in $A$: $v_(A D) (0) = 0$;
- spostamento nullo in $B$: $v_(D B) (L) = 0$;
- continuità della rotazione in $D$: $theta_(A D) (L \/ 4) = theta_(D B) (L \/ 4)$;
- continuità della freccia in $D$: $v_(A D) (L \/ 4) = v_(D B) (L \/ 4)$.

Sostituendo tali condizioni nelle espressioni integrate si ottiene il sistema lineare:

$ C_2 &= 0 \
  1 / 12 P L^3 + C_3 L + C_4 &= 0 \
  3 / 128 P L^2 + C_1 &= 7 / 128 P L^2 + C_3 \
  (P L^3) / 512 + C_1 L / 4 &= (11 P L^3) / 1536 + C_3 L / 4 + C_4 $

Dalla terza equazione si ricava $C_1 - C_3 = P L^2 \/ 32$; sostituendo nella quarta si ottiene $C_4$, quindi dalla seconda $C_3$ e infine $C_1$:

$ C_1 = - 7 / 128 P L^2, quad C_2 = 0, quad C_3 = - 11 / 128 P L^2, quad C_4 = (P L^3) / 384 $

Sostituendo $C_1$ e $C_2$ nelle equazioni del tratto $A D$ si ottengono la rotazione e la linea elastica per $0 lt.eq x lt.eq L \/ 4$:

$ E I_z theta_(A D) (x) = 3 / 8 P x^2 - 7 / 128 P L^2 quad "e" quad E I_z v_(A D) (x) = 1 / 8 P x^3 - (7 P L^2) / 128 x $

Valutando queste espressioni in $x = L \/ 4$, si ricavano la rotazione e la freccia nel punto $D$:

$ theta_D = - (P L^2) / (32 E I_z) quad "e" quad v_D = - (3 P L^3) / (256 E I_z) $

_Nota: con carico asimmetrico la freccia $v_D$ sotto il carico non è la freccia massima della trave (infatti $theta_D != 0$); il massimo assoluto si trova nel tratto più lungo $D B$, dove si annulla $theta_(D B) (x) = 0$._

#domanda-esame(numero: 19)[Di che grado sono i polinomi della linea elastica con carichi concentrati e con carico distribuito? Quale carico dà il grado massimo e perché?]
== Grado dei polinomi della linea elastica

Il grado del polinomio che descrive la linea elastica $v (x)$ su ciascun tratto a rigidezza flessionale $E I_z$ costante dipende direttamente dalla legge di variazione del carico applicato. Richiamando le equazioni indefinite di equilibrio della trave rettilinea, con asse $y$ verso l'alto e carico distribuito $q (x)$ positivo verso il basso, si ha $(dif T_y) \/ (dif x) = - q (x)$ e $(dif M_(f z)) \/ (dif x) = T_y (x)$. Derivando due volte l'equazione differenziale della linea elastica si ottiene l'equazione differenziale del quarto ordine:

$ E I_z (dif^4 v) / (dif x^4) = (dif^2 M_(f z)) / (dif x^2) = - q (x) $

Poiché ogni integrazione rispetto a $x$ aumenta di un'unità il grado del polinomio (due integrazioni a partire da $M_(f z) (x)$, quattro a partire da $q (x)$), si distinguono i seguenti casi:

- *coppie concentrate*: nei tratti scarichi il taglio è nullo e il momento flettente è costante (grado $0$), quindi la rotazione $theta (x)$ è lineare (grado $1$) e la linea elastica $v (x)$ è un polinomio parabolico (grado $2$) a tratti;
- *carichi concentrati* (forze puntuali): tra un punto di applicazione e il successivo $q (x) = 0$, il taglio è costante a tratti (grado $0$) e il momento flettente è lineare a tratti (grado $1$), per cui la rotazione è quadratica (grado $2$) e la linea elastica $v (x)$ è un *polinomio cubico (grado $3$) a tratti*;
- *carico uniformemente distribuito* ($q = "cost"$): il taglio è lineare (grado $1$) e il momento flettente è parabolico (grado $2$), per cui la rotazione è cubica (grado $3$) e la linea elastica $v (x)$ è un *polinomio di quarto grado*;
- *carico distribuito variabile*: se $q (x)$ è un polinomio di grado $n$ (ad esempio $n = 1$ per un carico triangolare), integrando quattro volte $E I_z (dif^4 v) \/ (dif x^4) = - q (x)$ si ottiene una linea elastica di grado $n + 4$ (quinto grado per carico lineare).

Tra le condizioni di carico canoniche, il grado massimo della linea elastica è dunque prodotto dal *carico distribuito* (grado $4$ se uniforme, grado $n + 4$ se variabile di grado $n$). La ragione risiede nell'equazione del quarto ordine: il carico distribuito compare direttamente come termine noto di $(dif^4 v) \/ (dif x^4)$ e subisce quattro integrazioni successive, mentre i carichi concentrati agiscono solo come discontinuità puntuali del taglio (o del momento nel caso di coppie), lasciando $q (x) = 0$ all'interno di ogni tratto e limitando il grado della deformata a $3$ (o $2$).

#nota[
  Gli esempi già svolti confermano questo risultato: sia la mensola sia la trave appoggiata con carico concentrato $P$ presentano deformate cubiche (grado $3$, a tratti nel secondo caso), mentre la trave appoggiata con carico uniformemente distribuito $q$ ha deformata di quarto grado.
]

== Metodo di sovrapposizione degli effetti

Quando una trave presenta più carichi simultanei o geometrie articolate (come travi con sbalzi), il momento flettente è definito su molti tratti e la doppia integrazione richiede sistemi algebrici laboriosi. Nelle ipotesi di #ipotesi[materiale lineare elastico] e di #ipotesi[piccoli spostamenti], l'equazione differenziale della linea elastica è lineare e vale il *principio di sovrapposizione degli effetti*: la freccia e la rotazione complessive in qualunque sezione si ottengono sommando algebricamente i contributi dovuti a ciascun carico applicato separatamente.

Questo approccio consente di sfruttare i *casi notevoli* di travi a singola campata, per i quali frecce e rotazioni sono note in forma chiusa, scomponendo la struttura complessa in schemi elementari e tenendo conto delle rotazioni rigide dei tratti scarichi.

#nota-metodo(titolo: "Procedura — Sovrapposizione degli effetti")[
  + Scomporre il sistema di carico in condizioni elementari, ciascuna riconducibile a uno schema notevole noto.
  + Risolvere separatamente ogni schema calcolando la freccia e, dove necessario, la rotazione flessionale nella sezione d'interesse.
  + Per eventuali tratti a sbalzo scarichi, tenere conto del trasporto rigido dovuto alla rotazione della sezione di attacco ($v = theta dot L_"sbalzo"$).
  + Sommare algebricamente i contributi ottenuti rispettando una convenzione di segno univoca (ad esempio positivo verso l'alto).
]

=== Tabella dei casi notevoli della linea elastica

La tabella seguente raccoglie in valore assoluto le frecce massime e le rotazioni agli estremi degli schemi isostatici fondamentali di lunghezza $L$ e rigidezza flessionale $E I_z$ costante, utili nell'applicazione diretta del principio di sovrapposizione degli effetti:

#block(breakable: false)[
  #set text(size: 8.8pt)
  #table(
    columns: (1.7fr, 1.05fr, 1.25fr),
    inset: (x: 5pt, y: 3pt),
    align: (left, center, center),
    fill: (_, row) => if row == 0 { c-tabella-head } else if calc.odd(row) { white } else { c-tabella-stripe },
    table.header(
      text(fill: c-tabella-head-text, weight: "bold")[Schema di carico],
      text(fill: c-tabella-head-text, weight: "bold")[Freccia massima $|v_"max"|$],
      text(fill: c-tabella-head-text, weight: "bold")[Rotazione notevole $|theta|$],
    ),
    [*Mensola*, forza $P$ all'estremità], [$(P L^3) / (3 E I_z)$], [$theta_"lib" = (P L^2) / (2 E I_z)$],
    [*Mensola*, carico uniforme $q$], [$(q L^4) / (8 E I_z)$], [$theta_"lib" = (q L^3) / (6 E I_z)$],
    [*Mensola*, coppia $M$ all'estremità], [$(M L^2) / (2 E I_z)$], [$theta_"lib" = (M L) / (E I_z)$],
    [*Appoggiata*, forza $P$ in mezzeria], [$(P L^3) / (48 E I_z)$], [$theta_A = theta_B = (P L^2) / (16 E I_z)$],
    [*Appoggiata*, carico uniforme $q$], [$(5 q L^4) / (384 E I_z)$], [$theta_A = theta_B = (q L^3) / (24 E I_z)$],
    [*Appoggiata*, coppia $M$ in un estremo ($B$)], [$(M L^2) / (9 sqrt(3) E I_z)$ \ _(a $x = L \/ sqrt(3)$ da $A$)_], [$theta_B = (M L) / (3 E I_z)$, $theta_A = (M L) / (6 E I_z)$],
  )
]

=== Esempio: trave appoggiata con sbalzo

#[
#show math.equation.where(block: true): set block(above: 0.75em, below: 0.75em)
#figrid(
  columns: (1.15fr, 0.85fr),
  gutter: 1.2em,
  [
    Consideriamo una trave prismatica $A B C$ di rigidezza flessionale $E I_z$ costante, vincolata con un carrello in $A$ e una cerniera in $B$ (luce $A B = 2 a$) e dotata di uno sbalzo $B C$ di lunghezza $a$. La trave è caricata da una forza verticale $F_1$ verso il basso in mezzeria del tratto $A B$, da una forza verticale $F_2$ verso il basso all'estremità libera $C$ e da una forza assiale $F_3$ in $C$. Si vuole determinare la freccia verticale totale $v_T$ in $C$.
  ],
  [
    #include "../../figs/materiale-c7-p2-02.typ" /* figura materiale-c7-p2-02, pagina 11: Schema statico della trave $A B C$ con carrello in $A$, cerniera in $B$, estremità libera  */
    #v(0.35em)
    #dida[Trave semplicemente appoggiata con sbalzo soggetta a più carichi concentrati.]
  ],
)

Nell'ipotesi di _piccoli spostamenti_, la forza assiale $F_3$ induce solo sforzo normale nel tratto $B C$ senza generare momento flettente né spostamento trasversale in $C$. La freccia verticale $v_T$ si ottiene quindi sovrapponendo i soli effetti di $F_1$ e $F_2$.

*Contributo del solo carico $F_1$.* Il tratto $A B$ si comporta come una trave semplicemente appoggiata di luce $2 a$ con carico concentrato in mezzeria, mentre lo sbalzo $B C$ è scarico ($M_(f z) = 0$) e rimane rettilineo ruotando rigidamente dell'angolo $theta_(B, 1)$ assunto dalla sezione in $B$. Dal caso notevole della trave appoggiata con carico in mezzeria si ha $theta_(B, 1) = F_1 (2 a)^2 \/ (16 E I_z)$ in senso antiorario, che solleva l'estremità $C$ verso l'alto di:

$ v_1 = theta_(B, 1) dot a = (F_1 (2 a)^2) / (16 E I_z) a = (F_1 a^3) / (4 E I_z) $

*Contributo del solo carico $F_2$.* Lo sbalzo $B C$ trasmette alla sezione $B$ della campata $A B$ una forza verticale $F_2$ (assorbita dalla cerniera) e una coppia concentrata oraria $M_B = F_2 a$. Lo spostamento verso il basso del punto $C$ si compone di due aliquote:

- rotazione rigida dello sbalzo dovuta alla rotazione oraria $theta_(B, 2) = M_B (2 a) \/ (3 E I_z)$ della campata appoggiata $A B$ soggetta alla coppia di estremità $M_B$:
  $ v_2 = theta_(B, 2) dot a = (F_2 a (2 a)) / (3 E I_z) a = (2 F_2 a^3) / (3 E I_z) $
- inflessione propria dello sbalzo $B C$, assimilabile a una mensola di lunghezza $a$ incastrata in $B$ con carico $F_2$ all'estremità:
  $ v_3 = (F_2 a^3) / (3 E I_z) $

*Sovrapposizione dei contributi.* Assumendo positivi gli spostamenti rivolti verso l'alto, la freccia risultante nell'estremità libera $C$ è la somma algebrica dei tre contributi:

$ v_T = v_1 - v_2 - v_3 = (F_1 a^3) / (4 E I_z) - (2 F_2 a^3) / (3 E I_z) - (F_2 a^3) / (3 E I_z) = (F_1 a^3) / (4 E I_z) - (F_2 a^3) / (E I_z) $
]

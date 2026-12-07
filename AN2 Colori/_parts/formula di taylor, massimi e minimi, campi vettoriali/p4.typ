#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Campi vettoriali e matrice Jacobiana

=== Campi vettoriali: definizione ed esempi

Un *campo vettoriale* estende il concetto di funzione a più variabili al caso in cui anche il risultato sia un vettore, descrivendo grandezze fisiche direzionali che variano da punto a punto.

*Definizione.* Un campo vettoriale nello spazio è una funzione $F: D subset.eq RR^3 -> RR^3$ che associa a ogni punto $(x, y, z) in D$ un vettore $F(x, y, z) in RR^3$ dato da tre componenti scalari:

$ F(x, y, z) = (F_1(x, y, z), F_2(x, y, z), F_3(x, y, z)) = F_1(x, y, z) arrow(i) + F_2(x, y, z) arrow(j) + F_3(x, y, z) arrow(k) $

Nel piano, un *campo piano* $F: D subset.eq RR^2 -> RR^2$ è individuato da due funzioni di due variabili, $F(x, y) = (F_1(x, y), F_2(x, y))$. La definizione si estende in modo analogo a $RR^n -> RR^n$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *Dominio e interpretazione geometrica.* Il dominio del campo è l'intersezione dei domini delle sue componenti:

    $ "dom" F = "dom" F_1 inter "dom" F_2 inter "dom" F_3 $

    Ad esempio, per $F(x, y, z) = (x^2 y e^z, 2 x z, y^2 - sin(x z))$, le tre componenti sono definite su tutto $RR^3$, quindi $"dom" F = RR^3$. Geometricamente, il vettore $F(x, y, z)$ si immagina applicato nel punto $(x, y, z)$.
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c2-p4-01.typ") /* figura appunti_an2-c2-p4-01, pagina 1: Sistema di assi cartesiani x, y, z in R^3 con origine O: un vettore F(x, y, z) applicato n */
  ],
)

#v(0.8em)

==== Esempi fisici e matematici

I campi vettoriali modellano tipicamente campi di forze o velocità distribuite nello spazio:

- *Campo gravitazionale.* È la forza attrattiva esercitata da una massa $M$ (ad esempio il Sole $S$) su una massa unitaria posta nello spazio. I vettori puntano verso la sorgente e si accorciano al crescere della distanza.
- *Campo elettrostatico.* È la forza esercitata da una carica puntiforme su una carica di prova positiva unitaria: le frecce escono radialmente da una carica positiva $q^+$ (repulsione) ed entrano verso una carica negativa $q^-$ (attrazione).
- *Campo delle velocità di un fluido.* Fissato un istante, a ogni particella di un fluido in moto lungo un condotto corrisponde il relativo vettore velocità, che varia in direzione e modulo da un punto all'altro.
- *Gradiente di una funzione scalare.* Data una funzione $f: RR^2 -> RR$ di classe $C^1$, il suo gradiente $nabla f(x, y) = ((partial f)/(partial x), (partial f)/(partial y))$ associa a ogni punto $(x, y)$ un vettore di $RR^2$, costituendo quindi un campo vettoriale $nabla f: RR^2 -> RR^2$.

=== Rappresentazione grafica e linee di flusso

Per i campi vettoriali la rappresentazione tramite grafico è *esclusa*: il grafico di $F: RR^2 -> RR^2$ richiede $RR^4$ (due coordinate di ingresso e due di uscita), mentre quello di $F: RR^3 -> RR^3$ richiede $RR^6$.

*Mappa di frecce.* Si disegna un campione di vettori $F(P)$ applicati ai rispettivi punti $P$ del dominio. La direzione e il verso della freccia indicano quelli del campo, mentre la *lunghezza della freccia* è proporzionale al modulo $|F(P)|$ (intensità del campo). Tre esempi piani chiariscono il legame tra formula analitica e configurazione del campo:

*1. Campo radiale uscente.* Per $F(x, y) = (x, y)$, in ogni punto $P = (x, y)$ il vettore $F(P)$ è parallelo e concorde a $arrow(O P)$ (*direzione radiale*). Il modulo cresce linearmente con la distanza dall'origine:

$ |F(x, y)| = sqrt(x^2 + y^2) $

*2. Campo rotazionale.* Per $F(x, y) = (y, -x)$ il modulo vale ancora $|F(x, y)| = sqrt(x^2 + y^2)$, ma il prodotto scalare con il vettore posizione è nullo:

$ F(x, y) dot (x, y) = y x - x y = 0 => F(P) perp arrow(O P) $

Le frecce risultano tangenti alle circonferenze centrate nell'origine (rotazione oraria). Nell'origine vale $F(0, 0) = (0, 0)$ (*campo nullo*).

*3. Campo gradiente.* Considerando la funzione scalare $f(x, y) = x y$, il campo $F(x, y) = nabla f(x, y) = (y, x)$ mostra come un'espressione algebrica elementare possa generare una configurazione vettoriale articolata di tipo iperbolico attorno all'origine.

*Linee di flusso.* Chiamate anche *linee di forza* o *linee di campo*, sono curve tali che in ogni loro punto il vettore $F$ risulti *tangente* alla curva stessa. Sulle linee si riportano piccole frecce per fissare il verso del campo, visualizzando l'andamento delle forze senza affollare il disegno.

Esempi fisici classici di linee di forza sono il *campo elettrico del dipolo* (una carica positiva e una negativa) e il *campo elettrico del quadrupolo* (due cariche positive e due negative disposte ai vertici di un rombo): in qualsiasi punto dello spazio la direzione della forza è data dalla tangente alla linea passante per quel punto.

=== Continuità, derivabilità e campi centrali

Le proprietà analitiche di un campo vettoriale $F = (F_1, F_2, F_3): RR^3 -> RR^3$ si riconducono direttamente a quelle delle singole funzioni scalari componenti:
- $F$ è *continuo* in un punto (o in un dominio) se $F_1, F_2, F_3$ sono tutte continue in quel punto (o dominio);
- $F$ è *derivabile* (ad esempio rispetto a $x$, oppure di classe $C^1$) se $F_1, F_2, F_3$ sono tutte derivabili (rispettivamente di classe $C^1$).

==== Campi centrali e campi centrali radiali

Tra i campi di maggiore interesse applicativo si distinguono due classi legate alla simmetria rispetto all'origine.

*Campo centrale.* Un campo $F: RR^3 -> RR^3$ (o $RR^2 -> RR^2$) si dice *centrale* se in ogni punto $P = (x, y, z) != O$ il vettore $F(P)$ è parallelo al raggio vettore $arrow(O P)$. Esso assume la forma:

$ F(P) = f(P) P / (|P|) $

dove $f(P)$ è una *parte scalare* (un numero, positivo se uscente o negativo se entrante) e $P / (|P|)$ è il versore radiale (in fisica si scrive spesso $F(arrow(r)) = f(arrow(r)) arrow(r) / (|arrow(r)|)$).

*Campo centrale radiale.* È il caso particolare in cui la parte scalare $f$ dipende *unicamente dalla distanza $|P|$* dall'origine e non dalla direzione:

$ F(P) = f(|P|) P / (|P|) $

Su ogni sfera (o circonferenza nel piano) di centro l'origine e raggio fissato $|P| = r$, tutti i vettori del campo hanno dunque la stessa lunghezza $|f(r)|$.

*Esempi fisici fondamentali.* Entrambe le leggi fondamentali delle forze a distanza generano campi centrali radiali:
- *Campo gravitazionale* di una massa $M$: $F(P) = - G M P / (|P|^3) = (- G M / (|P|^2)) P / (|P|)$, dove $G$ è la costante di gravitazione universale; poiché $f(|P|) = - G M / (|P|^2) < 0$, il campo è sempre attrattivo.
- *Campo elettrico* di una carica puntiforme $q$: $E(P) = q / (4 pi epsilon_0) P / (|P|^3) = (q / (4 pi epsilon_0 |P|^2)) P / (|P|)$, repulsivo per $q > 0$ e attrattivo per $q < 0$.

=== Matrice Jacobiana e derivata delle funzioni composte

==== Matrice Jacobiana

Una funzione scalare $f(x, y)$ possiede due derivate prime raccolte nel vettore gradiente $nabla f$. Un campo vettoriale $F = (F_1, F_2, F_3): RR^3 -> RR^3$ ha invece $3$ componenti derivabili rispetto a $3$ variabili, per un totale di $9$ derivate parziali prime, che si raccolgono in una matrice $3 times 3$ detta *matrice Jacobiana* $J F$:

$ J F = mat("—", nabla F_1, "—"; "—", nabla F_2, "—"; "—", nabla F_3, "—") = mat((partial F_1) / (partial x), (partial F_1) / (partial y), (partial F_1) / (partial z); (partial F_2) / (partial x), (partial F_2) / (partial y), (partial F_2) / (partial z); (partial F_3) / (partial x), (partial F_3) / (partial y), (partial F_3) / (partial z)) $

La matrice Jacobiana svolge il ruolo di «derivata prima» del campo $F$. Nel caso piano $F: RR^2 -> RR^2$, $J F(x, y)$ è una matrice $2 times 2$ con le righe date da $nabla F_1$ e $nabla F_2$.

*Esempio.* Per $F(x, y) = (x^2 sin y, y e^(2x))$, la matrice Jacobiana vale:

$ J F(x, y) = mat(2 x sin y, x^2 cos y; 2 y e^(2x), e^(2x)) $

*Distinzione dalla matrice Hessiana.* La matrice Hessiana $H f$ contiene le derivate *seconde* di una funzione scalare (ed è simmetrica per $f in C^2$); la matrice Jacobiana $J F$ contiene invece le derivate *prime* di un campo vettoriale e *non è in generale simmetrica*, poiché gli elementi simmetrici derivano funzioni diverse ($(partial F_1)/(partial y)$ contro $(partial F_2)/(partial x)$).

==== Derivata delle funzioni composte

Siano $F, G: RR^3 -> RR^3$ due campi #ipotesi[di classe $C^1$]. La funzione composta $F compose G: RR^3 -> RR^3$ associa a $P$ il punto $G(P)$ e poi $F(G(P))$, risultando anch'essa di classe $C^1$. La sua matrice Jacobiana è data dal *prodotto matriciale* delle due Jacobiane (l'ordine conta, perché il prodotto tra matrici non è commutativo!):

$ J(F compose G) = J F(G) dot J G $

La regola ricalca la derivata composta in una variabile, $(f compose g)' = f'(g) dot g'$. Dal punto di vista operativo, se i campi sono noti esplicitamente conviene prima calcolare $F(G(P))$ e poi derivare; la formula matriciale è invece essenziale nei passaggi teorici.

*Caso generale.* Siano $F: RR^n -> RR^k$ ($k$ componenti in $n$ variabili) e $G: RR^m -> RR^n$ ($n$ componenti in $m$ variabili), entrambe di classe $C^1$. La matrice $J F$ ha dimensione $k times n$ e la matrice $J G$ ha dimensione $n times m$. Poiché la composizione $F compose G: RR^m -> RR^k$ porta da $RR^m$ a $RR^k$, la matrice $J(F compose G)$ deve avere dimensione $k times m$, in pieno accordo con il prodotto tra una matrice $k times n$ e una $n times m$:

$ J(F compose G) = underbrace(J F(G), k times n) dot underbrace(J G, n times m) quad -> quad "matrice" k times m $

*Recupero delle formule note.* La formula generale unifica tutte le regole di derivazione composta già viste:
- *Funzione scalare lungo una curva ($n = 2, k = 1, m = 1$):* per $f: RR^2 -> RR$ e $g: RR -> RR^2$ con $g(t) = (x(t), y(t))$, la matrice Jacobiana di $f$ è il vettore riga $1 times 2$ dato dal gradiente $J f = mat((partial f)/(partial x), (partial f)/(partial y))$ e quella di $g$ è il vettore colonna $2 times 1$ dato da $J g = vec(x'(t), y'(t))$. Il prodotto matriciale restituisce la regola della catena:

$ dif / (dif t) (f(x(t), y(t))) = J(f compose g)(t) = mat((partial f)/(partial x), (partial f)/(partial y)) vec(x', y') = (partial f)/(partial x) x' + (partial f)/(partial y) y' $

- *Funzioni di una variabile ($n = k = m = 1$):* le matrici Jacobiane diventano scalari $1 times 1$ e si ritrova $(f compose g)' = f'(g) dot g'$.

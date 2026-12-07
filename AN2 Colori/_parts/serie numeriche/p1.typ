#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

= Serie numeriche

Le *serie* estendono l'operazione di addizione al caso di *infiniti addendi*, numerici o funzionali. La padronanza delle *serie numeriche* è il prerequisito per affrontare le serie di funzioni, strumento centrale nella modellazione di molti problemi ingegneristici.

== Successioni, serie numeriche e serie geometrica

=== Richiamo sulle successioni

Una *successione* di numeri reali è una sequenza infinita di numeri, indicata mediante il *termine generale* $a_n$ al variare dell'indice intero $n$ a partire da un valore iniziale:

- $1, 2, 3, 4, dots$ ha termine generale $a_n = n$ ($n >= 1$);
- $1 / 2, 1 / 3, 1 / 4, 1 / 5, dots$ ha termine generale $a_n = 1 / n$ ($n >= 2$);
- $2, 2^2, 2^3, 2^4, dots$ ha termine generale $a_n = 2^(n - 1)$ ($n >= 2$).

Nel piano cartesiano una successione si rappresenta come una sequenza di *punti isolati* $(n, a_n)$ in corrispondenza degli interi sull'asse delle ascisse. Nel caso di $a_n = 1 / n$, al crescere di $n$ i punti scendono progressivamente verso l'asse orizzontale.

==== Limiti e proprietà definitive

Data una successione reale $a_n$, la convergenza a un limite finito $ell in RR$ significa che la distanza $abs(a_n - ell)$ diventa arbitrariamente piccola per indici sufficientemente grandi; la divergenza a $+oo$ significa che $a_n$ supera definitivamente qualunque soglia prefissata:

$ lim_(n -> oo) a_n = ell <==> forall epsilon > 0, exists N "tale che" forall n >= N, abs(a_n - ell) <= epsilon $
$ lim_(n -> oo) a_n = +oo <==> forall M in RR, exists N "tale che" forall n >= N, a_n >= M $

Una proprietà di $a_n$ vale *definitivamente* se è verificata per ogni $n$ a partire da un certo indice in poi, cioè per tutti i termini tranne al più un numero finito.

*Esempio.* La successione $a_n = n / (n + 1)$ soddisfa $a_n > 99 / 100$ *definitivamente*. Risolvendo la disequazione:
$ n / (n + 1) > 99 / 100 <==> 100 n > 99 n + 99 <==> n > 99 $
la condizione è falsa per i primi $99$ termini, ma risulta sempre vera per ogni $n >= 100$.

Il concetto di proprietà definitiva snellisce la definizione di limite finito: $lim_(n -> oo) a_n = ell$ equivale a richiedere che, per ogni $epsilon > 0$, si abbia $abs(a_n - ell) <= epsilon$ definitivamente.

*Applicazione.* Se $lim_(n -> oo) a_n = 5$, allora $a_n >= 4$ definitivamente. Scegliendo $epsilon = 1 / 2$ nella definizione di limite, vale infatti $abs(a_n - 5) <= 1 / 2$ definitivamente, da cui:
$ a_n - 5 >= -1 / 2 ==> a_n >= 5 - 1 / 2 > 4 quad "(definitivamente)" $

==== Monotonia e limitatezza

- *Successione crescente.* Si dice *crescente* se $a_n <= a_(n + 1)$ per ogni $n$ (e *definitivamente crescente* se la disuguaglianza vale da un certo indice in poi).
- *Successione limitata.* Si dice *limitata* se esiste una costante $M > 0$ tale che $abs(a_n) <= M$ per ogni $n$ (ad esempio $a_n = 1 / n$ soddisfa $abs(a_n) <= 2$ per ogni $n >= 1$).
- *Teorema di monotonia.* Ogni successione crescente ammette sempre limite (finito oppure $+oo$). Se $a_n$ è *crescente e limitata*, il limite è finito e coincide con l'estremo superiore:
  $ lim_(n -> oo) a_n = ell = sup_n a_n in RR $
- *Convergenza e limitatezza.* Se $lim_(n -> oo) a_n = ell in RR$, allora $a_n$ è necessariamente limitata.

=== Definizione e carattere di una serie numerica

Data una successione reale $a_n$, si chiama *serie numerica* la somma formale dei suoi infiniti termini, scritta in forma compatta con il simbolo di sommatoria:

$ sum_(n = 1)^oo a_n = a_1 + a_2 + a_3 + a_4 + dots $

Il termine $a_n$ è detto *termine generale* della serie. L'indice iniziale può essere $n = 0$, $n = 1$ o un altro intero secondo l'espressione di $a_n$:

$ sum_(n = 1)^oo 1 / n = 1 + 1 / 2 + 1 / 3 + 1 / 4 + dots, quad sum_(n = 0)^oo 1 / 2^n = 1 + 1 / 2 + 1 / 4 + 1 / 8 + dots $
$ sum_(n = 1)^oo (-1)^n / n = -1 + 1 / 2 - 1 / 3 + 1 / 4 - dots $

Nell'ultimo esempio il fattore $(-1)^n$ vale $+1$ per $n$ pari e $-1$ per $n$ dispari, alternando i segni dei termini.

==== Successione delle somme ridotte

Per attribuire significato operativo alla somma di infiniti addendi, si costruisce la successione delle *somme ridotte* (o *somme parziali*):

$ S_1 = a_1, quad S_2 = a_1 + a_2, quad S_3 = a_1 + a_2 + a_3, quad dots, quad S_N = sum_(n = 1)^N a_n $

Poiché $S_n$ è una successione reale, il comportamento della serie è governato dal limite $lim_(n -> oo) S_n$, che definisce il *carattere* della serie:

- *Convergente:* se $lim_(n -> oo) S_n = S in RR$, la serie *converge a $S$* e $S$ è la *somma della serie*.
- *Divergente:* se $lim_(n -> oo) S_n = +oo$ (oppure $-oo$), la serie *diverge positivamente* (o *negativamente*).
- *Oscillante:* se $lim_(n -> oo) S_n$ non esiste, la serie si dice *oscillante* (o *indeterminata*).

*Esempio di serie oscillante.* Per la serie $sum_(n = 0)^oo (-1)^n = 1 - 1 + 1 - 1 + dots$, le ridotte valgono $S_0 = 1$, $S_1 = 0$, $S_2 = 1$, $S_3 = 0$, ovvero:
$ S_n = cases(1 & "se" n "è pari", 0 & "se" n "è dispari") $
Il limite $lim_(n -> oo) S_n$ non esiste: la serie è *oscillante* e non è possibile assegnare alcun valore numerico a $1 - 1 + 1 - 1 + dots$.

*Interpretazione geometrica della serie $sum_(n = 0)^oo 1 / 2^n$.* Affiancando un primo foglio quadrato di area $1$ a un secondo foglio di area $1$ suddiviso successivamente a metà ($1 / 2$, poi $1 / 4$, $1 / 8$, $1 / 16$, $dots$), la somma di tutte le parti ricompone esattamente l'area complessiva dei due fogli, pari a $2$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (center + horizon, center + horizon),
  [
    #img-flag("appunti_an2-c8-p1-02", pagina: 10, src: "page_9_image_6.jpg", kind: "diagram", desc: "Primo foglio quadrato di area 1 nell'interpretazione geometrica della serie sum_(n = 0)^oo 1 / 2^n: rappresenta l'intero iniziale che, affiancato al secondo foglio suddiviso, ricompone l'area complessiva pari a 2.")
  ],
  [
    #img-flag("appunti_an2-c8-p1-03", pagina: 10, src: "page_9_image_7.jpg", kind: "diagram", desc: "Secondo foglio quadrato di area 1 nell'interpretazione geometrica della serie sum_(n = 0)^oo 1 / 2^n, suddiviso successivamente a metà in regioni etichettate con le rispettive aree 1/2, 1/4, 1/8, 1/16 e parti successive che convergono a ricoprire l'intero foglio.")
  ],
)

=== La serie geometrica

Fissato un numero reale $q in RR$ (con $q != 0$ e $q != 1$ nei casi non banali), detto *ragione*, si chiama *serie geometrica di ragione $q$* la serie:

$ sum_(n = 0)^oo q^n = 1 + q + q^2 + q^3 + dots $

Per calcolarne le somme ridotte nel caso $q != 1$, si moltiplica $S_n = 1 + q + q^2 + dots + q^n$ per $q$ e si sottrae membro a membro:

$ q S_n = q + q^2 + dots + q^n + q^(n + 1) $
$ S_n - q S_n = 1 - q^(n + 1) ==> (1 - q) S_n = 1 - q^(n + 1) ==> S_n = (1 - q^(n + 1)) / (1 - q) $

Tutti i termini intermedi si elidono a coppie. Ricordando il comportamento asintotico della successione esponenziale $q^(n + 1)$:

$ lim_(n -> oo) q^(n + 1) = cases(0 & "se" abs(q) < 1, +oo & "se" q > 1, "non esiste" & "se" q < -1) $

si ricava subito $lim_(n -> oo) S_n$ per $q != plus.minus 1$. Completando l'analisi con $q = 1$ (somma di infiniti $1$, quindi $S_n = n + 1 -> +oo$) e $q = -1$ (serie oscillante $sum (-1)^n$), si ottiene il carattere completo della serie geometrica:

$ sum_(n = 0)^oo q^n = cases("converge a" 1 / (1 - q) & "se" abs(q) < 1, "diverge a" +oo & "se" q >= 1, "oscilla" & "se" q <= -1) $

*Verifica su $q = 1 / 2$.* Poiché $abs(1 / 2) < 1$, la formula generale conferma il risultato geometrico:
$ sum_(n = 0)^oo 1 / 2^n = sum_(n = 0)^oo (1 / 2)^n = 1 / (1 - 1 / 2) = 2 $

=== Condizione necessaria di convergenza

Affinché una somma infinita produca un valore finito, i suoi addendi devono annullarsi al limite.

*Teorema (Condizione necessaria).* Se la serie $sum_(n = 0)^oo a_n$ #ipotesi[converge], allora $lim_(n -> oo) a_n = 0$. (Inoltre la geometrica $sum_(n=0)^oo q^n$ converge a $1/(1-q)$ #ipotesi[se e solo se $abs(q) < 1$]).

*Dimostrazione.* Dalla definizione di somma parziale $S_n = a_0 + a_1 + dots + a_(n - 1) + a_n = S_(n - 1) + a_n$ segue $a_n = S_n - S_(n - 1)$. Poiché la serie converge a una somma finita $S in RR$, anche la successione traslata $S_(n - 1)$ tende allo stesso limite $S$:

$ lim_(n -> oo) a_n = lim_(n -> oo) (S_n - S_(n - 1)) = lim_(n -> oo) S_n - lim_(n -> oo) S_(n - 1) = S - S = 0 $

*Attenzione: la condizione è solo necessaria.* Il fatto che $a_n -> 0$ non garantisce la convergenza della serie. Si consideri ad esempio:

$ sum_(n = 1)^oo log(1 + 1 / n) $

Il termine generale soddisfa $a_n = log(1 + 1 / n) -> log 1 = 0$ per $n -> oo$. Calcolando la ridotta $N$-esima tramite le proprietà dei logaritmi, la somma diventa *telescopica*:

$ S_N = sum_(n = 1)^N log((n + 1) / n) = sum_(n = 1)^N (log(n + 1) - log n) $
$ S_N = (log 2 - log 1) + (log 3 - log 2) + dots + (log(N + 1) - log N) = log(N + 1) $

Passando al limite per $N -> oo$ si trova $lim_(N -> oo) S_N = lim_(N -> oo) log(N + 1) = +oo$: la serie *diverge a $+oo$* pur avendo termine generale infinitesimo.

#nota-attenzione(titolo: "Solo necessaria — Non invertire il teorema!")[
  Se $lim_(n->oo) a_n != 0$ (o non esiste), la serie *non converge* subito. Ma se $a_n -> 0$, *non puoi ancora dire nulla*: sia $sum 1/n$ sia $sum log(1 + 1/n)$ hanno $a_n -> 0$ eppure divergono!
]

=== Il problema generale delle serie

Lo studio di una serie consiste quasi sempre nello *stabilirne il carattere* (convergente, divergente o oscillante), non nel calcolarne la somma esatta, operazione possibile solo in casi particolari come la serie geometrica o le serie telescopiche.

*Invarianza rispetto ai termini iniziali.* Il carattere di una serie non dipende da un numero finito di termini. Per ogni indice $k >= 1$, le serie $sum_(n = 1)^oo a_n$ e $sum_(n = k)^oo a_n$ hanno lo stesso carattere: modificare o sopprimere i primi termini cambia eventualmente il valore della somma, mai la convergenza.

*Limite dell'approccio diretto.* La definizione richiede di valutare $lim_(n -> oo) S_n$, ma per la quasi totalità delle serie non esiste un'espressione chiusa per $S_n$. Ad esempio, nella serie:

$ sum_(n = 1)^oo 2^n / (n + 4) = 2 / 5 + 2 / 3 + 8 / 7 + 2 + 32 / 9 + dots $

le somme ridotte non si semplificano in una formula compatta. Per stabilire il carattere di serie di questo tipo occorrono criteri indiretti applicati direttamente al termine generale $a_n$.

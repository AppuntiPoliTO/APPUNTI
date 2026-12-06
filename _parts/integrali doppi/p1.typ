#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

= Integrali doppi

Il calcolo integrale in più variabili estende l'integrale definito di Analisi 1 a domini multidimensionali. Il primo strumento è l'*integrale doppio*, definito per funzioni reali di due variabili su regioni piane limitate.

== Costruzione, proprietà e formule di riduzione

=== Significato geometrico e fisico

Sia $D subset.eq RR^2$ un insieme #ipotesi[chiuso, limitato] (contenuto in un cerchio di raggio finito) e di #ipotesi[area positiva], e sia $f: D -> RR$ una funzione di due variabili. Il grafico di $f$ è una superficie nello spazio $RR^3$ sospesa sopra la regione $D$ del piano $x y$.

*Volume sotteso (interpretazione geometrica).* Se $f(x, y) >= 0$ su $D$, l'integrale doppio definisce il *volume* del solido compreso tra il dominio di base $D$ e la superficie grafico di $f$.

*Grandezza globale da densità (interpretazione fisica).* Se $f(x, y)$ è la *densità superficiale* di massa (o di carica) di una lamina $D$ non omogenea, l'integrale doppio restituisce la massa (o carica) totale $M = integral_D f dif x dif y$.

#nota-esame(titolo: "Nota d'esame — Baricentro di una lamina")[
  Per una lamina omogenea ($f equiv 1$), la massa coincide con $"area"(D) = integral_D dif x dif y$ e le coordinate del *baricentro* $(x_G, y_G)$ (presente nei temi d'esame 2018 e 2020) sono:
  $ x_G = 1 / ("area"(D)) integral_D x dif x dif y, quad y_G = 1 / ("area"(D)) integral_D y dif x dif y $
]

=== Costruzione dell'integrale doppio

Per funzioni continue, tutte le costruzioni dell'integrale definito conducono allo stesso valore. Il procedimento in dimensione $2$ replica esattamente quello noto su intervalli reali.

==== Richiamo: integrale definito in una variabile

Sia $f: [a, b] -> RR$ continua. La costruzione di Riemann procede in quattro passi:
1. Si suddivide $[a, b]$ in $n$ sottointervalli uguali di ampiezza $delta_n = (b - a) / n$.
2. In ciascun sottointervallo si sceglie un punto arbitrario $x_k$: il prodotto $f(x_k) delta_n$ rappresenta l'area del rettangolo di base $delta_n$ e altezza $f(x_k)$.
3. La somma $sum_(k=1)^n f(x_k) delta_n$ approssima l'area sotto il grafico tramite una scalinata di rettangoli.
4. Passando al limite per $n -> oo$ ($delta_n -> 0$), la continuità di $f$ garantisce l'esistenza finita del limite:
$ integral_a^b f(x) dif x = lim_(n -> oo) sum_(k=1)^n f(x_k) delta_n $

==== Costruzione in due variabili

Siano $D subset.eq RR^2$ chiuso, limitato, di area positiva e $f: D -> RR$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *1. Griglia di quadratini.* Si copre $D$ con un reticolo di rette verticali e orizzontali spaziate di $delta_n$. Ogni quadratino $Q_(i j)$ individuato dagli indici $(i, j)$ ha lato $delta_n$ e area pari a:

    $ "area"(Q_(i j)) = delta_n^2 $
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c3-p1-03.typ") /* figura appunti_an2-c3-p1-03, pagina 3: Dominio piano D (nel piano xy) ricoperto da un reticolo di rette verticali (indice i) e or */
  ],
)

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *2. Parallelepipedo elementare.* In ogni quadratino $Q_(i j)$ si sceglie un punto arbitrario $(x_i, y_j)$. La quantità $f(x_i, y_j) delta_n^2$ rappresenta il volume del parallelepipedo retto di base $Q_(i j)$ e altezza $f(x_i, y_j)$ fino al grafico di $f$.
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c3-p1-04.typ") /* figura appunti_an2-c3-p1-04, pagina 3: Grafico 3D (assi x, y, z): parallelepipedo retto elementare di base Q_(ij) (lato delta_n)  */
  ],
)

#v(0.8em)

*3. Somma e raffinamento.* Sommando su tutti i quadratini $Q_(i j)$ che coprono $D$ si ottiene la somma di Riemann bidimensionale:

$ sum_(i, j) f(x_i, y_j) delta_n^2 $

Essa approssima il volume del solido sotto il grafico di $f$ con precisione crescente al diminuire del passo $delta_n$.

#v(0.8em)

*4. Passaggio al limite (definizione).* Per $n -> oo$ il passo $delta_n$ tende a $0$ mentre il numero di termini nella somma cresce all'infinito. Un teorema fondamentale assicura che, se $f$ è *continua* su $D$, il limite esiste finito e non dipende dalla scelta dei punti $(x_i, y_j)$:

$ integral_D f(x, y) dif x dif y = lim_(n -> oo) sum_(i, j) f(x_i, y_j) delta_n^2 $

*Convenzione notazionale.* Si adotta un solo segno di integrale, $integral_D f(x, y) dif x dif y$, poiché la dimensione dell'integrale è già specificata da $D subset.eq RR^2$ e dai due differenziali $dif x dif y$ (la scrittura con due o più segni $integral.double_D$ diventa scomoda da dimensione $3$ in su). Si evita inoltre la notazione $integral_D f(x, y) dif A$ per non creare ambiguità quando compaiono più variabili rispetto a quelle di integrazione.

=== Proprietà dell'integrale doppio

Le proprietà dell'integrale doppio ricalcano quelle dell'integrale in una variabile. Siano $f, g: D -> RR$ funzioni continue sul dominio $D$.

- *Linearità.* Per ogni $alpha, beta in RR$, l'integrale della combinazione lineare coincide con la combinazione lineare degli integrali:
  $ integral_D (alpha f + beta g) dif x dif y = alpha integral_D f dif x dif y + beta integral_D g dif x dif y $
  In particolare, le costanti moltiplicative escono dal segno di integrale e l'integrale della somma è la somma degli integrali.

#v(0.8em)

- *Additività rispetto al dominio.* Se $D = D_1 union D_2$ e #ipotesi[l'intersezione $D_1 inter D_2$ ha area nulla] (cioè i sottodomini si toccano al più lungo curve o punti, senza sovrapposizioni interne), allora:
  $ integral_D f dif x dif y = integral_(D_1) f dif x dif y + integral_(D_2) f dif x dif y $
  Se invece $D_1 inter D_2$ avesse area positiva, la regione comune verrebbe contata due volte. Questa proprietà consente di spezzare domini complessi in parti più semplici.

#v(0.8em)

- *Monotonia e valore assoluto.* Se $f(x, y) >= 0$ su tutto $D$, allora $integral_D f dif x dif y >= 0$. Ne seguono due disuguaglianze immediate:
  $ f <= g " su " D => integral_D f dif x dif y <= integral_D g dif x dif y, quad abs(integral_D f dif x dif y) <= integral_D abs(f) dif x dif y $
  La prima riflette l'ordinamento dei volumi sottesi; la seconda esprime il fatto che i contributi di segno opposto possono compensarsi prima del modulo, ma si sommano sempre positivamente integrando $|f|$ (come in 1D: $|integral_0^(2 pi) sin x dif x| = 0 < integral_0^(2 pi) |sin x| dif x$).

#v(0.8em)

- *Area del dominio.* Integrando la funzione costante $f(x, y) = 1$ su tutto $D$ si ottiene il volume di un cilindro di base $D$ e altezza unitaria, il cui valore numerico coincide con l'area di $D$:
  $ integral_D dif x dif y = "area"(D) $
  È l'analogo bidimensionale di $integral_a^b dif x = b - a = "lunghezza"([a, b])$.

=== Calcolo degli integrali doppi: formule di riduzione

Il calcolo esplicito di un integrale doppio poggia su due principi generali:
1. ogni integrale doppio si riduce a *due integrali semplici* (in una sola variabile);
2. l'ordine e la forma della riduzione dipendono dalla *geometria del dominio* $D$.

Negli esercizi le funzioni integrande sono generalmente elementari; la difficoltà principale risiede nella descrizione analitica corretta di $D$.

==== Domini verticalmente convessi e integrazione per verticali

Un insieme $D subset.eq RR^2$ si dice *verticalmente convesso* se è la regione di piano compresa tra i grafici di due funzioni di $x$, dette *bordo inferiore* $alpha(x)$ e *bordo superiore* $beta(x)$, al variare di $x$ nell'intervallo $[a, b]$ (proiezione di $D$ sull'asse $x$):

$ D = {(x, y) in RR^2 | a <= x <= b, quad alpha(x) <= y <= beta(x)} $

Equivalentemente, ogni retta verticale interseca $D$ in un unico segmento.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    Il caso più semplice è il rettangolo $[a, b] times [c, d]$, dove $alpha(x) = c$ e $beta(x) = d$ sono costanti. Al contrario, non sono verticalmente convessi i domini in cui una retta verticale entra ed esce più volte dalla regione, come una figura a mezzaluna con rientranze o un dominio forato (corona circolare).
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c3-p1-09.typ") /* figura appunti_an2-c3-p1-09, pagina 8: Controesempi di domini D nel piano xy non verticalmente convessi: una regione a mezzaluna  */
  ],
)

#v(0.8em)

*Formula di riduzione (integrazione per verticali).* Siano $D = {(x, y) in RR^2 | a <= x <= b, alpha(x) <= y <= beta(x)}$ #ipotesi[verticalmente convesso] e $f: D -> RR$ #ipotesi[continua]. Allora:

$ integral_D f(x, y) dif x dif y = integral_a^b (integral_(alpha(x))^(beta(x)) f(x, y) dif y) dif x $

Nell'*integrale interno* si integra nella variabile $y$ trattando $x$ come una costante (come nelle derivate parziali): trovata una primitiva $F(x, y)$ rispetto a $y$, si calcola $[F(x, y)]_(alpha(x))^(beta(x)) = F(x, beta(x)) - F(x, alpha(x))$. Il risultato dipende esclusivamente da $x$ e viene infine integrato sull'intervallo $[a, b]$.

==== Domini orizzontalmente convessi e integrazione per orizzontali

Scambiando il ruolo di $x$ e $y$, un insieme $D subset.eq RR^2$ si dice *orizzontalmente convesso* se è compreso tra i grafici di due funzioni di $y$, dette *bordo sinistro* $gamma(y)$ e *bordo destro* $delta(y)$, per $y$ nella proiezione $[c, d]$ di $D$ sull'asse $y$:

$ D = {(x, y) in RR^2 | c <= y <= d, quad gamma(y) <= x <= delta(y)} $

#v(0.8em)

*Formula di riduzione (integrazione per orizzontali).* Se $D$ è orizzontalmente convesso e $f: D -> RR$ è continua:

$ integral_D f(x, y) dif x dif y = integral_c^d (integral_(gamma(y))^(delta(y)) f(x, y) dif x) dif y $

Si integra prima rispetto a $x$ mantenendo $y$ fissata, ottenendo una funzione della sola $y$ che si integra poi su $[c, d]$. Domini come dischi o triangoli sono sia verticalmente sia orizzontalmente convessi: in tali casi si sceglie la formula che rende più semplici le primitive o gli estremi di integrazione.

==== Scomposizione di domini non convessi

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    Se $D$ non è né verticalmente né orizzontalmente convesso (come una corona circolare), nessuna delle due formule si applica direttamente. Si suddivide allora $D$ in sottodomini $D_1, D_2, dots$ a intersezione di area nulla, ciascuno convesso in una delle due direzioni, e si applica l'additività:

    $ integral_D f dif x dif y = integral_(D_1) f dif x dif y + integral_(D_2) f dif x dif y $

    Un taglio orizzontale genera sottodomini verticalmente convessi; un taglio verticale genera sottodomini orizzontalmente convessi.
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c3-p1-11.typ") /* figura appunti_an2-c3-p1-11, pagina 11: Scomposizione di una corona circolare D nel piano xy mediante un taglio orizzontale in due */
  ],
)

=== Esempio svolto

Si calcoli $integral_D x^2 y dif x dif y$, dove $D$ è il triangolo di vertici $(0, 0)$, $(1, 0)$ e $(0, 1)$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *1. Disegno e scelta del metodo.* Rappresentato $D$ nel piano $x y$, si osserva che il triangolo è sia verticalmente sia orizzontalmente convesso. Scegliendo l'integrazione per verticali, la proiezione sull'asse $x$ è $[a, b] = [0, 1]$.

    *2. Descrizione del dominio.* Il bordo inferiore giace sull'asse $x$, ossia $alpha(x) = 0$; il bordo superiore è la retta passante per $(1, 0)$ e $(0, 1)$, cioè $beta(x) = 1 - x$. Pertanto:

    $ D = {(x, y) in RR^2 | 0 <= x <= 1, quad 0 <= y <= 1 - x} $
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c3-p1-12.typ") /* figura appunti_an2-c3-p1-12, pagina 12: Dominio triangolare D nel piano xy (assi x, y) di vertici (0, 0), (1, 0) e (0, 1), con pro */
  ],
)

#v(0.8em)

*3. Calcolo dei due integrali semplici.* Applicando la formula di riduzione per verticali e integrando prima in $y$ (con $x^2$ trattata da costante):

$ integral_D x^2 y dif x dif y &= integral_0^1 (integral_0^(1 - x) x^2 y dif y) dif x = integral_0^1 [1/2 x^2 y^2]_0^(1 - x) dif x \
&= 1/2 integral_0^1 x^2 (1 - x)^2 dif x = 1/2 integral_0^1 (x^2 - 2 x^3 + x^4) dif x \
&= 1/2 [x^3 / 3 - (2 x^4) / 4 + x^5 / 5]_0^1 = 1/2 (1/3 - 1/2 + 1/5) = 1/2 dot (10 - 15 + 6) / 30 = 1/60 $

#nota-attenzione(titolo: "Nota di verifica — Confronto con la lezione")[
  Nella trascrizione di lezione viene omesso l'esponente di $x^2$ nella sostituzione di $y = 1 - x$ (integrando $1/2 x(1 - x)^2 -> 1/24$); con il termine esatto $x^2(1 - x)^2$ il risultato corretto è $1/60$ (verificabile integrando per orizzontali: $integral_0^1 (integral_0^(1 - y) x^2 y dif x) dif y$).
]

#ponte[La scelta tra verticali e orizzontali si trasforma negli integrali tripli (Cap. 4) nell'alternativa tra *fili* e *strati*, mentre per i domini curvi interviene il cambio di variabili polare.]

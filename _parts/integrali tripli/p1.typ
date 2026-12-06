#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

= Integrali tripli

L'integrale triplo estende l'integrale definito a domini tridimensionali, replicando costruzione e proprietà dell'integrale doppio con una variabile aggiuntiva. La novità principale risiede nelle tecniche di calcolo, più articolate rispetto al piano e basate sulla padronanza degli integrali doppi.

== Costruzione, proprietà e integrazione per fili e strati

=== Significato geometrico e fisico

Siano $Omega subset.eq RR^3$ un insieme #ipotesi[chiuso, limitato e di volume positivo] (un solido) e $f: Omega -> RR$ una funzione di tre variabili $(x, y, z)$. Poiché il grafico di $f$ giace in $RR^4$, l'interpretazione geometrica come volume sotteso non è visualizzabile. Conviene quindi pensare $f$ come una *densità volumetrica* (di massa o carica): l'integrale triplo ricostruisce la *quantità totale* contenuta in $Omega$.

=== Costruzione dell'integrale triplo

Come in dimensione $2$, per funzioni continue tutte le costruzioni dell'integrale definito convergono allo stesso valore.

*1. Griglia di cubetti.* Si suddivide $Omega$ mediante piani paralleli ai piani coordinati $x y$, $y z$ e $x z$ in cubetti elementari di lato $delta_n$ e volume $delta_n^3$.

*2. Somma di Riemann.* In ogni cubetto si sceglie un punto arbitrario $(x_i, y_j, z_k)$ e si forma la somma:
$ sum_(i, j, k) f(x_i, y_j, z_k) delta_n^3 $
Se $f$ è una densità di massa continua, varia poco su un cubetto piccolo: ogni termine stima la massa del cubetto e la somma approssima la massa totale.

*3. Passaggio al limite (definizione).* Per $n -> oo$ il lato $delta_n -> 0$ mentre il numero di cubetti cresce all'infinito. Se $f$ è *continua* su $Omega$, il limite esiste finito e non dipende dalla scelta dei punti $(x_i, y_j, z_k)$:

$ integral_Omega f(x, y, z) dif x dif y dif z = lim_(n -> oo) sum_(i, j, k) f(x_i, y_j, z_k) delta_n^3 $

*Convenzione notazionale.* Si adotta un solo segno di integrale con i tre differenziali $dif x dif y dif z$, evitando sia i tre segni affiancati sia la scrittura compatta $integral_Omega f dif V$ (ambigua quando compaiono più parametri). Se $f$ è la densità volumetrica di una grandezza $Q$, l'integrale fornisce la quantità totale di $Q$ in $Omega$.

=== Proprietà dell'integrale triplo

Per funzioni $f, g: Omega -> RR$ continue valgono le proprietà note dagli integrali doppi:

- *Linearità.* Per ogni $alpha, beta in RR$, $integral_Omega (alpha f + beta g) dif x dif y dif z = alpha integral_Omega f dif x dif y dif z + beta integral_Omega g dif x dif y dif z$.

- *Monotonia.* Se $f(x, y, z) >= 0$ su tutto $Omega$, allora $integral_Omega f dif x dif y dif z >= 0$ (e se $f <= g$ su $Omega$, vale la stessa disuguaglianza tra gli integrali).

- *Additività rispetto al dominio.* Se $Omega = Omega_1 union Omega_2$ e #ipotesi[l'intersezione $Omega_1 inter Omega_2$ ha volume nullo] (i due sottodomini si toccano al più lungo una superficie o una curva), allora:
  $ integral_Omega f dif x dif y dif z = integral_(Omega_1) f dif x dif y dif z + integral_(Omega_2) f dif x dif y dif z $

- *Volume del dominio.* Integrando la funzione costante $f(x, y, z) = 1$ (densità unitaria) si ottiene il volume di $Omega$:
  $ integral_Omega dif x dif y dif z = "vol"(Omega) $
  Si completa così la scala dimensionale con l'integrale in 1D ($integral_a^b dif x = "lungh"([a, b])$) e in 2D ($integral_D dif x dif y = "area"(D)$).

=== Calcolo degli integrali tripli

Siano $Omega subset.eq RR^3$ chiuso, limitato, di volume positivo e $f: Omega -> RR$ continua. Il calcolo si fonda su due principi:
1. ogni integrale triplo si riduce a *un integrale doppio e uno semplice*, quindi a *tre integrali semplici*;
2. il modo in cui avviene la riduzione dipende dalla *geometria di $Omega$*.

Mentre nel piano l'integrazione per verticali e quella per orizzontali sono equivalenti, in $RR^3$ esistono due strategie strutturalmente diverse: l'*integrazione per fili* e l'*integrazione per strati* (ciascuna declinabile lungo i tre assi, per sei varianti possibili).

==== Domini convessi in $z$ e integrazione per fili

Un insieme $Omega subset.eq RR^3$ si dice *convesso in $z$* se è costituito dai punti compresi tra i grafici di due funzioni delle sole $(x, y)$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    Ogni dominio convesso in $z$ si descrive analiticamente come:
    $ Omega = {(x, y, z) in RR^3 | (x, y) in D, quad alpha(x, y) <= z <= beta(x, y)} $
    dove $D subset.eq RR^2$ è la *proiezione* di $Omega$ sul piano $x y$ (dominio di $alpha$ e $beta$), il grafico di $alpha$ è il *bordo inferiore* e quello di $beta$ è il *bordo superiore*.
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c4-p1-04.typ") /* figura appunti_an2-c4-p1-04, pagina 4: Terna cartesiana (x, y, z) con il dominio Omega convesso in z compreso tra il bordo inferi */
  ],
)

#v(0.8em)

*Esempio di descrizione.* Si consideri $Omega = {(x, y, z) in RR^3 | x^2 + y^2 <= 1, \; 0 <= z <= 1 + x^2 + y^2}$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    La disequazione $x^2 + y^2 <= 1$ identifica sul piano $x y$ il cerchio unitario $D$. Il bordo inferiore è la funzione nulla $alpha(x, y) = 0$, mentre il bordo superiore è il paraboloide $beta(x, y) = 1 + x^2 + y^2$ con vertice in $(0, 0, 1)$: $Omega$ è il solido compreso sotto il paraboloide e sopra il disco $D$.
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c4-p1-05.typ") /* figura appunti_an2-c4-p1-05, pagina 5: Terna (x, y, z) con il solido Omega delimitato inferiormente dal disco unitario D (x^2 + y */
  ],
)

#v(0.8em)

*Visualizzazione tramite sezione (solidi di rotazione).* Quando la definizione di $Omega$ dipende soltanto da $x^2 + y^2$ (funzioni *radiali*), $Omega$ è un *solido di rotazione* attorno all'asse $z$. Per visualizzarlo in due dimensioni si seziona $Omega$ con il piano $y z$ ponendo $x = 0$:

$ y^2 <= 1 <==> -1 <= y <= 1, quad 0 <= z <= 1 + y^2 $

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    La sezione piana nel piano $y z$ è delimitata dall'asse $y$ ($z = 0$), dalle rette verticali $y = plus.minus 1$ e dalla parabola $z = 1 + y^2$. Ruotando questa figura piana attorno all'asse $z$ si ricostruisce subito il solido $Omega$ senza dover tracciare superfici direttamente in $RR^3$. (Resta comunque essenziale conoscere le superfici quadratiche elementari.)
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c4-p1-06.typ") /* figura appunti_an2-c4-p1-06, pagina 6: Sezione piana nel piano yz (x = 0) delimitata dall'asse y (z = 0), dalle rette verticali y */
  ],
)

#v(0.8em)

*Formula di riduzione (integrazione per fili paralleli all'asse $z$).* Se $Omega$ è #ipotesi[convesso in $z$] e $f: Omega -> RR$ è #ipotesi[continua]:

$ integral_Omega f(x, y, z) dif x dif y dif z = integral_D (integral_(alpha(x, y))^(beta(x, y)) f(x, y, z) dif z) dif x dif y $

Nell'*integrale interno* si integra nella sola $z$ trattando $(x, y)$ come costanti; valutando la primitiva tra $alpha(x, y)$ e $beta(x, y)$ si ottiene una funzione delle sole $(x, y)$, da integrare infine su $D$ con i metodi per gli integrali doppi.

*Variante: domini convessi in $y$ (o in $x$).* Se $Omega$ è compreso tra due funzioni di $(x, z)$ sopra la proiezione $D$ sul piano $x z$:
$ Omega = {(x, y, z) in RR^3 | (x, z) in D, quad alpha(x, z) <= y <= beta(x, z)} $
si integra prima lungo $y$ e poi nel piano $x z$:
$ integral_Omega f(x, y, z) dif x dif y dif z = integral_D (integral_(alpha(x, z))^(beta(x, z)) f(x, y, z) dif y) dif x dif z $
In modo analogo si tratta la convessità rispetto a $x$ proiettando sul piano $y z$.

==== Domini non convessi e integrazione per strati

Se un solido presenta rientranze (come un profilo a ferro di cavallo) o cavità interne (come una corona sferica), una retta verticale incontra il bordo più volte: $Omega$ non è convesso in $z$ e non può essere racchiuso tra due soli grafici.

Si procede allora affettando $Omega$ con piani orizzontali. Sia $[c, d]$ la proiezione di $Omega$ sull'asse $z$; per ogni quota $z in [c, d]$, si indica con $D_z subset.eq RR^2$ la proiezione sul piano $x y$ della sezione di $Omega$ a quota $z$ (insieme variabile con $z$ e vuoto fuori da $[c, d]$).

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    Il solido si scrive per quote nella forma:
    $ Omega = {(x, y, z) in RR^3 | z in [c, d], quad (x, y) in D_z} $
    *Formula di riduzione (integrazione per strati).* Per $f: Omega -> RR$ continua vale:
    $ integral_Omega f(x, y, z) dif x dif y dif z = integral_c^d (integral_(D_z) f(x, y, z) dif x dif y) dif z $
    Si calcola prima l'integrale doppio su $D_z$ (a $z$ fissata) e poi l'integrale semplice in $z$ su $[c, d]$.
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c4-p1-09.typ") /* figura appunti_an2-c4-p1-09, pagina 8: Terna (x, y, z) per l'integrazione per strati: solido Omega compreso tra le quote z = c e  */
  ],
)

*Varianti lungo altri assi.* Se il dominio è disposto lungo l'asse $y$ (o $x$), si può affettare con piani ortogonali a quell'asse: si integra internamente sulla sezione $D_y$ nel piano $x z$ e esternamente rispetto a $y in [c, d]$.

=== Esempio svolto: confronto tra fili e strati

Si calcoli $integral_Omega z^2 dif x dif y dif z$, dove $Omega$ è la sfera piena di raggio unitario:

$ Omega = {(x, y, z) in RR^3 | x^2 + y^2 + z^2 <= 1} $

==== Metodo 1: integrazione per fili

*1. Descrizione convessa in $z$.* La proiezione di $Omega$ sul piano $x y$ è il cerchio unitario $D = {(x, y) in RR^2 | x^2 + y^2 <= 1}$. Dall'equazione della superficie $x^2 + y^2 + z^2 = 1$ si ricava $z = plus.minus sqrt(1 - x^2 - y^2)$: il bordo inferiore è l'emisfero sud $alpha(x, y) = -sqrt(1 - x^2 - y^2)$ e quello superiore l'emisfero nord $beta(x, y) = sqrt(1 - x^2 - y^2)$:

$ Omega = {(x, y, z) in RR^3 | x^2 + y^2 <= 1, quad -sqrt(1 - x^2 - y^2) <= z <= sqrt(1 - x^2 - y^2)} $

*2. Riduzione e calcolo.* Integrando prima in $z$ e passando poi in coordinate polari su $D$ ($0 <= rho <= 1$, $0 <= theta <= 2 pi$, jacobiano $rho$):

$ integral_Omega z^2 dif x dif y dif z &= integral_D (integral_(-sqrt(1 - x^2 - y^2))^(sqrt(1 - x^2 - y^2)) z^2 dif z) dif x dif y = integral_D [1/3 z^3]_(-sqrt(1 - x^2 - y^2))^(sqrt(1 - x^2 - y^2)) dif x dif y \
&= integral_D 2/3 (1 - x^2 - y^2)^(3/2) dif x dif y = integral_0^(2 pi) integral_0^1 2/3 (1 - rho^2)^(3/2) rho dif rho dif theta \
&= 2 pi dot 2/3 [-1/5 (1 - rho^2)^(5/2)]_0^1 = (4 pi) / 15 $

==== Metodo 2: integrazione per strati

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *1. Descrizione delle sezioni.* La proiezione di $Omega$ sull'asse $z$ è $[c, d] = [-1, 1]$. Fissata la quota $z in [-1, 1]$, la condizione $x^2 + y^2 <= 1 - z^2$ definisce la sezione $D_z$: un cerchio di raggio $sqrt(1 - z^2)$ (per $z = 1/2$ è il disco $x^2 + y^2 <= 3/4$; ai poli $z = plus.minus 1$ degenera nell'origine, all'equatore $z = 0$ è il cerchio unitario).
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c4-p1-12.typ") /* figura appunti_an2-c4-p1-12, pagina 11: Terna (x, y, z) con la sfera unitaria Omega (x^2 + y^2 + z^2 <= 1) descritta per strati su */
  ],
)

#v(0.8em)

*2. Riduzione e calcolo.* Nell'integrale interno $z$ è fissata, quindi $z^2$ esce dall'integrale doppio; l'integrale di $1$ su $D_z$ coincide con l'area del cerchio di raggio $sqrt(1 - z^2)$, pari a $pi (1 - z^2)$:

$ integral_Omega z^2 dif x dif y dif z &= integral_(-1)^1 (integral_(D_z) z^2 dif x dif y) dif z = integral_(-1)^1 z^2 (integral_(D_z) dif x dif y) dif z \
&= integral_(-1)^1 z^2 dot pi (1 - z^2) dif z = pi integral_(-1)^1 (z^2 - z^4) dif z \
&= pi [z^3 / 3 - z^5 / 5]_(-1)^1 = pi dot 2 (1/3 - 1/5) = (4 pi) / 15 $

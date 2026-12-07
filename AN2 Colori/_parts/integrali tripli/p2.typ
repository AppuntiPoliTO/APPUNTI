#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Cambio di variabili: coordinate cilindriche e sferiche

=== Cambio di variabili negli integrali tripli

Quando la geometria del dominio $Omega$ rende scomode le riduzioni cartesiane per fili o per strati, il cambio di variabili introduce tre nuove coordinate $(u, v, w)$ per trasformare $Omega$ in un insieme $Omega'$ più semplice. La struttura teorica estende direttamente al caso tridimensionale quanto visto per gli integrali doppi.

==== Formula generale e ipotesi sul cambio di coordinate

Si esprimono le coordinate cartesiane $(x, y, z)$ in funzione di $(u, v, w)$ tramite un campo vettoriale $Phi: RR^3_(u v w) -> RR^3_(x y z)$:

$ cases(x = x(u, v, w), y = y(u, v, w), z = z(u, v, w)) quad <==> quad (x, y, z) = Phi(u, v, w) $

*Ipotesi di ammissibilità.* La mappa $Phi: Omega' -> Omega$ definisce un cambio di coordinate valido se verifica tre condizioni:
- #ipotesi[Biettività:] corrispondenza biunivoca tra $Omega'$ e $Omega$.
- #ipotesi[Regolarità $C^1$:] le tre componenti di $Phi$ ammettono derivate parziali prime continue.
- #ipotesi[Jacobiano non nullo:] $det J Phi(u, v, w) != 0$ su $Omega'$, salvo al più insiemi di volume nullo (che non influenzano l'integrale).

La *matrice jacobiana* $J Phi(u, v, w)$ raccoglie lungo le righe i gradienti delle tre componenti $x$, $y$ e $z$ rispetto a $(u, v, w)$:

$ J Phi(u, v, w) = mat((partial x) / (partial u), (partial x) / (partial v), (partial x) / (partial w); (partial y) / (partial u), (partial y) / (partial v), (partial y) / (partial w); (partial z) / (partial u), (partial z) / (partial v), (partial z) / (partial w)) $

*Formula di cambiamento di variabili.* Siano $Omega subset.eq RR^3$ un dominio integrabile, $f: Omega -> RR$ continua e $Phi: Omega' -> Omega$ un cambio di coordinate ammissibile. Vale allora:

$ integral_Omega f(x, y, z) dif x dif y dif z = integral_(Omega') f(Phi(u, v, w)) abs(det J Phi(u, v, w)) dif u dif v dif w $

Nell'integranda $f(Phi(u, v, w))$ si sostituisce a ciascuna variabile $x, y, z$ la rispettiva espressione in $(u, v, w)$, moltiplicando per il fattore correttivo $abs(det J Phi)$. L'integrale risultante su $Omega'$ si calcola poi come un ordinario integrale triplo nelle variabili $(u, v, w)$, per fili o per strati. Nei problemi standard ci si riconduce a due sistemi di coordinate: cilindriche e sferiche.

=== Coordinate cilindriche

==== Definizione geometrica e superfici coordinate

Le coordinate cilindriche $(rho, theta, z)$ combinano le coordinate polari nel piano $x y$ con la quota cartesiana $z$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    Dato un punto $P = (x, y, z)$ e la sua proiezione ortogonale $Q = (x, y, 0)$ sul piano $x y$:
    - *$rho = norm(O Q) >= 0$:* distanza di $Q$ dall'origine (ossia distanza di $P$ dall'asse $z$).
    - *$theta in [0, 2 pi]$ (o $[-pi, pi]$):* angolo orientato tra il vettore $O Q$ e il semiasse positivo delle $x$.
    - *$z in RR$:* quota cartesiana invariata di $P$ rispetto al piano $x y$.
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c4-p2-02.typ") /* figura appunti_an2-c4-p2-02, pagina 5: Coordinate cilindriche nello spazio cartesiano (O, x, y, z): punto P = (x, y, z) a quota z */
  ],
)

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *Superfici coordinate.* Mentre nelle coordinate cartesiane un punto è l'intersezione di tre piani ($x = x_0$, $y = y_0$, $z = z_0$), in coordinate cilindriche è individuato dall'intersezione di tre superfici:
    - *$rho = R$:* superficie cilindrica circolare di raggio $R$ coassiale all'asse $z$.
    - *$theta = alpha$:* semipiano verticale uscente dall'asse $z$ inclinato di $alpha$ rispetto all'asse $x$.
    - *$z = z_0$:* piano orizzontale a quota $z_0$.
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c4-p2-03.typ") /* figura appunti_an2-c4-p2-03, pagina 4: Superfici coordinate cilindriche nello spazio (x, y, z): punto P individuato dall'intersez */
  ],
)

==== Trasformazione, jacobiano e formula operativa

Dalla geometria del punto $Q = (x, y, 0)$ sul piano $x y$ si ricavano $rho = sqrt(x^2 + y^2)$ e le equazioni di trasformazione $Phi: RR^3_(rho theta z) -> RR^3_(x y z)$:

$ cases(x = rho cos theta, y = rho sin theta, z = z) quad ==> quad Phi(rho, theta, z) = (rho cos theta, rho sin theta, z) $

*Calcolo dello jacobiano.* Derivando le componenti di $Phi$ rispetto a $(rho, theta, z)$ e sviluppando il determinante lungo la terza colonna si ottiene:

$ J Phi(rho, theta, z) = mat(cos theta, -rho sin theta, 0; sin theta, rho cos theta, 0; 0, 0, 1) => det J Phi(rho, theta, z) = 1 dot (rho cos^2 theta + rho sin^2 theta) = rho >= 0 $

Poiché $rho >= 0$, il valore assoluto coincide con $rho$ stesso (annullamento e perdita di biettività lungo l'asse $z$, ossia $rho = 0$, formano un insieme di volume nullo). La *formula operativa* diventa:

$ integral_Omega f(x, y, z) dif x dif y dif z = integral_(Omega') f(rho cos theta, rho sin theta, z) dot rho dif rho dif theta dif z $

dove $Omega'$ è la descrizione di $Omega$ nelle coordinate $(rho, theta, z)$. Si passa di norma in coordinate cilindriche quando $Omega$ è un *solido di rotazione* attorno all'asse $z$ (salvo sfere o porzioni di sfera), poiché le espressioni con $sqrt(x^2 + y^2)$ si riducono linearmente a $rho$.

==== Esempio svolto: solido tra due coni

Si calcoli $integral_Omega y^2 z dif x dif y dif z$, dove $Omega = {(x, y, z) in RR^3 | sqrt(x^2 + y^2) <= z <= 2 - sqrt(x^2 + y^2)}$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *1. Geometria e proiezione.* La superficie inferiore $z = sqrt(x^2 + y^2)$ è un semicono con vertice nell'origine; quella superiore $z = 2 - sqrt(x^2 + y^2)$ è un semicono rovesciato con vertice in $(0, 0, 2)$. I due bordi si intersecano dove $sqrt(x^2 + y^2) = 2 - sqrt(x^2 + y^2)$, ossia per $sqrt(x^2 + y^2) = 1$ a quota $z = 1$. La proiezione di $Omega$ sul piano $x y$ è quindi il disco unitario $x^2 + y^2 <= 1$.
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c4-p2-04.typ") /* figura appunti_an2-c4-p2-04, pagina 6: Solido Omega nello spazio (x, y, z) compreso tra il semicono inferiore z = sqrt(x^2 + y^2) */
  ],
)

#v(0.8em)

*2. Descrizione in coordinate cilindriche $Omega'$.* Con $x^2 + y^2 = rho^2$ e $sqrt(x^2 + y^2) = rho$, il dominio diventa:

$ Omega' = {(rho, theta, z) in RR^3 | 0 <= rho <= 1, quad 0 <= theta <= 2 pi, quad rho <= z <= 2 - rho} $

*3. Riduzione e calcolo.* Sostituendo $y = rho sin theta$ e moltiplicando per lo jacobiano $rho$, si integra per fili rispetto a $z$, poi in $rho$ e infine in $theta$:

$ integral_Omega y^2 z dif x dif y dif z &= integral_0^(2 pi) integral_0^1 integral_rho^(2 - rho) (rho^2 sin^2 theta) z dot rho dif z dif rho dif theta = integral_0^(2 pi) integral_0^1 rho^3 sin^2 theta [1/2 z^2]_rho^(2 - rho) dif rho dif theta \
&= 1/2 integral_0^(2 pi) integral_0^1 rho^3 sin^2 theta (4 - 4 rho) dif rho dif theta = 1/2 integral_0^(2 pi) sin^2 theta (integral_0^1 (4 rho^3 - 4 rho^4) dif rho) dif theta \
&= 1/2 integral_0^(2 pi) sin^2 theta [rho^4 - 4/5 rho^5]_0^1 dif theta = 1/10 integral_0^(2 pi) sin^2 theta dif theta = pi / 10 $

=== Coordinate sferiche

==== Definizione geometrica e superfici coordinate

Le coordinate sferiche $(rho, theta, phi.alt)$ (o *polari nello spazio*) sostituiscono tutte e tre le coordinate cartesiane mediante una distanza e due angoli.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    Dato $P = (x, y, z)$ e la sua proiezione $Q = (x, y, 0)$ sul piano $x y$:
    - *$rho = norm(O P) >= 0$:* distanza di $P$ dall'origine (diversa dalla $rho$ cilindrica).
    - *$theta in [0, 2 pi]$ (longitudine):* angolo orientato tra $O Q$ e il semiasse positivo delle $x$.
    - *$phi.alt in [0, pi]$ (colatitudine):* angolo tra $O P$ e il semiasse positivo delle $z$ ($phi.alt = 0$ sul semiasse positivo $z$, $phi.alt = pi/2$ sul piano $x y$).
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c4-p2-05.typ") /* figura appunti_an2-c4-p2-05, pagina 11: Coordinate sferiche nello spazio (O, x, y, z): punto P = (x, y, z) e proiezione Q = (x, y, */
  ],
)

#v(0.8em)

L'intervallo $[0, pi]$ per la colatitudine $phi.alt$ è sufficiente a coprire l'intero spazio $RR^3$: ruotando il semipiano meridiano tramite $theta in [0, 2 pi]$ si raggiungono tutti i punti di entrambi gli emisferi senza superare $phi.alt = pi$.

*Superfici coordinate.* Fissando una coordinata per volta si ottengono le tre famiglie di superfici la cui intersezione individua $P$:
- *$rho = R$:* superficie sferica di raggio $R$ centrata nell'origine.
- *$theta = alpha$:* semipiano verticale uscente dall'asse $z$.
- *$phi.alt = beta$:* semicono circolare con vertice nell'origine, asse lungo $z$ e semiapertura $beta$.

==== Trasformazione, jacobiano e formula operativa

Nel triangolo rettangolo formato da $O$, $P$ e dalla proiezione di $P$ sull'asse $z$, la distanza radiale è $rho = sqrt(x^2 + y^2 + z^2)$, la quota vale $z = rho cos phi.alt$ e la lunghezza della proiezione sul piano $x y$ è $norm(O Q) = rho sin phi.alt$. Scomponendo $norm(O Q)$ lungo $x$ e $y$ tramite $theta$, si ottiene la trasformazione $Phi: RR^3_(rho theta phi.alt) -> RR^3_(x y z)$:

$ cases(x = rho sin phi.alt cos theta, y = rho sin phi.alt sin theta, z = rho cos phi.alt) $

*Calcolo dello jacobiano.* La matrice jacobiana di $Phi$ e il suo determinante, semplificato sfruttando l'identità fondamentale $cos^2 theta + sin^2 theta = 1$ e $cos^2 phi.alt + sin^2 phi.alt = 1$, valgono:

$ J Phi(rho, theta, phi.alt) = mat(sin phi.alt cos theta, -rho sin phi.alt sin theta, rho cos phi.alt cos theta; sin phi.alt sin theta, rho sin phi.alt cos theta, rho cos phi.alt sin theta; cos phi.alt, 0, -rho sin phi.alt) quad ==> quad det J Phi(rho, theta, phi.alt) = -rho^2 sin phi.alt $

Poiché #ipotesi[$phi.alt in [0, pi]$], risulta $sin phi.alt >= 0$ ovunque e quindi $-rho^2 sin phi.alt <= 0$: ciò evita cambi di segno all'interno del valore assoluto:

$ abs(det J Phi(rho, theta, phi.alt)) = rho^2 sin phi.alt $

La *formula di cambiamento di coordinate sferiche* è quindi:

$ integral_Omega f(x, y, z) dif x dif y dif z = integral_(Omega') f(rho sin phi.alt cos theta, rho sin phi.alt sin theta, rho cos phi.alt) dot rho^2 sin phi.alt dif rho dif theta dif phi.alt $

dove $Omega'$ rappresenta $Omega$ espresso nelle variabili $(rho, theta, phi.alt)$.

==== Esempio svolto: settore sferico ("cono gelato")

Si calcoli $integral_Omega (x^2 + y^2 + z^2) dif x dif y dif z$, dove $Omega = {(x, y, z) in RR^3 | x^2 + y^2 + z^2 <= 1, quad z >= sqrt(x^2 + y^2)}$.

*1. Identificazione del dominio.* La disequazione $x^2 + y^2 + z^2 <= 1$ descrive la sfera piena unitaria; la condizione $z >= sqrt(x^2 + y^2)$ seleziona i punti interni o sulla falda superiore del semicono di semiapertura $pi / 4$. L'intersezione $Omega$ è il settore sferico a forma di cono gelato.

*2. Sezione piana per la colatitudine $phi.alt$.* Intersecando $Omega$ con il piano $y z$ ($x = 0$), la sfera si riduce al disco $y^2 + z^2 <= 1$ e il cono alle semirette $z = abs(y)$, inclinate di $pi / 4$ rispetto all'asse $z$. Facendo crescere l'angolo $phi.alt$ a partire dal semiasse positivo $z$ ($phi.alt = 0$), i raggi uscenti dall'origine appartengono al dominio fino al bordo $phi.alt = pi / 4$.

*3. Dominio trasformato $Omega'$.* La sfera unitaria impone $0 <= rho <= 1$, la simmetria di rotazione attorno all'asse $z$ lascia libero $0 <= theta <= 2 pi$, e la sezione fissa $0 <= phi.alt <= pi / 4$. In coordinate sferiche $Omega$ si trasforma nel parallelepipedo a estremi costanti $Omega' = [0, 1] times [0, 2 pi] times [0, pi / 4]$.

*4. Calcolo dell'integrale.* Poiché $x^2 + y^2 + z^2 = rho^2$ e lo jacobiano è $rho^2 sin phi.alt$, l'integrale diventa elementare su $Omega'$:

$ integral_Omega (x^2 + y^2 + z^2) dif x dif y dif z &= integral_0^(pi/4) integral_0^(2 pi) integral_0^1 rho^2 dot rho^2 sin phi.alt dif rho dif theta dif phi.alt = integral_0^(pi/4) integral_0^(2 pi) [1/5 rho^5]_0^1 sin phi.alt dif theta dif phi.alt \
&= 1/5 integral_0^(pi/4) (integral_0^(2 pi) dif theta) sin phi.alt dif phi.alt = (2 pi) / 5 [-cos phi.alt]_0^(pi/4) = (2 pi) / 5 (1 - sqrt(2) / 2) $

#mappa-decisionale([Mappa 3 — Coordinate e Jacobiani (2D e 3D)])[
  #table(
    columns: (1.1fr, 1.3fr, 0.8fr, 1.5fr),
    inset: 4.5pt,
    [*Sistema*], [*Formule*], [*$|det J|$*], [*Quando sceglierlo*],
    [*Polari 2D*], [$x = rho cos theta, y = rho sin theta$], [$rho$], [Cerchi, corone, settori circolari nel piano],
    [*Polari ellittiche*], [$x = x_0 + a rho cos theta, y = y_0 + b rho sin theta$], [$a b rho$], [Ellissi $x^2/a^2 + y^2/b^2 <= 1$ (anche traslate)],
    [*Cilindriche 3D*], [$x = rho cos theta, y = rho sin theta, z = z$], [$rho$], [Cilindri, coni, paraboloidi attorno all'asse $z$],
    [*Sferiche 3D*], [$x = rho sin phi.alt cos theta, y = rho sin phi.alt sin theta, z = rho cos phi.alt$], [$rho^2 sin phi.alt$], [Sfere, ottanti, coni con vertice nell'origine],
  )
]

#nota-attenzione(titolo: "Trappola d'esame — Cilindriche vs Sferiche e Jacobiani")[
  - *Simbolo $rho$:* nelle *cilindriche* $rho = sqrt(x^2 + y^2)$ (distanza dall'asse $z$); nelle *sferiche* $rho = sqrt(x^2 + y^2 + z^2)$ (distanza dall'origine).
  - *Angoli in sferiche:* $theta in [0, 2 pi]$ è la *longitudine* nel piano $x y$, mentre $phi.alt in [0, pi]$ è la *colatitudine* misurata dal semiasse $+z$ (quindi $z >= 0 <==> phi.alt in [0, pi/2]$).
  - *Jacobiano:* mai dimenticare $rho$ in polari/cilindriche, $a b rho$ nelle ellissi e $rho^2 sin phi.alt$ in sferiche!
]

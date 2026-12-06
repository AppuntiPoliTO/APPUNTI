#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Esercizi svolti sugli integrali tripli

La scelta della strategia di calcolo (integrazione *per fili*, *per strati*, *coordinate cilindriche* o *sferiche*) dipende dalla geometria del dominio $Omega subset.eq RR^3$. È indispensabile riconoscere le *superfici quadriche elementari* (vedi Cap. 1) per impostare correttamente gli estremi prima di eseguire i calcoli.

#nota-metodo(titolo: "Strategia in 3 passi — Integrali tripli")[
  1. *Seziona e disegna:* se $Omega$ dipende solo da $x^2+y^2$ e $z$, taglia col piano $y z$ ($x = 0$) per vedere subito bordi e intersezioni.
  2. *Scegli il metodo:* sfere/coni centrati -> *sferiche*; cilindri/paraboloidi/coni con piani -> *cilindriche*; sezione nota di area semplice -> *strati*.
  3. *Controlla gli angoli $theta$ e $phi.alt$:* verifica sempre eventuali vincoli come $x >= 0$, $y >= 0$, $0 <= y <= x$ o $z >= 0$.
]

=== Esercizio 1: semisfera superiore (quattro metodi a confronto)

Si calcoli $integral_Omega z^2 dif x dif y dif z$, dove $Omega$ è la semisfera piena superiore di raggio unitario:

$ Omega = {(x, y, z) in RR^3 | x^2 + y^2 + z^2 <= 1, quad z >= 0} $

La prima disequazione seleziona i punti interni alla sfera di centro l'origine e raggio $1$; la condizione $z >= 0$ restringe il dominio al semispazio superiore. Per la simmetria del solido e la semplicità dell'integranda, l'esercizio si presta a tutti e quattro i metodi di calcolo.

*Metodo 1: integrazione per fili.* Si descrive $Omega$ come dominio convesso in $z$, cioè compreso tra i grafici di due funzioni $alpha(x, y) <= z <= beta(x, y)$ sopra la proiezione $D subset.eq RR^2$ sul piano $x y$.

La proiezione sul piano $x y$ è il cerchio unitario $D = {(x, y) in RR^2 | x^2 + y^2 <= 1}$. Il bordo inferiore è il piano $alpha(x, y) = 0$; dall'equazione $x^2 + y^2 + z^2 = 1$ con $z >= 0$ si ricava il bordo superiore $beta(x, y) = sqrt(1 - x^2 - y^2)$:
$ Omega = {(x, y, z) in RR^3 | x^2 + y^2 <= 1, quad 0 <= z <= sqrt(1 - x^2 - y^2)} $

Applicando la formula per fili e passando poi in coordinate polari su $D' = {(rho, theta) | 0 <= rho <= 1, \; 0 <= theta <= 2 pi}$ con jacobiano $rho$:

$ integral_Omega z^2 dif x dif y dif z &= integral_D (integral_0^(sqrt(1 - x^2 - y^2)) z^2 dif z) dif x dif y = integral_D [1/3 z^3]_0^(sqrt(1 - x^2 - y^2)) dif x dif y \
&= 1/3 integral_D (1 - x^2 - y^2)^(3/2) dif x dif y = 1/3 integral_0^(2 pi) integral_0^1 (1 - rho^2)^(3/2) rho dif rho dif theta \
&= 1/3 (integral_0^(2 pi) dif theta) (integral_0^1 (1 - rho^2)^(3/2) rho dif rho) = (2 pi) / 3 [-1/5 (1 - rho^2)^(5/2)]_0^1 = (2 pi) / 15 $

*Metodo 2: integrazione per strati.* Si descrive $Omega$ per quote orizzontali nella forma $z in [c, d]$ e $(x, y) in D_z$, dove $D_z$ è la proiezione sul piano $x y$ della sezione di $Omega$ a quota $z$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    La proiezione sull'asse $z$ è $[c, d] = [0, 1]$. Fissata la quota $z in [0, 1]$, la condizione $x^2 + y^2 <= 1 - z^2$ definisce la sezione $D_z$: un cerchio di raggio $sqrt(1 - z^2)$ (ad esempio, per $z = 1/2$ è il disco $x^2 + y^2 <= 3/4$ di raggio $sqrt(3)/2$).
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c4-p3-03.typ") /* figura appunti_an2-c4-p3-03, pagina 4: Schema 3D dell'integrazione per strati sulla semisfera superiore Omega con assi x, y, z: p */
  ],
)

#v(0.8em)

Nell'integrale interno $z$ è fissata, quindi $z^2$ esce dall'integrale doppio su $D_z$; l'integrale di $1$ su $D_z$ coincide con l'area del cerchio di raggio $sqrt(1 - z^2)$, pari a $pi (1 - z^2)$:

$ integral_Omega z^2 dif x dif y dif z &= integral_0^1 (integral_(D_z) z^2 dif x dif y) dif z = integral_0^1 z^2 dot "area"(D_z) dif z \
&= integral_0^1 z^2 dot pi (1 - z^2) dif z = pi integral_0^1 (z^2 - z^4) dif z = pi [z^3 / 3 - z^5 / 5]_0^1 = (2 pi) / 15 $

*Metodo 3: coordinate cilindriche.* Si descrive l'insieme trasformato $Omega'$ nelle coordinate $(rho, theta, z)$.

La proiezione sul piano $x y$ copre il cerchio unitario, quindi $0 <= rho <= 1$ e $0 <= theta <= 2 pi$. Sostituendo $x^2 + y^2 = rho^2$ nella condizione $0 <= z <= sqrt(1 - x^2 - y^2)$ si ricava $0 <= z <= sqrt(1 - rho^2)$.

Inserendo lo jacobiano $rho$ e separando l'integrale in $theta$ (indipendente da $rho$ e $z$), si ottiene lo stesso integrale finale dell'integrazione per fili in coordinate polari:

$ integral_Omega z^2 dif x dif y dif z &= integral_0^(2 pi) integral_0^1 integral_0^(sqrt(1 - rho^2)) z^2 dot rho dif z dif rho dif theta = (integral_0^(2 pi) dif theta) integral_0^1 rho [1/3 z^3]_0^(sqrt(1 - rho^2)) dif rho \
&= (2 pi) / 3 integral_0^1 rho (1 - rho^2)^(3/2) dif rho = (2 pi) / 15 $

*Metodo 4: coordinate sferiche.* La geometria sferica rende $(rho, theta, phi.alt)$ il sistema più diretto.

La distanza dall'origine soddisfa $0 <= rho <= 1$ e la longitudine copre l'intero giro $0 <= theta <= 2 pi$. Poiché $z >= 0$, la colatitudine $phi.alt$ varia dal semiasse positivo $z$ ($phi.alt = 0$) al piano $x y$ ($phi.alt = pi / 2$). In queste coordinate $Omega'$ è il parallelepipedo $[0, 1] times [0, 2 pi] times [0, pi / 2]$.

Sostituendo $z = rho cos phi.alt$ e lo jacobiano $rho^2 sin phi.alt$, il dominio a estremi costanti e la struttura a variabili separate spezzano l'integrale nel prodotto di tre integrali semplici:

$ integral_Omega z^2 dif x dif y dif z &= integral_0^(pi/2) integral_0^(2 pi) integral_0^1 (rho^2 cos^2 phi.alt) dot rho^2 sin phi.alt dif rho dif theta dif phi.alt \
&= (integral_0^(pi/2) cos^2 phi.alt sin phi.alt dif phi.alt) (integral_0^(2 pi) dif theta) (integral_0^1 rho^4 dif rho) = [-1/3 cos^3 phi.alt]_0^(pi/2) dot 2 pi dot [rho^5 / 5]_0^1 = (2 pi) / 15 $

=== Esercizio 2: solido delimitato da cono e piano

Si calcoli $integral_Omega z dif x dif y dif z$, dove:

$ Omega = {(x, y, z) in RR^3 | sqrt(x^2 + y^2) <= z <= 1} $

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    Il bordo inferiore $z = sqrt(x^2 + y^2)$ è un semicono circolare con vertice nell'origine; il bordo superiore è il piano $z = 1$. I due bordi si intersecano per $sqrt(x^2 + y^2) = 1$, ossia lungo la circonferenza $x^2 + y^2 = 1$ a quota $z = 1$: la proiezione di $Omega$ sul piano $x y$ è il cerchio unitario $D$.
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c4-p3-06.typ") /* figura appunti_an2-c4-p3-06, pagina 8: Dominio 3D Omega con assi x, y, z delimitato inferiormente dal semicono z = sqrt(x^2 + y^2 */
  ],
)

#v(0.8em)

*Metodo 1: integrazione per fili.* Con $D = {(x, y) in RR^2 | x^2 + y^2 <= 1}$ e $sqrt(x^2 + y^2) <= z <= 1$, integrando prima in $z$ e poi passando in coordinate polari su $D'$ ($0 <= rho <= 1$, $0 <= theta <= 2 pi$) si ha:

$ integral_Omega z dif x dif y dif z &= integral_D (integral_(sqrt(x^2 + y^2))^1 z dif z) dif x dif y = 1/2 integral_D [z^2]_(sqrt(x^2 + y^2))^1 dif x dif y = 1/2 integral_D (1 - x^2 - y^2) dif x dif y \
&= 1/2 integral_0^(2 pi) integral_0^1 (1 - rho^2) rho dif rho dif theta = 1/2 (2 pi) [rho^2 / 2 - rho^4 / 4]_0^1 = pi (1/2 - 1/4) = pi / 4 $

*Metodo 2: integrazione per strati.* La proiezione di $Omega$ sull'asse $z$ è $[c, d] = [0, 1]$.

Fissata $z in [0, 1]$, la condizione $sqrt(x^2 + y^2) <= z$ equivale a $x^2 + y^2 <= z^2$: la sezione orizzontale $D_z$ è quindi un cerchio di raggio $z$ e area $pi z^2$. Portando $z$ fuori dall'integrale interno:

$ integral_Omega z dif x dif y dif z = integral_0^1 z dot "area"(D_z) dif z = integral_0^1 pi z^3 dif z = pi [z^4 / 4]_0^1 = pi / 4 $

*Metodo 3: coordinate cilindriche.* Traducendo la descrizione per fili direttamente in $(rho, theta, z)$ tramite $sqrt(x^2 + y^2) = rho$, si ottiene $Omega' = {(rho, theta, z) | 0 <= rho <= 1, \; 0 <= theta <= 2 pi, \; rho <= z <= 1}$. Con lo jacobiano $rho$:

$ integral_Omega z dif x dif y dif z = integral_0^(2 pi) integral_0^1 integral_rho^1 z dot rho dif z dif rho dif theta = 2 pi integral_0^1 rho [1/2 z^2]_rho^1 dif rho = pi integral_0^1 (rho - rho^3) dif rho = pi / 4 $

=== Esercizio 3: ottante di sfera

Si calcoli $integral_Omega (3 x + 4 y) dif x dif y dif z$, dove:

$ Omega = {(x, y, z) in RR^3 | x^2 + y^2 + z^2 <= 1, quad x <= 0, quad y >= 0, quad z >= 0} $

Il dominio è uno spicchio pari a un ottavo della sfera unitaria piena, compreso nel secondo quadrante del piano $x y$ ($x <= 0$, $y >= 0$) e nel semispazio superiore ($z >= 0$). Conviene quindi passare alle *coordinate sferiche* $(rho, theta, phi.alt)$:
- *$rho$:* $0 <= rho <= 1$ (sfera di raggio $1$).
- *$theta$:* proiettando sul piano $x y$ si cade nel secondo quadrante ($x <= 0, y >= 0$), quindi $pi / 2 <= theta <= pi$.
- *$phi.alt$:* poiché $z >= 0$, la colatitudine varia dall'asse $z$ al piano $x y$, ossia $0 <= phi.alt <= pi / 2$.

In coordinate sferiche $Omega'$ diventa il parallelepipedo $[0, 1] times [pi / 2, pi] times [0, pi / 2]$. Sostituendo $x = rho sin phi.alt cos theta$, $y = rho sin phi.alt sin theta$ e moltiplicando per lo jacobiano $rho^2 sin phi.alt$:

$ integral_Omega (3 x + 4 y) dif x dif y dif z &= integral_0^(pi/2) integral_(pi/2)^pi integral_0^1 (3 rho sin phi.alt cos theta + 4 rho sin phi.alt sin theta) rho^2 sin phi.alt dif rho dif theta dif phi.alt \
&= integral_0^(pi/2) integral_(pi/2)^pi integral_0^1 rho^3 sin^2 phi.alt (3 cos theta + 4 sin theta) dif rho dif theta dif phi.alt \
&= integral_0^(pi/2) sin^2 phi.alt (integral_(pi/2)^pi (3/4 cos theta + sin theta) dif theta) dif phi.alt \
&= integral_0^(pi/2) sin^2 phi.alt [3/4 sin theta - cos theta]_(pi/2)^pi dif phi.alt \
&= integral_0^(pi/2) sin^2 phi.alt (1 - 3/4) dif phi.alt = 1/4 integral_0^(pi/2) sin^2 phi.alt dif phi.alt = 1/4 dot pi / 4 = pi / 16 $

#tag-esame("Esame classico")

#nota-esame(titolo: "Nota d'esame — Gli integrali tripli nei flussi (Gauss)")[
  Negli esami scritti (2016–2025) gli integrali tripli compaiono sia direttamente (solidi tra coni, sfere e paraboloidi) sia tramite il *Teorema della divergenza* ($Phi = integral_Omega "div" arrow(F) dif x dif y dif z$): prima di lanciarti nei calcoli, sfrutta le *simmetrie* ($integral_Omega x dif x dif y dif z = 0$ su domini pari rispetto a $x$).
]

#ponte[La capacità di integrare su solidi $Omega subset.eq RR^3$ sarà lo strumento principale del *Teorema della divergenza (Gauss)* nel Cap. 7.]

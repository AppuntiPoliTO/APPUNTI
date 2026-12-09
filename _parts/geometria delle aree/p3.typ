#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Rotazione degli assi di riferimento

Per studiare come variano i momenti del secondo ordine al variare dell'orientazione del riferimento, consideriamo una coppia di assi ortogonali $a, b$ ruotata di un angolo $alpha$ rispetto agli assi $z, y$ con la stessa origine $O$.

#figrid(
  columns: (1.15fr, 0.85fr),
  gutter: 1.2em,
  [
    Nel riferimento ruotato un elemento infinitesimo $dif A$ di coordinate $(z, y)$ ha distanza $d = z sin alpha + y cos alpha$ dall'asse $a$ e coordinata $a = z cos alpha - y sin alpha$ lungo $a$. Integrando sull'area $A$ si ottiene il momento d'inerzia rispetto alla retta $a$:

    $ I_a = integral_A (z sin alpha + y cos alpha)^2 dif A $
  ],
  [
    #include "../../figs/geometria-delle-aree/materiale-c5-p3-01.typ" /* figura materiale-c5-p3-01, pagina 11: Schema della sezione $A$ con origine $O$, assi cartesiani $z$ (verso sinistra) e $y$ (vers */
  ],
)

Sviluppando il quadrato (e ponendo $beta = alpha + pi \/ 2$ per l'asse ortogonale $b$) si ricavano le leggi di trasformazione per rotazione del riferimento:

$
  I_a &= I_z cos^2 alpha + I_y sin^2 alpha + 2 I_(y z) sin alpha cos alpha \
  I_b &= I_z sin^2 alpha + I_y cos^2 alpha - 2 I_(y z) sin alpha cos alpha
$

Analogamente, sviluppando $I_(a b) = integral_A (z cos alpha - y sin alpha) (z sin alpha + y cos alpha) dif A$ con le formule di duplicazione si ottiene il momento centrifugo nel riferimento ruotato:

$ I_(a b) = I_(y z) cos 2 alpha - (I_z - I_y) / 2 sin 2 alpha $

#domanda-esame(numero: 6)[Definire gli assi baricentrici, gli assi principali e gli assi centrali d'inerzia.]
== Assi baricentrici, principali e centrali d'inerzia

Al variare dell'angolo $alpha$ attorno a una data origine $O$, il momento d'inerzia assiale $I_a$ varia con continuità tra un valore massimo e un valore minimo. Distinguiamo tre famiglie notevoli di assi del piano della sezione:

- *assi baricentrici*: qualunque coppia di assi passanti per il baricentro $G$ della sezione; rispetto a essi i momenti statici sono nulli ($S_y = S_z = 0$) e, per il teorema di Huygens-Steiner, i momenti d'inerzia assiali sono minimi tra tutti quelli calcolati rispetto a rette parallele;
- *assi principali d'inerzia*: fissata un'origine $O$, la coppia di assi ortogonali rispetto ai quali il momento d'inerzia assiale assume i valori estremi (massimo e minimo) e il momento centrifugo si annulla;
- *assi centrali d'inerzia*: gli assi principali d'inerzia relativi al baricentro $G$, indicati in genere con $zeta$ ed $eta$, per i quali valgono simultaneamente $S_zeta = S_eta = 0$ e $I_(zeta eta) = 0$.

Per determinare l'orientazione degli assi principali d'inerzia si impone che la derivata di $I_a$ rispetto ad $alpha$ sia nulla:

$ (dif I_a) / (dif alpha) = -(I_z - I_y) sin 2 alpha + 2 I_(y z) cos 2 alpha = 0 ==> tan 2 alpha = (2 I_(y z)) / (I_z - I_y) $

Poiché la tangente ha periodo $pi$, l'equazione individua due direzioni ortogonali, corrispondenti ai due *assi principali d'inerzia*:

$ alpha_1 = 1 / 2 arctan ( (2 I_(y z)) / (I_z - I_y) ), quad alpha_2 = alpha_1 + pi / 2 $

Sostituendo $alpha_1$ e $alpha_2$ nell'espressione di $I_a$ si ottengono i due *momenti principali d'inerzia* $I_(a 1)$ e $I_(a 2)$ (uno massimo e uno minimo). Confrontando la condizione di stazionarietà con la legge di trasformazione di $I_(a b)$ si ricava $I_(y z) = (I_z - I_y) \/ 2 dot tan 2 alpha$, da cui $I_(a b) = 0$: rispetto agli assi principali d'inerzia il momento centrifugo è sempre nullo. Se inoltre #ipotesi[l'origine del riferimento coincide con il baricentro $G$], gli assi trovati sono gli _assi centrali d'inerzia_ $zeta, eta$ e i relativi momenti $I_zeta, I_eta$ sono i *momenti centrali d'inerzia*.

#nota-attenzione(titolo: "Attenzione — Assi baricentrici e assi centrali")[
  Una coppia generica di assi baricentrici $y_G, z_G$ non è necessariamente principale: lo è soltanto se $I_(y z) = 0$. Ogni asse di simmetria della sezione passa per $G$ e annulla il momento centrifugo, quindi è sempre un asse centrale d'inerzia (e la sua perpendicolare per $G$ è il secondo asse centrale). Al contrario, un asse di sola antisimmetria (simmetria centrale, come nella sezione a Z) è baricentrico ma ha in generale $I_(y z) != 0$, quindi gli assi baricentrici $y_G, z_G$ non sono principali d'inerzia.
]

=== Esempio: assi centrali della sezione a L

#figrid(
  columns: (1.2fr, 0.8fr),
  gutter: 1.2em,
  [
    Per la sezione a L con momenti baricentrici $I_(z G) = 46 thin 250 thin "mm"^4$, $I_(y G) = 36 thin 562.5 thin "mm"^4$ e $I_(y z) = -16 thin 875 thin "mm"^4$, l'angolo di rotazione del riferimento centrale $zeta, eta$ rispetto a $z_G, y_G$ vale:

    $ alpha_1 = 1 / 2 arctan ( (2 dot (-16 thin 875)) / (46 thin 250 - 36 thin 562.5) ) = -36.99 degree, quad alpha_2 = alpha_1 + 90 degree = 53.01 degree $

    Il segno negativo indica una rotazione oraria di $36.99 degree$ rispetto a $z_G$. Sostituendo $alpha_1$ e $alpha_2$ nella legge di trasformazione di $I_a$ si ricavano i momenti centrali d'inerzia $I_zeta approx 58 thin 963 thin "mm"^4$ e $I_eta approx 23 thin 850 thin "mm"^4$.
  ],
  [
    #include "../../figs/geometria-delle-aree/materiale-c5-p3-03.typ"
  ],
)

== Costruzione grafica del cerchio di Mohr

Le leggi di trasformazione per rotazione ammettono una rappresentazione grafica nel piano cartesiano $(I_i, I_(i j))$, con i momenti assiali in ascissa e il momento centrifugo in ordinata rivolta verso il basso.

#figrid(
  columns: (1.1fr, 0.9fr),
  gutter: 1.2em,
  [
    Fissata una coppia di assi ortogonali $(z, y)$, i punti $P (I_z, -I_(y z))$ e $Q (I_y, I_(y z))$ sono diametralmente opposti su una circonferenza centrata sull'asse delle ascisse in $( (I_z + I_y) \/ 2, 0 )$. Al variare di $alpha$ i punti $(I_a, -I_(a b))$ e $(I_b, I_(a b))$ percorrono tale circonferenza: le due intersezioni con l'asse delle ascisse ($I_(i j) = 0$) forniscono direttamente i momenti principali $I_zeta$ e $I_eta$, mentre le rette che uniscono $P$ a tali intersezioni individuano le direzioni principali $zeta, eta$ e l'angolo di rotazione $alpha$.
  ],
  [
    #include "../../figs/geometria-delle-aree/materiale-c5-p3-02.typ" /* figura materiale-c5-p3-02, pagina 13: Cerchio di Mohr dei momenti d'inerzia nel piano $I_i$ (ascissa verso destra) e $I_(i j)$ ( */
  ],
)

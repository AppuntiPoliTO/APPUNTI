#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Momenti d'inerzia assiali, centrifugo e polare

I momenti del secondo ordine descrivono come l'area $A$ di una sezione è distribuita rispetto a rette o poli del suo piano $y z$ e governano la rigidezza flessionale e torsionale della trave; hanno tutti dimensioni $[L^4]$ ($"mm"^4$ o $"m"^4$).

Il *momento d'inerzia assiale* rispetto agli assi coordinati $y$ e $z$, o rispetto a una generica retta $a$ del piano da cui l'elemento $dif A$ dista $d$, è definito come:

$ I_y = integral_A z^2 dif A, quad I_z = integral_A y^2 dif A, quad I_a = integral_A d^2 dif A $

Poiché la distanza compare al quadrato, i momenti d'inerzia assiali sono sempre strettamente positivi, qualunque sia la posizione della retta.

Il *momento d'inerzia centrifugo* (o *misto*) rispetto alla coppia di assi ortogonali $y, z$ è definito come:

$ I_(y z) = integral_A y z dif A $

A differenza dei momenti assiali, $I_(y z)$ può essere positivo, negativo o nullo a seconda dei quadranti occupati dalla sezione. Se almeno uno dei due assi è di simmetria, i contributi di elementi simmetrici si elidono e risulta $I_(y z) = 0$.

Il *momento d'inerzia polare* rispetto a un polo $P$ del piano integra il quadrato della distanza radiale $r$ di $dif A$ da $P$. Con l'origine del riferimento $y z$ in $P$, per il teorema di Pitagora $r^2 = y^2 + z^2$ e quindi:

$ I_p = integral_A r^2 dif A = integral_A (y^2 + z^2) dif A = I_y + I_z $

_Integrazione (non presente nelle slide):_ Si definiscono *raggi d'inerzia* rispetto agli assi $y$ e $z$ (e al polo $P$) le grandezze lineari $rho_y = sqrt(I_y \/ A)$, $rho_z = sqrt(I_z \/ A)$ e $rho_p = sqrt(I_p \/ A)$, di dimensioni $[L]$. Il raggio d'inerzia è la distanza dall'asse alla quale concentrare l'intera area $A$ per ottenere lo stesso momento d'inerzia della sezione.

#nota-attenzione(titolo: "Attenzione — Segno del momento centrifugo")[
  I momenti assiali e polare sono sempre positivi, mentre $I_(y z)$ ha segno variabile. Inoltre $I_(y z)$ non è in generale nullo rispetto a generici assi baricentrici: si annulla con certezza quando almeno uno dei due assi è di simmetria oppure quando gli assi sono principali d'inerzia.
]

== Momenti d'inerzia di figure elementari

Per le figure elementari più ricorrenti il calcolo diretto degli integrali di area fornisce risultati di uso immediato.

Consideriamo una sezione rettangolare di base $b$ (lungo $z$) e altezza $h$ (lungo $y$). Integrando per fasce elementari $dif A = b dif y$ e $dif A = h dif z$ rispetto ai lati uscenti da un vertice $O$, e poi rispetto agli assi baricentrici $z_0, y_0$ passanti per $(z_G, y_G) = (b \/ 2, h \/ 2)$, si ottiene:

$
  I_z &= integral_0^h y^2 b dif y = (b h^3) / 3, &quad I_y &= integral_0^b z^2 h dif z = (h b^3) / 3 \
  I_(z 0) &= integral_(-h \/ 2)^(h \/ 2) y^2 b dif y = (b h^3) / 12, &quad I_(y 0) &= integral_(-b \/ 2)^(b \/ 2) z^2 h dif z = (h b^3) / 12
$

_Nota: nel rettangolo la dimensione elevata al cubo è sempre quella perpendicolare all'asse di riferimento ($h^3$ per $I_(z 0)$, $b^3$ per $I_(y 0)$)._

Per una sezione circolare piena di raggio $R$ e diametro $D = 2 R$, integrando su corone circolari $dif A = 2 pi r dif r$ rispetto al centro $P$ si trova il momento polare; per assialsimmetria ($I_y = I_z = I_d$ e $I_p = 2 I_d$) segue il momento diametrale:

$ I_p = integral_0^R r^2 (2 pi r dif r) = (pi R^4) / 2 = (pi D^4) / 32, quad I_d = I_p / 2 = (pi R^4) / 4 = (pi D^4) / 64 $

== Teorema di trasposizione di Huygens-Steiner

Il teorema di trasposizione consente di trasferire i momenti d'inerzia tra assi paralleli e di calcolare quelli delle sezioni composte per somma dei singoli contributi.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Consideriamo una sezione di area $A$ e due rette parallele $r_1$ e $r_2$ a distanza $d$. Un elemento $dif A$ a distanza $a_1$ da $r_1$ dista $a_2 = a_1 + d$ da $r_2$, quindi:

    $ I_2 = integral_A (a_1 + d)^2 dif A = I_1 + A d^2 + 2 S_1 d $
  ],
  [
    #fig-safe(include "../../figs/materiale-c5-p2-01.typ") /* figura materiale-c5-p2-01, pagina 11: Schema del teorema di trasposizione di Huygens-Steiner: contorno chiuso della sezione $A$, */
  ],
)

Quando #ipotesi[l'asse $r_1$ è baricentrico], il momento statico $S_1$ si annulla e si ottiene il *teorema di Huygens-Steiner*, in cui $A d^2$ è il *momento di trasporto*:

$ I_2 = I_1 + A d^2 $

Poiché $A d^2 gt.eq 0$, il momento d'inerzia baricentrico è il minimo tra tutti quelli calcolati rispetto ad assi paralleli. In modo analogo, per il momento centrifugo rispetto ad assi $y, z$ paralleli a quelli baricentrici $y_0, z_0$, con $Delta y$ e $Delta z$ coordinate con segno del baricentro nel riferimento $y z$, vale:

$ I_(y z) = I_(y_0 z_0) + A Delta y Delta z $

#nota-attenzione(titolo: "Attenzione — Trasporto solo da assi baricentrici")[
  La formula $I_2 = I_1 + A d^2$ vale solo se $r_1$ è baricentrico ($S_1 = 0$): tra due assi entrambi non baricentrici occorre passare prima dall'asse baricentrico. Nel trasporto centrifugo $A Delta y Delta z$, le distanze $Delta y$ e $Delta z$ vanno inserite con il proprio segno.
]

Per una sezione composta da $n$ figure elementari, per additività dell'integrale si applica la procedura seguente.

#nota-metodo(titolo: "Procedura — Baricentro e momenti d'inerzia di una sezione composta")[
  + Fissare un riferimento $y z$ sui bordi esterni e scomporre la sezione in $n$ figure elementari di area $A_i$ e baricentro noto $(y_(G i), z_(G i))$ (segno negativo per eventuali fori).
  + Calcolare $A = sum A_i$ e il baricentro $y_G = (sum A_i y_(G i)) \/ A$, $z_G = (sum A_i z_(G i)) \/ A$.
  + Determinare le distanze con segno $Delta y_i = y_(G i) - y_G$ e $Delta z_i = z_(G i) - z_G$ da $G$.
  + Sommare i momenti assiali trasportati: $I_(z G) = sum (I_(z 0, i) + A_i Delta y_i^2)$ e $I_(y G) = sum (I_(y 0, i) + A_i Delta z_i^2)$.
  + Sommare i momenti centrifughi con segno: $I_(y z) = sum (I_(y_0 z_0, i) + A_i Delta y_i Delta z_i)$.
]

=== Esempio: momenti d'inerzia della sezione a L

Riprendiamo la sezione a L già scomposta nei rettangoli $A_1$ ($30 times 10 "mm"^2$) e $A_2$ ($15 times 20 "mm"^2$), con baricentro $z_G = 11.25 "mm"$ e $y_G = 12.5 "mm"$.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Dai baricentri parziali $(z_(G 1), y_(G 1)) = (15, 5) "mm"$ e $(z_(G 2), y_(G 2)) = (7.5, 20) "mm"$ rispetto allo spigolo inferiore destro si ricavano le coordinate relative rispetto a $G$:
    - $A_1$: $Delta z_1 = +3.75 "mm"$, $Delta y_1 = -7.5 "mm"$;
    - $A_2$: $Delta z_2 = -3.75 "mm"$, $Delta y_2 = +7.5 "mm"$.
  ],
  [
    #fig-safe(include "../../figs/materiale-c5-p2-02.typ") /* figura materiale-c5-p2-02, pagina 13: Sezione a L con assi baricentrici $y_G$ (verso l'alto) e $z_G$ (verso sinistra) centrati n */
  ],
)

Applicando Huygens-Steiner rispetto agli assi baricentrici $z_G$ e $y_G$ si ottiene:

$
  I_(z 1) &= (30 dot 10^3) / 12 + (-7.5)^2 dot 300 = 19375 "mm"^4, &quad I_(z 2) &= (15 dot 20^3) / 12 + (7.5)^2 dot 300 = 26875 "mm"^4 \
  I_(y 1) &= (10 dot 30^3) / 12 + (3.75)^2 dot 300 = 26718.75 "mm"^4, &quad I_(y 2) &= (20 dot 15^3) / 12 + (-3.75)^2 dot 300 = 9843.75 "mm"^4
$

Sommando i contributi parziali risultano $I_(z G) = I_(z 1) + I_(z 2) = 46250 "mm"^4$ e $I_(y G) = I_(y 1) + I_(y 2) = 36562.5 "mm"^4$. Poiché i rettangoli hanno $I_(y_0 z_0, 1) = I_(y_0 z_0, 2) = 0$ per simmetria, il momento centrifugo rispetto a $y_G, z_G$ vale:

$
  I_(y z, 1) &= 0 + (3.75) (-7.5) dot 300 = -8437.5 "mm"^4, &quad I_(y z, 2) &= 0 + (-3.75) (7.5) dot 300 = -8437.5 "mm"^4 \
  I_(y z) &= I_(y z, 1) + I_(y z, 2) = -16875 "mm"^4
$

#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Geometria delle aree

L'*asse geometrico* di una trave è la linea luogo dei baricentri delle sue sezioni trasversali (o *sezioni rette*), generalmente una curva piana e spesso rettilinea. La resistenza strutturale di una trave dipende, oltre che dalle caratteristiche di sollecitazione, dalla forma e dall'orientazione della sezione retta: a parità di area, sezioni diverse o diversamente orientate rispondono in modo differente ai carichi.

#domanda-esame(numero: 5)[Definire analiticamente i momenti statici e i momenti del secondo ordine di una sezione.]

== Momenti statici e del secondo ordine

Consideriamo una generica sezione piana $A$ di un corpo con #ipotesi[densità superficiale $rho$ costante] (espressa in $"kg" \/ "m"^2$). La forza peso elementare agente sull'area infinitesima $dif A$ vale $dif P = g rho dif A$, e la risultante complessiva ha modulo:

$ P = integral_A dif P = g rho integral_A dif A = g rho A $

Per determinare la retta di azione della risultante, uguagliamo il momento della risultante $P$ rispetto a un asse $m$ ad essa parallelo, posto a distanza $a$, alla somma dei momenti delle forze peso elementari posti a distanza $z$ da $m$:

$ P a = integral_A z dif P = g rho integral_A z dif A $

L'integrale a secondo membro dipende unicamente dalla geometria della sezione e prende il nome di *momento statico* (o *momento del primo ordine*) rispetto all'asse $m$, indicato con $S_m = integral_A z dif A$. La distanza della risultante dall'asse risulta quindi $a = (g rho S_m) \/ P = S_m \/ A$.

Fissato un sistema di riferimento cartesiano $x y z$ con l'asse $x$ coincidente con l'asse della trave e gli assi $y, z$ nel piano della sezione, i momenti statici rispetto agli assi coordinati sono definiti analiticamente come:

$ S_y = integral_A z dif A, quad S_z = integral_A y dif A $

I momenti statici hanno dimensioni $[L^3]$ (tipicamente $"mm"^3$ o $"m"^3$) e possono assumere valori positivi, negativi o nulli a seconda della posizione della sezione rispetto agli assi.

Sostituendo le coordinate lineari con i loro quadrati e prodotti si definiscono i *momenti del secondo ordine* (o *momenti d'inerzia*), di dimensioni $[L^4]$:

- *momenti d'inerzia assiali* rispetto agli assi $y$ e $z$:
  $ I_y = integral_A z^2 dif A, quad I_z = integral_A y^2 dif A $
- *momento centrifugo* (o prodotto d'inerzia) rispetto alla coppia di assi $y, z$:
  $ I_(y z) = integral_A y z dif A $
- *momento d'inerzia polare* rispetto all'origine $O$ (con $r^2 = y^2 + z^2$):
  $ I_p = integral_A r^2 dif A = integral_A (y^2 + z^2) dif A = I_y + I_z $

#nota-attenzione(titolo: "Attenzione — Pedici e segni dei momenti statici")[
  Nel momento statico $S_y$ si integra la coordinata $z$ (distanza dall'asse $y$), mentre in $S_z$ si integra la coordinata $y$ (distanza dall'asse $z$). A differenza dei momenti d'inerzia assiali, sempre positivi, i momenti statici dipendono dal segno delle coordinate e possono annullarsi.
]

== Baricentro e simmetria

Ruotando la sezione di $90 degree$ nel proprio piano, la nuova risultante $P'$ delle forze peso elementari individua una seconda retta di azione a distanza $a' = (g rho S_(m')) \/ P' = S_(m') \/ A$ dall'asse di riferimento $m'$. L'intersezione tra le rette di azione di $P$ e $P'$ definisce il *baricentro* $G$ della sezione, le cui coordinate nel piano $y z$ valgono:

$ y_G = (integral_A y dif A) / A = S_z / A, quad z_G = (integral_A z dif A) / A = S_y / A $

Se un asse passa per il baricentro (*asse baricentrico*), si ha $a = 0$ (oppure $a' = 0$) e il corrispondente momento statico è nullo. In particolare, ogni asse di simmetria o di antisimmetria della sezione ha momento statico nullo ed è pertanto un asse baricentrico.

Assumendo un sistema cartesiano con origine nel baricentro $G$, consideriamo una retta arbitraria $r$ nel piano della sezione, posta a distanza $d_G$ da $G$ e inclinata di un angolo $alpha$ rispetto agli assi. La distanza di un elemento $dif A$ dalla retta $r$ è $d = d_G + Delta d$, dove per similitudine di triangoli $Delta d = z sin alpha + y cos alpha$. Integrando sull'area $A$ e ricordando che $S_y = S_z = 0$ rispetto agli assi baricentrici, si ottiene:

$ S_r = integral_A (d_G + z sin alpha + y cos alpha) dif A = d_G A + sin alpha S_y + cos alpha S_z = A d_G $

Il momento statico rispetto a una retta qualsiasi è quindi pari al prodotto dell'area per la distanza del baricentro dalla retta. Per le figure elementari comuni:

- rettangolo di base $b$ e altezza $h$ rispetto all'asse $z$ lungo la base: $S_z = integral_0^h b y dif y = b h^2 \/ 2$;
- triangolo rettangolo di base $b$ e altezza $h$ rispetto alla base $z$ (con lato obliquo $z = b (1 - y \/ h)$): $S_z = integral_0^h b (1 - y \/ h) y dif y = b h^2 \/ 6$;
- cerchio di raggio $r$ con baricentro a distanza $d$ da una retta: $S = pi r^2 d$.

== Teorema di trasposizione e sezioni composte

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Consideriamo due rette parallele $y_1$ e $y_2$ poste a mutua distanza $d$, con distanze dal baricentro pari a $b_1$ e $b_2 = b_1 + d$. Noti $S_1 = integral_A z_1 dif A = A b_1$ e $S_2 = integral_A z_2 dif A = A b_2$, il momento statico rispetto all'asse $y_2$ si scrive:

    $ S_2 = A (b_1 + d) = S_1 + A d $

    Il termine $A d$ è detto *momento di trasporto*. Quando $y_1$ è baricentrico ($S_1 = 0$), si ritrova $S_2 = A d_G$.
  ],
  [
    #fig-safe(include "../../figs/materiale-c5-p1-01.typ") /* figura materiale-c5-p1-01, pagina 18: Ridimensiona e pulisci lo schema del teorema di trasposizione: contorno chiuso della sezio */
  ],
)

Se una sezione $A$ può essere scomposta in $n$ figure elementari di area $A_i$ e baricentro noto $(y_(G i), z_(G i))$, per additività dell'integrale e per il teorema di trasposizione i momenti statici complessivi valgono:

$ S_z = sum_(i=1)^n A_i y_(G i), quad S_y = sum_(i=1)^n A_i z_(G i) $

Le coordinate del baricentro della sezione composta rispetto al sistema di riferimento $y z$ risultano quindi:

$ y_G = (sum_(i=1)^n A_i y_(G i)) / A = S_z / A, quad z_G = (sum_(i=1)^n A_i z_(G i)) / A = S_y / A $

#nota[
  Negli esercizi conviene collocare gli assi di riferimento lungo i bordi esterni della sezione e sfruttare gli assi di simmetria delle singole figure elementari per individuare immediatamente le coordinate $(y_(G i), z_(G i))$.
]

=== Esempio: baricentro di una sezione a L

Determiniamo le coordinate del baricentro della sezione a L in figura, con tutte le lunghezze in $"mm"$.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Scomponiamo la sezione nei due rettangoli $A_1$ (base $30 "mm"$, altezza $10 "mm"$) e $A_2$ (base $15 "mm"$, altezza $20 "mm"$), ponendo l'origine degli assi $y, z$ nello spigolo inferiore destro. Per simmetria di ciascun rettangolo, i baricentri parziali hanno coordinate $(z_(G 1), y_(G 1)) = (15, 5) "mm"$ e $(z_(G 2), y_(G 2)) = (7.5, 20) "mm"$.
  ],
  [
    #fig-safe(include "../../figs/materiale-c5-p1-02.typ") /* figura materiale-c5-p1-02, pagina 23: Sezione a L nel piano $y z$ con origine nello spigolo inferiore destro, asse $y$ verso l'a */
  ],
)

Raccogliamo aree e momenti statici parziali nella tabella seguente:

#table(
  columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr),
  [*Area*], [$A_i ["mm"^2]$], [$z_(G i) ["mm"]$], [$S_(y i) ["mm"^3]$], [$y_(G i) ["mm"]$], [$S_(z i) ["mm"^3]$],
  [$A_1$], [$300$], [$15$], [$4500$], [$5$], [$1500$],
  [$A_2$], [$300$], [$7.5$], [$2250$], [$20$], [$6000$],
  [*Totale* $A$], [$600$], [$11.25$], [$6750$], [$12.5$], [$7500$],
)

Dividendo per $A = 600 "mm"^2$ si ottiene il baricentro della sezione a L:

$ z_G = S_y / A = 6750 / 600 = 11.25 "mm", quad y_G = S_z / A = 7500 / 600 = 12.5 "mm" $

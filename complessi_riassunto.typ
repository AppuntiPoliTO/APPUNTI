#import "template.typ": *
// Per compilazione autonoma decommentare: #show: conf

= Numeri Complessi

#nota[
  *Notazione del capitolo.* $i$ indica l'unità immaginaria ($i^2 = -1$); $z = a + i b$ (o $x + i y$) con $a, b in RR$ un numero complesso, dove $Re z = a$ è la parte reale e $Im z = b in RR$ è la parte immaginaria; $overline(z) = a - i b$ è il complesso coniugato e $|z| = sqrt(a^2 + b^2)$ il modulo; $rho = |z|$ e $theta$ (o $phi$) indicano modulo e argomento nella forma trigonometrica $z = rho (cos theta + i sin theta)$ ed esponenziale $z = rho e^(i theta)$.
]

L'insieme dei numeri reali non è algebricamente chiuso: un'equazione semplice come $x^2 + 1 = 0$ non ha soluzioni in $RR$. Introducendo l'unità immaginaria $i$ costruiamo un campo più ampio $CC$ in cui ogni polinomio di grado $n$ possiede esattamente $n$ radici contate con molteplicità; in cambio di questa ricchezza algebrica, però, si perde la possibilità di ordinare i numeri lungo una retta (i numeri complessi vivono infatti su un *piano*, il piano di Gauss).

// ============================================================
== Definizione e Piano di Gauss
// ============================================================

Non tutte le equazioni algebriche hanno soluzione in $RR$: per far sì che ogni equazione di secondo grado $a x^2 + b x + c = 0$ abbia sempre radici (anche quando $Delta < 0$), si introduce l'*unità immaginaria* $i$ tale che $i^2 = -1$ e si definisce l'insieme dei *numeri complessi*:
$ CC = { z = a + i b : a, b in RR }. $
Per $a x^2 + b x + c = 0$ con coefficienti reali e $Delta < 0$, scrivendo $Delta = i^2 |Delta|$ le soluzioni risultano due numeri complessi coniugati:
$
  x_(1,2) = - b / (2a) plus.minus (sqrt(|Delta|)) / (2a) i.
$

=== Parte reale, parte immaginaria e uguaglianza

Dato $z = a + i b in CC$ (scrittura detta *forma algebrica*):
- $a = Re z in RR$ è la *parte reale* di $z$;
- $b = Im z in RR$ è la *parte immaginaria* di $z$.

Due numeri complessi $w, z in CC$ sono uguali se e solo se coincidono separatamente entrambe le loro componenti reali (un'equazione in $CC$ equivale quindi a un sistema di *due* equazioni reali):
$ w = z <==> cases(Re w = Re z, Im w = Im z.) $
L'insieme $RR$ si identifica con il sottoinsieme di $CC$ formato dai numeri con parte immaginaria nulla: $z in RR <==> Im z = 0$ (mentre $Re z = 0$ individua i numeri *immaginari puri*).

#nota-attenzione(titolo: [Attenzione — $Im z$ è un numero reale e $CC$ non è ordinato], tag: [Feedback 13/06/2025])[
  La parte immaginaria $Im z$ di $z = x + i y$ è il numero reale *$y$*, *non* $i y$! Inoltre su $CC$ non esiste alcuna relazione d'ordine compatibile con le operazioni: espressioni come $i y <= x$ o $z < w$ tra numeri complessi non reali sono prive di senso (ad es. $Im z <= Re z$ si traduce nella disequazione reale $y <= x$).
]

È molto istruttivo verificare in tre righe *perché* su $CC$ non possa esistere un ordinamento totale $<$ compatibile con somma e prodotto come avviene su $RR$. In qualunque campo ordinato il quadrato di un elemento non nullo è sempre strettamente positivo (se $a > 0$, $a^2 > 0$; se $a < 0$, $-a > 0$ quindi $a^2 = (-a)^2 > 0$). Applicando questa regola a $1 != 0$ si dovrebbe avere $1 = 1^2 > 0$ (e quindi $-1 < 0$), mentre applicandola all'unità immaginaria $i != 0$ si dovrebbe ottenere $i^2 = -1 > 0$: contraddizione! Per questo motivo le disuguaglianze negli esercizi sui numeri complessi coinvolgono esclusivamente quantità reali estratte da $z$, quali $Re z$, $Im z$, il modulo $|z|$ oppure l'argomento $theta$.

=== Il Piano di Gauss

#figrid(
  [
    La corrispondenza $CC -> RR^2$ data da $z |-> (Re z, Im z)$ è biunivoca: ogni numero complesso $z = a + i b$ si identifica con un punto — o con il vettore uscente dall'origine — sul *piano di Gauss*, dove l'asse delle ascisse è l'*asse reale* ($Re z$) e l'asse delle ordinate è l'*asse immaginario* ($Im z$).
  ],
  include "figs/complessi_riassunto/complessi_riassunto-fig01.typ",
  columns: (0.95fr, 1.05fr),
)

// ============================================================
== Operazioni in Forma Algebrica
// ============================================================

Su $CC$ la somma e il prodotto estendono le ordinarie operazioni polinomiali trattando $i$ come un simbolo soggetto alla regola $i^2 = -1$.

#figrid(
  [
    === Somma
    Dati $z = a + i b$ e $w = c + i d$:
    $ z + w = (a + c) + i (b + d). $
    Valgono le proprietà commutativa, associativa, elemento neutro $0 = 0 + i dot 0$ e opposto $-z = -a - i b$. Sul piano di Gauss $z + w$ coincide esattamente con la somma vettoriale data dalla *regola del parallelogramma*.
  ],
  include "figs/complessi_riassunto/complessi_riassunto-fig02.typ",
  columns: (0.95fr, 1.05fr),
)

=== Prodotto e potenze di $i$
Dati $z = a + i b$ e $w = c + i d$, sviluppando il prodotto polinomiale e sostituendo $i^2 = -1$ si ottiene:
$ z dot w = (a + i b)(c + i d) = (a c - b d) + i (a d + b c). $
Valgono le proprietà commutativa, associativa, distributiva, l'esistenza dell'elemento neutro $1$ e dell'inverso moltiplicativo per ogni $z != 0$: quindi $(CC, +, dot)$ è un *campo*. \
*Potenze cicliche di $i$:* $i^0 = 1, space i^1 = i, space i^2 = -1, space i^3 = -i, space i^4 = 1$. Dividendo l'esponente per $4$, cioè $m = 4k + h$ con resto $h in {0, 1, 2, 3}$, si ha immediatamente $i^m = i^h$ (ad es. $i^(451) = (i^4)^(112) dot i^3 = -i$).

// ============================================================
== Modulo, Complesso Coniugato e Reciproco
// ============================================================

#figrid(
  [
    === Modulo di $z$
    Si definisce *modulo* di $z = a + i b$ la sua distanza euclidea dall'origine nel piano di Gauss:
    $
      |z| = sqrt(a^2 + b^2).
    $
    *Proprietà fondamentali:*
    1. $|z| in RR$, $|z| >= 0$, e $|z| = 0 <==> z = 0$;
    2. *disuguaglianza triangolare:* $|z + w| <= |z| + |w|$ (un lato del triangolo non supera la somma degli altri due);
    3. $|Re z| <= |z|$ e $|Im z| <= |z|$;
    4. $abs(|z| - |w|) <= |z + w|$.
  ],
  include "figs/complessi_riassunto/complessi_riassunto-fig03.typ",
  columns: (0.95fr, 1.05fr),
)

=== Complesso coniugato e calcolo del reciproco

Il coniugio corrisponde alla riflessione rispetto all'asse reale ed è lo strumento algebrico che permette di «razionalizzare» i denominatori complessi sfruttando il fatto che $z dot overline(z) = a^2 + b^2 = |z|^2$ è sempre un numero reale non negativo.

#domanda-esame(numero: 34, tag: [Esame 13/06/2025])[Dare la definizione di complesso coniugato $overline(z)$ di $z in CC$ e dimostrare che per ogni $z, w in CC$ vale $overline(z dot w) = overline(z) dot overline(w)$ (e in particolare $overline(z^2) = (overline(z))^2$).]

*Definizione 8.3.1 (Complesso coniugato).* Dato $z = a + i b in CC$ ($a, b in RR$), si dice *complesso coniugato* di $z$ il numero $overline(z) = a - i b$ (il simmetrico di $z$ rispetto all'asse reale).

*Proposizione 8.3.1 (Proprietà del coniugato).* Per ogni $z, w in CC$ valgono:
1. $overline((overline(z))) = z$; $quad$ 2. $overline(z) = z <==> z in RR$; $quad$ 3. $z + overline(z) = 2 Re z$, $z - overline(z) = 2 i Im z$;
4. $overline(z + w) = overline(z) + overline(w)$; $quad$ 5. $overline(z dot w) = overline(z) dot overline(w)$ (e $overline(z^n) = (overline(z))^n$); $quad$ 6. $|z| = |overline(z)|$;
7. $z dot overline(z) = a^2 + b^2 = |z|^2$; $quad$ 8. $forall z != 0$: $display(1 / z = overline(z) / (|z|^2) = (a - i b) / (a^2 + b^2))$; $quad$ 9. $1 / overline(z) = overline((1 / z))$.

#dimostrazione(titolo: "Dimostrazione (Prodotto dei coniugati e reciproco)")[
  1. *Proprietà $overline(z dot w) = overline(z) dot overline(w)$:* siano $z = a + i b$ e $w = c + i d$ con #ipotesi[quattro parametri reali indipendenti] $a, b, c, d in RR$. Calcoliamo separatamente entrambi i membri:
     $
       overline(z dot w) &= overline((a c - b d) + i (a d + b c)) = (a c - b d) - i (a d + b c), \
       overline(z) dot overline(w) &= (a - i b)(c - i d) = (a c - b d) + i (-a d - b c) = (a c - b d) - i (a d + b c).
     $
     I due membri coincidono identicamente per ogni $z, w in CC$ (e scegliendo $w = z$ si ottiene in particolare $overline(z^2) = (overline(z))^2$).

  2. *Formula del reciproco per $z != 0$:* poiché $a^2 + b^2 = |z|^2 > 0$, si verifica direttamente che:
     $
       (a + i b) dot (a - i b)/(a^2 + b^2) = (a^2 + b^2)/(a^2 + b^2) = 1.
     $

  Restano così dimostrate entrambe le proprietà del complesso coniugato.
]

#nota-attenzione(titolo: [Attenzione — Dimostrazioni generali su $z$ e $w$], tag: [Feedback 13/06/2025])[
  Per dimostrare un'identità valida $forall z, w in CC$ non basta verificarla su un esempio numerico, né si possono porre $z = x + i y$ e $w = x + i y$ con le *stesse* variabili (che forzerebbe $z = w$): occorrono quattro parametri reali indipendenti ($z = a + i b$, $w = c + i d$).
]

// ============================================================
== Rappresentazione Trigonometrica e De Moivre
// ============================================================

La forma algebrica è ideale per sommare, ma diventa scomoda per calcolare potenze elevate ($z^(20)$) o estrarre radici. Descrivendo invece un numero complesso non nullo mediante coordinate polari — distanza dall'origine $rho$ e angolo $theta$ — la moltiplicazione assume un significato geometrico trasparente.

#figrid(
  [
    Dato $z = a + i b != 0$, esso giace sulla circonferenza centrata nell'origine di raggio $rho = |z| = sqrt(a^2 + b^2) > 0$. Detto $theta in [0, 2pi)$ l'angolo (o *argomento*) formato con il semiasse reale positivo $Re z > 0$:
    $ cases(Re z = a = rho cos theta, Im z = b = rho sin theta) quad (rho = |z| > 0), $
    da cui la *forma trigonometrica* $z = rho (cos theta + i sin theta)$. \
    *Uguaglianza in forma polare:* $z_1 = z_2 <==> rho_1 = rho_2$ e $theta_1 = theta_2 + 2 k pi$ ($k in ZZ$, l'angolo è individuato a meno di multipli interi di $2pi$).
  ],
  include "figs/complessi_riassunto/complessi_riassunto-fig04.typ",
  columns: (0.95fr, 1.05fr),
)

Tra gli infiniti argomenti $theta + 2 k pi$ ($k in ZZ$) di $z != 0$, si chiama *argomento principale* l'unico rappresentante $op("Arg") z in (-pi, pi]$ (scelta convenzionale che presenta una discontinuità a salto lungo il semiasse reale negativo $(-infinity, 0)$, dove l'argomento passa da $pi$ nel semipiano superiore a valori prossimi a $-pi$ in quello inferiore). Operativamente, nei calcoli si sceglie di volta in volta l'intervallo più comodo, spesso $(-pi, pi]$.

Nel passaggio dalla forma algebrica $z = a + i b$ a quella trigonometrica bisogna fare molta attenzione al *quadrante*: conoscendo $cos theta = a / rho$ e $sin theta = b / rho$, l'angolo si trova sempre guardando i segni di *entrambi* $a$ e $b$, evitando di usare meccanicamente $arctan(b/a)$ quando $a < 0$ (che darebbe un angolo nel primo o quarto quadrante invece che nel secondo o terzo).

#esempio(titolo: "Esempi: passaggio alla forma trigonometrica")[
  1. $z = 1 + i$: $|z| = sqrt(2)$, $cos theta = sqrt(2)/2 > 0, space sin theta = sqrt(2)/2 > 0$ (I quadrante) $==> theta = pi/4$, quindi $z = sqrt(2)(cos pi/4 + i sin pi/4)$.
  2. $z = 2 - 2 sqrt(3) i$: $|z| = 4$, $cos theta = 1/2 > 0, space sin theta = -sqrt(3)/2 < 0$ (IV quadrante) $==> theta = (5pi)/3$ (oppure $-pi/3$).
]

=== Teorema di De Moivre
In coordinate polari, *moltiplicare* due numeri complessi significa semplicemente *moltiplicarne i moduli e sommarne gli angoli* (geometricamente è una rotazione seguita da una dilatazione/riscalamento radiale):
Siano $z = rho (cos theta + i sin theta)$ e $w = rho_1 (cos phi + i sin phi)$ (con $w != 0$ nel quoziente):
1. *Prodotto:* $z dot w = rho rho_1 [cos(theta + phi) + i sin(theta + phi)]$;
2. *Potenza ($n$-esima):* $forall n in NN$, $z^n = rho^n (cos n theta + i sin n theta)$;
3. *Quoziente:*
   $
     z / w = rho / rho_1 [cos(theta - phi) + i sin(theta - phi)].
   $

#dimostrazione(titolo: "Dimostrazione (Prodotto e Formula di De Moivre)")[
  1. *Prodotto trigonometrico:* moltiplicando e applicando le formule di addizione di seno e coseno si ottiene:
     $
       z dot w &= rho rho_1 [(cos theta cos phi - sin theta sin phi) + i (cos theta sin phi + sin theta cos phi)] \
       &= rho rho_1 [cos(theta + phi) + i sin(theta + phi)].
     $
  2. *Potenza $n$-esima (per induzione su $n in NN$):* la formula vale per $n = 0$ e $n = 1$; supposta vera per $n$, moltiplicando per $z$ tramite il punto 1 segue $z^(n+1) = z^n dot z = rho^(n+1) [cos((n + 1) theta) + i sin((n + 1) theta)]$.
  3. *Quoziente:* poiché $w^(-1) = rho_1^(-1) (cos(-phi) + i sin(-phi))$, moltiplicando $z$ per $w^(-1)$ con la regola del prodotto si ottiene $z / w = rho / rho_1 [cos(theta - phi) + i sin(theta - phi)]$.

  Restano così provate tutte e tre le formule di De Moivre in forma trigonometrica.
]

#block(breakable: false)[
#align(center)[
  #include "figs/complessi_riassunto/complessi_riassunto-fig05.typ"
]
#dida[Interpretazione geometrica del prodotto $z dot w$: i raggi si moltiplicano e gli argomenti si sommano ($op("arg")(z dot w) = op("arg") z + op("arg") w$).]
]

Questa lettura polare chiarisce il significato geometrico delle operazioni fondamentali su $CC$:
- *moltiplicazione per $i = e^(i pi/2)$:* lascia invariato il modulo e aumenta l'argomento di $pi/2$, realizzando una *rotazione antioraria di $90 degree$* attorno all'origine (per questo $i^2 = -1$ corrisponde a due rotazioni di $90 degree$, ossia al ribaltamento di $180 degree$);
- *passaggio al coniugato $overline(z)$:* mantiene intatto il modulo e cambia segno all'argomento ($theta |-> -theta$), eseguendo una riflessione rispetto all'asse reale;
- *inversione $1/z$:* manda la distanza $rho$ in $1/rho$ e l'angolo $theta$ in $-theta$ (un'inversione circolare seguita da riflessione).

Nell'esponenziale complesso $e^(i theta) = cos theta + i sin theta$, infine, al variare continuo del parametro reale $theta$ il punto $e^(i theta)$ percorre in senso antiorario la circonferenza unitaria con velocità angolare unitaria: ciò spiega in maniera trasparente perché $e^(i theta_1) e^(i theta_2) = e^(i(theta_1 + theta_2))$ altro non sia che la composizione di due rotazioni sullo stesso cerchio goniometrico.

#esempio(titolo: "Esempio: potenza elevata con De Moivre")[
  Calcoliamo $(2 + 2 sqrt(3) i)^3$: il modulo è $|2 + 2 sqrt(3) i| = sqrt(4 + 12) = 4$ e l'argomento (I quadrante, $cos theta = 1/2$) vale $theta = pi/3$. Per il Teorema di De Moivre:
  $
    (2 + 2 sqrt(3) i)^3 = 4^3 (cos(3 dot pi/3) + i sin(3 dot pi/3)) = 64 (cos pi + i sin pi) = -64.
  $
]

// ============================================================
== Rappresentazione Esponenziale e Formule di Eulero
// ============================================================

Definiamo l'esponenziale immaginario mediante la *formula di Eulero*:
$ e^(i theta) = cos theta + i sin theta, $
con $|e^(i theta)| = sqrt(cos^2 theta + sin^2 theta) = 1$ per ogni $theta in RR$. Al variare di $theta in [0, 2pi)$, $e^(i theta)$ descrive la circonferenza unitaria nel piano di Gauss. Ogni numero complesso non nullo $z != 0$ di modulo $rho$ e argomento $theta$ si scrive in *forma esponenziale* compatta: $z = rho e^(i theta)$, in cui moltiplicazione ($z_1 z_2 = rho_1 rho_2 e^(i(theta_1 + theta_2))$) e potenza ($z^n = rho^n e^(i n theta)$) seguono le familiari regole algebriche delle potenze. \
Più in generale, per $z = a + i b$, si definisce l'*esponenziale complesso*:
$
  e^z = e^(a + i b) = e^a (cos b + i sin b),
$
da cui si leggono subito modulo e parti reale e immaginaria: $|e^z| = e^a = e^(Re z)$, $Re(e^z) = e^a cos b$, $Im(e^z) = e^a sin b$.

=== Proprietà ed espressioni di seno e coseno
1. *Leggi delle potenze e periodicità:* per ogni $z, z_1, z_2 in CC$ e $n in ZZ$ valgono:
   $
     e^(z_1 + z_2) = e^(z_1) dot e^(z_2), quad quad e^(n z) = (e^z)^n, quad quad e^(-z) = 1 / e^z;
   $
   in particolare $e^z != 0$ per ogni $z in CC$ (poiché $|e^z| = e^(Re z) > 0$), $e^(i theta)$ descrive la circonferenza unitaria e l'esponenziale complesso è periodica di periodo $2 pi i$: $e^(z + 2 pi i) = e^z$.
2. *Compatibilità con il coniugato:* $e^(overline(z)) = overline((e^z))$ $quad forall z in CC$;
3. *Formule di Eulero* ($y in RR$):
   $
     cos y = (e^(i y) + e^(-i y)) / 2, quad quad sin y = (e^(i y) - e^(-i y)) / (2 i).
   $

#dimostrazione(titolo: "Dimostrazione (Proprietà dell'esponenziale e formule di Eulero)", breakable: false)[
  1. Dati $z_1 = a_1 + i b_1$ e $z_2 = a_2 + i b_2$, per la regola del prodotto in forma trigonometrica si ha:
     $
       e^(z_1) dot e^(z_2) = e^(a_1) e^(a_2) [cos(b_1 + b_2) + i sin(b_1 + b_2)] = e^((a_1 + a_2) + i(b_1 + b_2)) = e^(z_1 + z_2);
     $
     da ciò seguono $e^(-z) = 1 / e^z$ (ponendo $z_1 = z, z_2 = -z$ poiché $e^0 = 1$) ed $e^(n z) = (e^z)^n$ per induzione e inversione su ogni $n in ZZ$.
  2. Posto $z = x + i y$, si ha $e^(overline(z)) = e^(x - i y) = e^x (cos y - i sin y) = overline((e^z))$.
  3. Sommando e sottraendo $e^(i y) = cos y + i sin y$ ed $e^(-i y) = cos y - i sin y$ si ricavano subito $2 cos y$ e $2 i sin y$, da cui le formule di Eulero.

  Restano così provate tutte le identità fondamentali dell'esponenziale complesso.
]

#esempio(titolo: "Esempi: uso della forma esponenziale")[
  1. *Potenze e quozienti:* dato $z = 5 e^(i pi/5)$, poiché $overline(z) = 5 e^(-i pi/5)$ e $1 - i = sqrt(2) e^(-i pi/4)$, si ha:
     $
       (overline(z) / (1 - i))^7 = (5 / sqrt(2) e^(i (-pi/5 + pi/4)))^7 = (5 / sqrt(2) e^(i pi/20))^7 = (5 / sqrt(2))^7 e^(i (7pi)/20).
     $
  2. *Disequazione con esponenziale:* per $Re(i^(221) e^(i z)) < 0$ con $z = a + i b$, poiché $i^(221) = i$ ed $e^(i z) = e^(i a - b) = e^(-b)(cos a + i sin a)$, il prodotto vale $i e^(-b)(cos a + i sin a) = -e^(-b) sin a + i e^(-b) cos a$. La parte reale è dunque $-e^(-b) sin a < 0 <==> sin a > 0$, che descrive le infinite strisce verticali $a in (2k pi, (2k+1)pi)$, $k in ZZ$, $b in RR$.
]

// ============================================================
== Radici $n$-esime di un Numero Complesso
// ============================================================

Mentre in $RR$ un numero negativo non ha radici quadrate e un numero positivo ha al più due radici reali (o una sola radice cubica), nel campo complesso $CC$ l'equazione $z^n = w$ ($w != 0$, $n >= 1$) ammette *sempre esattamente $n$ soluzioni distinte*, disposte ai vertici di un poligono regolare.

#domanda-esame(numero: 35, tag: [Esami 2020/21 · 13/06/2025])[Enunciare e dimostrare la formula delle radici $n$-esime di un numero complesso non nullo e descrivere come si trasformano moduli e argomenti (e gli insiemi del piano di Gauss) sotto la mappa $z |-> z^n$.]

#block(breakable: false)[
  *Teorema 8.6.1 (Radici $n$-esime).* Dato #ipotesi[$w in CC without {0}$], espresso in forma trigonometrica $w = rho (cos phi + i sin phi)$, esistono esattamente $n$ numeri complessi distinti $z_0, z_1, dots, z_(n-1)$ tali che $(z_k)^n = w$:
  $ z_k = r_k (cos theta_k + i sin theta_k), quad "con " cases(r_k = root(n, rho) quad ("radice aritmetica reale"), theta_k = (phi + 2 k pi) / n), quad k = 0, 1, dots, n - 1. $
]

#dimostrazione(titolo: [Dimostrazione (Teorema 8.6.1)])[
  1. *Equazione polare su modulo e argomento:* cerchiamo $z = r (cos theta + i sin theta)$ ($r > 0$) tale che $z^n = w$. Per il Teorema di De Moivre vale $r^n (cos n theta + i sin n theta) = rho (cos phi + i sin phi)$; confrontando moduli e argomenti:
     $
       cases(r^n = rho > 0, n theta = phi + 2 k pi quad (k in ZZ)) <==> cases(r = root(n, rho), theta_k = (phi + 2 k pi) / n quad (k in ZZ)).
     $
  2. *Distinzione delle $n$ radici ($k = 0, dots, n - 1$):* al variare di $k in {0, 1, dots, n - 1}$, gli angoli $theta_k$ coprono un arco di ampiezza totale $display((2(n - 1)pi)/n < 2pi)$ a passo costante $(2pi)/n$, individuando dunque $n$ punti distinti sulla circonferenza di raggio $root(n, rho)$.
  3. *Periodicità per ogni altro intero:* dato un qualunque $h in ZZ$, la divisione euclidea $h = m n + k$ con resto $k in {0, dots, n - 1}$ fornisce $theta_h = theta_k + 2 m pi$, quindi ogni altro valore di $h$ replica una delle $n$ radici già trovate.

  Esistono pertanto esattamente $n$ radici $n$-esime complesse distinte di $w$.
]

*Significato geometrico e azione della mappa $z |-> z^n$:* le $n$ radici $n$-esime di $w$ stanno sulla circonferenza di raggio $root(n, rho)$ e formano i vertici di un *poligono regolare di $n$ lati* (per $n = 3$ un triangolo equilatero, per $n = 4$ un quadrato) separati da passi angolari di $(2pi)/n$. Simmetricamente, sotto la trasformazione $w = z^n$, un punto di modulo $r$ e argomento $theta$ viene mandato nel punto di modulo $R = r^n$ e argomento $Theta = n theta$; pertanto un *settore circolare*
$
  S = {z = r e^(i theta) : r_1 <= r <= r_2, space alpha <= theta <= beta}
$
viene trasformato nel settore circolare di raggi $r_1^n <= R <= r_2^n$ e ampiezza angolare moltiplicata per $n$: $n alpha <= Theta <= n beta$ (eventualmente ricoprendo l'intera corona circolare se $n(beta - alpha) >= 2pi$).

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1.2em,
  align: (center + top, center + top),
  esempio(titolo: [Esempio 1: $root(4, i)$])[
    $i = e^(i pi slash 2)$ ($rho = 1$, $phi = pi slash 2$). \
    Moduli $1$, argomenti $theta_k = pi slash 8 + k pi slash 2$ ($k = 0..3$).
    #align(center)[
      #include "figs/complessi_riassunto/complessi_riassunto-fig06.typ"
    ]
  ],
  esempio(titolo: [Esempio 2: $root(3, 8)$])[
    $8 = 8(cos 0 + i sin 0)$, quindi $r_k = 2$ e $theta_k = (2 k pi)/3$:
    $z_0 = 2$, $z_(1,2) = -1 plus.minus sqrt(3) i$.
    #align(center)[
      #include "figs/complessi_riassunto/complessi_riassunto-fig07.typ"
    ]
  ],
)

#domanda-esame(numero: 36, tag: [Esami 2019/20 · 2020/21])[Dimostrare che non esiste alcun numero naturale $n in NN$ tale che l'equazione $z^n = 1 - i sqrt(3)$ ammetta una soluzione immaginaria pura $z = i y$ ($y in RR without {0}$).]

#dimostrazione(titolo: [Dimostrazione (assenza di soluzioni immaginarie pure per $z^n = 1 - i sqrt(3)$)])[
  Supponiamo per assurdo che esistano $n in NN$ e $y in RR without {0}$ tali che $(i y)^n = 1 - i sqrt(3)$. Possiamo escludere tale uguaglianza sia per via trigonometrica sia per una via algebrica immediata:

  1. *Verifica tramite gli argomenti (forma esponenziale):* scriviamo entrambi i membri in forma polare. Poiché $1 - i sqrt(3)$ giace nel IV quadrante con modulo $2$ e argomento $-pi/3$, si ha $1 - i sqrt(3) = 2 e^(-i pi/3)$; d'altra parte $z = i y$ ha modulo $|y| > 0$ e argomento $+pi/2$ (se $y > 0$) oppure $-pi/2$ (se $y < 0$). Uguagliando gli argomenti di $z^n = 1 - i sqrt(3)$ modulo $2 pi$ segue:
     $
       plus.minus n pi / 2 = - pi / 3 + 2 k pi quad (k in ZZ) <==> plus.minus 3 n = -2 + 12 k.
     $
     Questa congruenza è impossibile in $ZZ$: il membro sinistro $plus.minus 3 n$ è divisibile per $3$, mentre $-2 + 12 k$ dà resto $1$ (ossia $-2$) nella divisione per $3$.

  2. *Via rapida algebrica:* per qualunque $y in RR$, la potenza $(i y)^n = i^n y^n$ è *reale* se $n$ è pari (poiché $i^(2k) = (-1)^k$) oppure *immaginaria pura* se $n$ è dispari (poiché $i^(2k+1) = (-1)^k i$); invece $1 - i sqrt(3)$ ha sia parte reale $1 != 0$ sia parte immaginaria $-sqrt(3) != 0$.

  Non esiste quindi alcun $n in NN$ per cui $z^n = 1 - i sqrt(3)$ abbia soluzioni immaginarie pure.
]

// ============================================================
== Teorema Fondamentale dell'Algebra
// ============================================================

Ogni equazione di secondo grado $a x^2 + b x + c = 0$ si fattorizza in $CC$ come $a(x - x_1)(x - x_2)$; se $a, b, c in RR$ e $Delta < 0$, le due radici sono *complesse coniugate* (mentre per coefficienti in $CC$ in generale non lo sono). Il Teorema Fondamentale dell'Algebra estende questo risultato a polinomi di grado qualunque: in $CC$ ogni polinomio si spezza completamente in fattori lineari, e di conseguenza su $RR$ ogni polinomio si fattorizza in fattori di primo grado (corrispondenti alle radici reali) e fattori quadratici irriducibili con $Delta < 0$ (corrispondenti alle coppie di radici complesse coniugate).

*Definizione 8.7.1 (Molteplicità).* Dato un polinomio $P_n (z)$ di grado $n$, se $P_n (z) = (z - z_0)^k Q_(n-k)(z)$ con $Q_(n-k)(z_0) != 0$, si dice che $z_0$ è radice di *molteplicità $k$*.

=== Enunciato del Teorema Fondamentale dell'Algebra
*(a) Fattorizzazione in $CC$:* ogni polinomio $P_n (z)$ di grado $n$ a coefficienti in $CC$ si fattorizza come $P_n (z) = a_n (z - z_1)^(m_1) dots.c (z - z_d)^(m_d)$ con $m_1 + dots.c + m_d = n$. \
*(b) Numero di radici in $CC$:* $P_n (z) = 0$ ha esattamente $n$ soluzioni complesse contate con molteplicità. \
*(c) Fattorizzazione in $RR$:* se $P_n (x)$ ha coefficienti reali, si fattorizza su $RR$ come:
$ P_n (x) = a_n (x - x_1)^(h_1) dots.c (x - x_r)^(h_r) (x^2 + p_1 x + q_1)^(k_1) dots.c (x^2 + p_s x + q_s)^(k_s), $
dove ogni fattore quadratico ha $Delta = p_i^2 - 4 q_i < 0$ e $sum h_i + 2 sum k_j = n$. \
*(d) Radici coniugate:* se $P_n (x)$ ha coefficienti reali e $z = a + i b$ ($b != 0$) è radice di molteplicità $k$, anche $overline(z) = a - i b$ è radice di molteplicità $k$.

#dimostrazione(titolo: [Dimostrazione (Punti (c) e (d) a partire da (a))])[
  1. *Simmetria delle radici coniugate `(d)`:* sia $P_n (x) = sum_(j=0)^n a_j x^j$ con coefficienti reali $a_j in RR$ (dunque $overline(a_j) = a_j$). Per le proprietà del coniugio rispetto a somma e prodotto vale $overline(P_n (z)) = P_n (overline(z))$; pertanto se $z_k = a + i b$ ($b != 0$) è radice ($P_n (z_k) = 0$), anche $overline(z_k)$ è radice.
  2. *Costruzione dei fattori quadratici reali `(c)` e uguaglianza delle molteplicità:* accoppiando i due fattori lineari complessi coniugati corrispondenti a $z_k$ e $overline(z_k)$ si ottiene un polinomio reale irriducibile (con $Delta/4 = -b^2 < 0$):
     $
       Q_2 (x) = (x - z_k)(x - overline(z_k)) = x^2 - 2 a x + (a^2 + b^2) in RR[x].
     $
     Dividendo $P_n (x)$ per $Q_2 (x)$, il quoziente $R_(n-2)(x)$ ha anch'esso coefficienti reali: iterando il ragionamento per induzione su $R_(n-2)$ si deduce che ogni fattore $Q_2 (x)$ compare con la stessa potenza $m$, quindi $z_k$ e $overline(z_k)$ hanno la medesima molteplicità $m$.

  Raggruppando tutte le coppie coniugate e lasciando lineari le radici reali si ottiene la fattorizzazione su $RR$.
]

#esempio(titolo: "Esempio: costruzione di polinomi di grado minimo")[
  Costruiamo i polinomi di grado minimo aventi le radici $z_1 = 1 + i$ (semplice), $z_2 = 2$ (semplice) e $z_3 = 4 i$ (doppia):
  - *A coefficienti in $CC$ (grado 4):* bastano i fattori corrispondenti alle radici date:
    $
      P_1 (z) = (z - (1 + i))(z - 2)(z - 4i)^2.
    $
  - *A coefficienti in $RR$ (grado 7):* per il punto (d) occorre includere anche i coniugati $overline(z_1) = 1 - i$ (semplice) e $overline(z_3) = -4i$ (doppia), raggruppando ciascuna coppia coniugata:
    $
      P_2 (x) = (x^2 - 2x + 2)(x - 2)(x^2 + 16)^2.
    $
]

Per vedere concretamente come il punto (c) permetta di scomporre su $RR$ polinomi apparentemente irriducibili di grado superiore al secondo, consideriamo il polinomio $P(x) = x^4 + 4$: pur non avendo alcuna radice reale ($x^4 + 4 >= 4 > 0$ ovunque su $RR$), non è irriducibile su $RR$! Risolvendo in $CC$ l'equazione $z^4 = -4 = 4 (cos pi + i sin pi)$, troviamo quattro radici semplici di modulo $root(4, 4) = sqrt(2)$ e argomenti $theta_k = pi/4 + (k pi)/2$ ($k = 0, 1, 2, 3$):
$
  z_0 = 1 + i, quad z_1 = -1 + i, quad z_2 = -1 - i, quad z_3 = 1 - i.
$
Poiché $z_3 = overline(z_0)$ e $z_2 = overline(z_1)$, accoppiando ciascuna radice con la propria coniugata otteniamo due fattori quadratici reali irriducibili con $Delta < 0$:
$
  (x - (1 + i))(x - (1 - i)) &= (x - 1)^2 + 1 = x^2 - 2x + 2, \
  (x - (-1 + i))(x - (-1 - i)) &= (x + 1)^2 + 1 = x^2 + 2x + 2,
$
quindi su $RR$ vale la fattorizzazione esatta $x^4 + 4 = (x^2 - 2x + 2)(x^2 + 2x + 2)$.

// ============================================================
== Tecniche Risolutive per Equazioni e Luoghi
// ============================================================

Davanti a un'equazione o disequazione nel piano complesso, la scelta più importante si fa prima ancora di iniziare i conti: capire se conviene scrivere $z = x + i y$ (forma algebrica) oppure $z = rho e^(i theta)$ (forma esponenziale). Quando compaiono insieme $z$ e $overline(z)$, parti reali/immaginarie o disequazioni geometriche, la forma algebrica traduce subito il problema in equazioni cartesiane sul piano $(x, y)$; quando compaiono potenze alte o si confrontano moduli e argomenti, risulta più efficace la forma esponenziale.

#mappa-decisionale([Scelta della rappresentazione in $CC$])[
  - *Forma algebrica $z = x + i y$:* quando compaiono insieme $z, overline(z), Re z, Im z$ o per disegnare luoghi geometrici nel piano di Gauss (es. cerchi e semipiani).
  - *Forma trigonometrica/esponenziale $z = rho e^(i theta)$:* per potenze elevate, radici $n$-esime, equazioni omogenee nei moduli o trasformazioni di settori circolari.
  - *Sostituzione ausiliaria / annullamento del prodotto:* per biquadratiche ($t = z^2$) o equazioni fattorizzate.
]

Più nel dettaglio, per evitare conti misti inutilmente macchinosi conviene seguire questa regola d'oro:
- *Equazioni con somme o parti reali/immaginarie:* quando compaiono addizioni tra termini eterogenei ($z^2 + overline(z) = 1$, $|z - z_0| = R$, $Im(z overline(w)) = 0$), porre $z = x + i y$ traduce subito il problema in un sistema reale su $(x, y)$ (ricordando che $Im$ estrae il *numero reale* $y$ e mai $i y$, così un luogo come $Im((x + i y)(a - i b)) = 0$ si riduce direttamente alla retta reale $a y - b x = 0$).
- *Equazioni omogenee con prodotti, quozienti e potenze:* quando compaiono solo $z$, $overline(z)$ e $|z|$ moltiplicati tra loro ($z^4 = 16 i overline(z)^2$, $z^n = w$), usare $z = rho e^(i theta)$ (e controllare sempre separatamente $z = 0$) separa immediatamente il problema in un'equazione reale sui moduli $rho > 0$ e una congruenza sugli argomenti modulo $2 pi$.

Un'applicazione molto richiesta alle prove scritte riguarda infine lo studio dell'immagine di insiemi tramite la mappa $w = z^n$: poiché $|w| = |z|^n$ e $op("arg") w = n op("arg") z$, un *settore circolare* $S = {z = r e^(i theta) : r_1 <= r <= r_2, space alpha <= theta <= beta}$ viene distorto radialmente elevando i raggi alla potenza $n$ ($r_1^n <= |w| <= r_2^n$) e ampliato angolarmente di un fattore $n$ moltiplicando gli angoli per $n$ ($n alpha <= Theta <= n beta$). Ad esempio, sotto la trasformazione $w = z^3$, il quarto di corona circolare ${z : 1 <= |z| <= 2, space 0 <= theta <= pi/2}$ diventa l'insieme ${w : 1 <= |w| <= 8, space 0 <= Theta <= (3pi)/2}$, cioè tre quarti della corona di raggi $1$ e $8$.

#block(breakable: false)[
  #align(center)[
    #cetz.canvas(length: 1.0cm, {
      import cetz.draw: *
      let r1 = 0.85
      let r2 = 1.70
      merge-path(fill: c-fluido, stroke: 1.25pt + c-norm, {
        line((r1, 0), (r2, 0))
        arc((r2, 0), start: 0deg, stop: 90deg, radius: r2)
        line((0, r2), (0, r1))
        arc((0, r1), start: 90deg, stop: 0deg, radius: r1)
      })
      line((-0.55, 0), (2.25, 0), stroke: 0.7pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.65))
      line((0, -0.55), (0, 2.25), stroke: 0.7pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.65))
      content((2.35, -0.22), text(size: 7.5pt)[$Re z$])
      content((0.35, 2.22), text(size: 7.5pt)[$Im z$])
      content((r1, -0.24), text(size: 7pt)[$1$])
      content((r2, -0.24), text(size: 7pt)[$2$])
      content((0.95, 0.95), text(size: 7.5pt, weight: "bold", fill: c-norm)[$S$])

      line((2.75, 0.75), (4.15, 0.75), stroke: 1.1pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.8))
      content((3.45, 1.1), text(size: 8.5pt, weight: "bold")[$w = z^3$])

      let cx = 6.4
      let cy = 0.45
      let w1 = 0.45
      let w2 = 1.65
      merge-path(fill: c-fluido, stroke: 1.25pt + c-vel, {
        line((cx + w1, cy), (cx + w2, cy))
        arc((cx + w2, cy), start: 0deg, stop: 270deg, radius: w2)
        line((cx, cy - w2), (cx, cy - w1))
        arc((cx, cy - w1), start: 270deg, stop: 0deg, radius: w1)
      })
      line((cx - 2.0, cy), (cx + 2.15, cy), stroke: 0.7pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.65))
      line((cx, cy - 2.0), (cx, cy + 2.1), stroke: 0.7pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.65))
      content((cx + 2.28, cy - 0.22), text(size: 7.5pt)[$Re w$])
      content((cx + 0.42, cy + 2.05), text(size: 7.5pt)[$Im w$])
      content((cx + w1 + 0.08, cy - 0.24), text(size: 7pt)[$1$])
      content((cx + w2 + 0.08, cy - 0.24), text(size: 7pt)[$8$])
      content((cx - 0.85, cy + 0.75), text(size: 7.5pt, weight: "bold", fill: c-vel)[$w(S)$])
    })
  ]
  #dida[Azione della mappa $w = z^3$: i raggi vengono elevati al cubo ($[1, 2] |-> [1, 8]$) e gli argomenti triplicati ($[0, pi/2] |-> [0, (3pi)/2]$).]
]

#esempio(titolo: [Esempi riepilogativi di equazioni e luoghi in $CC$])[
  1. *Forma algebrica ($Re, Im, |dot|$):* risolviamo $2 Re(z(1 + i)) + z overline(z) = 0$ ponendo $z = x + i y$: poiché $z(1+i) = (x - y) + i(x + y)$ e $z overline(z) = x^2 + y^2$, si ottiene:
     $
       2(x - y) + x^2 + y^2 = 0 <==> (x + 1)^2 + (y - 1)^2 = 2,
     $
     ossia la circonferenza di centro $(-1, 1)$ e raggio $sqrt(2)$. Analogamente, il sistema nel piano di Gauss:
     $
       cases(
         |2 - z - 3i| <= 5,
         Re z + Im z <= 0
       )
       <==>
       cases(
         (x - 2)^2 + (y + 3)^2 <= 25,
         x + y <= 0
       )
     $
     descrive la porzione del cerchio chiuso di centro $(2, -3)$ e raggio $5$ contenuta nel semipiano inferiore $x + y <= 0$.
  2. *Forma esponenziale:* risolviamo $z^3 = i overline(z)^3$. Scrivendo $z = rho e^(i theta)$ (e separando il caso $rho = 0$, che dà la soluzione $z = 0$):
     $
       rho^3 e^(i 3 theta) = rho^3 e^(i (pi/2 - 3 theta)) ==> 3 theta = pi/2 - 3 theta + 2 k pi ==> theta_k = pi/12 + (k pi)/3 quad (k = 0, dots, 5),
     $
     che rappresenta $6$ semirette uscenti dall'origine angolate di $pi/3$.
  3. *Annullamento del prodotto:* in $abs(overline(z) - 4/z)(z^3 - 27 i) = 0$ (con condizione di esistenza $z != 0$), o si annulla il primo fattore ($overline(z) z = 4 <==> |z|^2 = 4$, circonferenza di centro $0$ e raggio $2$), oppure il secondo ($z^3 = 27 i$, che fornisce le tre radici cubiche $z_k = 3 e^(i (pi/6 + (2 k pi)/3))$ per $k = 0, 1, 2$).
]

=== Svolgimento guidato: equazione di 2° grado a coefficienti complessi e luoghi composti

Quando un'equazione quadratica $a z^2 + b z + c = 0$ possiede coefficienti *non reali*, non si applica più la simmetria delle radici coniugate: la formula risolutiva vale ancora formalmente in $CC$, ma il discriminante $Delta = b^2 - 4 a c$ risulta un numero complesso di cui occorre estrarre le *due radici quadrate complesse* (opposte tra loro). Vediamo tutti i passaggi sull'equazione:
$
  z^2 - (3 + 4i) z + (-1 + 5i) = 0.
$
1. *Calcolo del discriminante:*
   $
     Delta = (3 + 4i)^2 - 4(-1 + 5i) = (9 - 16 + 24i) + (4 - 20i) = -3 + 4i.
   $
2. *Estrazione delle radici quadrate $w^2 = -3 + 4i$ per via algebrica:* poiché $-3 + 4i$ non ha un angolo notevole immediato, poniamo $w = u + i v$ ($u, v in RR$) e imponiamo il sistema equivalente (uguagliando parte reale, parte immaginaria e moduli):
   $
     cases(
       u^2 - v^2 = -3,
       2 u v = 4,
       u^2 + v^2 = sqrt((-3)^2 + 4^2) = 5.
     )
   $
   Sommando la prima e la terza equazione si ottiene $2 u^2 = 2 ==> u = plus.minus 1$; sottraendole si ha $2 v^2 = 8 ==> v = plus.minus 2$. Dalla condizione $2 u v = 4 > 0$ deduciamo che $u$ e $v$ sono *concordi*, quindi le due radici quadrate di $Delta$ sono $w = plus.minus (1 + 2i)$.
3. *Determinazione delle due soluzioni:* inserendo $plus.minus (1 + 2i)$ nella formula quadratica otteniamo:
   $
     z_(1,2) = frac(3 + 4i plus.minus (1 + 2i), 2) ==> z_1 = frac(4 + 6i, 2) = 2 + 3i, quad quad z_2 = frac(2 + 2i, 2) = 1 + i.
   $
Si osservi che $z_1$ e $z_2$ non sono tra loro coniugate proprio perché i coefficienti dell'equazione iniziale non appartengono a $RR$.

In modo simile, quando si vuole rappresentare graficamente un insieme misto definito tramite moduli e argomenti, come:
$
  E = { z in CC without {0} : 1 <= |z - i| <= 2, quad pi/4 <= op("arg")(z) <= (3pi)/4 },
$
si osserva che $E$ è l'intersezione tra la corona circolare centrata in $i$ di raggi $1$ e $2$ e il settore angolare aperto verso l'alto compreso tra le semirette a $45 degree$ e $135 degree$.

Un ultimo accorgimento cruciale in forma esponenziale riguarda la presenza simultanea di potenze e del coniugato, come nell'equazione:
$
  z^3 = 8 i overline(z).
$
L'errore più frequente consiste nel dividere subito per $|z|$ dimenticando la soluzione nulla $z = 0$ (che soddisfa banalmente $0 = 0$). Separato invece $z = 0$, per $z != 0$ poniamo $z = rho e^(i theta)$ con $rho > 0$ e $overline(z) = rho e^(-i theta)$, sfruttando $8 i = 8 e^(i pi/2)$:
$
  rho^3 e^(i 3 theta) = 8 rho e^(i(pi/2 - theta)) <==> cases(
    rho^3 = 8 rho quad (rho > 0) ==> rho^2 = 8 ==> rho = 2 sqrt(2),
    3 theta = pi/2 - theta + 2 k pi quad ==> theta_k = pi/8 + (k pi)/2 quad (k = 0, 1, 2, 3).
  )
$
L'equazione possiede dunque *cinque* soluzioni distinte nel piano di Gauss: l'origine $z = 0$ e i quattro vertici del quadrato di raggio $2 sqrt(2)$ centrato nell'origine con angoli $pi/8, (5pi)/8, (9pi)/8, (13pi)/8$.

=== Equazioni biquadratiche mediante sostituzione ausiliaria

Quando un'equazione polinomiale di grado $4$ (o $2n$) contiene soltanto potenze pari di $z$, la sostituzione ausiliaria $w = z^2$ spezza la risoluzione in due passi semplicissimi: prima un'equazione di secondo grado in $w$, poi l'estrazione delle radici quadrate di ciascun valore trovato. Risolviamo ad esempio:
$
  z^4 + 2 z^2 + 4 = 0.
$
1. Posto $w = z^2$, l'equazione diventa $w^2 + 2 w + 4 = 0$, con discriminante reale $Delta = 4 - 16 = -12 < 0$, da cui due soluzioni coniugate:
   $
     w_1 = -1 + i sqrt(3) = 2 e^(i (2pi)/3), quad quad w_2 = -1 - i sqrt(3) = 2 e^(-i (2pi)/3).
   $
2. Estraendo ora le due radici quadrate complesse di $w_1$ (modulo $sqrt(2)$, argomenti $(pi)/3 + k pi$) e le due di $w_2$ (modulo $sqrt(2)$, argomenti $-(pi)/3 + k pi$, per $k = 0, 1$), otteniamo tutte e quattro le radici dell'equazione iniziale:
   $
     z_(0,1) = plus.minus sqrt(2) e^(i pi/3) = plus.minus sqrt(2) (1/2 + i sqrt(3)/2),
     quad quad
     z_(2,3) = plus.minus sqrt(2) e^(-i pi/3) = plus.minus sqrt(2) (1/2 - i sqrt(3)/2).
   $
Si osservi ancora una volta la simmetria prevista dal Teorema Fondamentale dell'Algebra: poiché i coefficienti di $z^4 + 2 z^2 + 4 = 0$ sono reali, le quattro soluzioni si organizzano in due coppie di numeri complessi coniugati disposte su una circonferenza di raggio $sqrt(2)$.

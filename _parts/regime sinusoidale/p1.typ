#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Regime sinusoidale

A differenza delle reti stazionarie, in cui $i_C = C dif v \/ dif t = 0$ e $v_L = L dif i \/ dif t = 0$, nei regimi variabili nel tempo induttori e condensatori intervengono attivamente. Tra le evoluzioni temporali rivestono importanza centrale le _grandezze periodiche_ e quelle _sinusoidali_.

#domanda-esame(numero: 14)[Da una forma d'onda periodica: periodo, frequenza, valor medio e valore efficace.]
== Grandezze periodiche nel tempo

Una funzione $a (t)$ si dice *periodica* di *periodo* $T$ (in $"s"$) se $a (t_0 + T) = a (t_0)$ per ogni $t_0$; al periodo è associata la *frequenza* $f = 1 \/ T$ (in $"Hz"$). Il *valor medio* sul periodo $T$ è dato da:

$ a_"ave" = 1 / T integral_(t_0)^(t_0 + T) a (t) dif t $

Geometricamente $a_"ave"$ è l'area algebrica sottesa in un periodo divisa per $T$ (per segnali a tratti si calcola sommando le aree elementari). Le funzioni periodiche con $a_"ave" = 0$ sono dette *funzioni alternate*; per caratterizzarne l'intensità si definisce il *valore efficace* (o _root mean square_, RMS), indicato con la lettera maiuscola $A$:

$ A = sqrt(1 / T integral_(t_0)^(t_0 + T) a (t)^2 dif t) $

Poiché $a (t)^2 gt.eq 0$, il valore efficace è sempre positivo per segnali non nulli e indipendente dall'istante $t_0$.

== Funzioni sinusoidali e valore efficace

In elettrotecnica si impiegano soprattutto *funzioni sinusoidali* della forma $a (t) = A_M sin (omega t + phi)$ (le funzioni coseno vi si riconducono tramite $cos (alpha) = sin (alpha + pi \/ 2)$), dove $A_M$ è l'*ampiezza* (valore di picco), $omega = 2 pi f = 2 pi \/ T$ la *pulsazione* (in $"rad/s"$) e $phi$ l'*angolo di fase*.

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Il grafico confronta tre sinusoidi di ampiezza $A_M = 3$ e diversa fase $phi$. Ogni sinusoide è una _funzione alternata_: le semionde positiva e negativa hanno aree uguali e opposte, quindi $a_"ave" = 0$.
  ],
  [
    #fig-safe(include "../../figs/slide-c3-p1-01.typ") /* figura slide-c3-p1-01, pagina 6: Grafico pulito delle tre sinusoidi di ampiezza $A_M = 3$ su $omega t in [0, 2 pi]$ per $ph */
  ],
)

Per una #ipotesi[grandezza puramente sinusoidale], sostituendo nella definizione di valore efficace l'identità $sin^2 (alpha) = (1 - cos (2 alpha)) \/ 2$ e osservando che $cos (2 omega t + 2 phi)$ ha integrale nullo sul periodo $T$, si ottiene:

$
  A &= sqrt(1 / T integral_(t_0)^(t_0 + T) A_M^2 sin^2 (omega t + phi) dif t)
    = sqrt(A_M^2 / (2 T) integral_(t_0)^(t_0 + T) (1 - cos (2 omega t + 2 phi)) dif t) \
    &= sqrt(A_M^2 / (2 T) T) = A_M / sqrt(2)
$

Valgono quindi $V = V_M \/ sqrt(2)$ e $I = I_M \/ sqrt(2)$, e la sinusoide si scrive $a (t) = sqrt(2) A sin (omega t + phi)$.

#nota-attenzione(titolo: "Attenzione — Valore efficace di onde non sinusoidali")[La relazione $A = A_M \/ sqrt(2)$ vale solo per sinusoidi pure; per forme d'onda periodiche generiche (quadre, triangolari o a gradini) occorre calcolare $A$ dalla definizione integrale sul periodo $T$.]

#esempio(titolo: "Calcolo su un’onda rettangolare periodica")[
  Per un'onda periodica di periodo $T$ che vale $4 #u("V")$ su $[0, T \/ 4)$ e $0 #u("V")$ su $[T \/ 4, T)$, il valor medio e il valore efficace si ricavano direttamente per aree elementari:
  $ a_"ave" = 1 / T (4 dot T / 4) = 1 #u("V"), wide A = sqrt(1 / T (4^2 dot T / 4)) = 2 #u("V") != 4 / sqrt(2) approx 2.83 #u("V") $
]

== Operazioni sulle sinusoidi

In una #ipotesi[rete lineare con $R$, $L$, $C$ costanti] alimentata da sorgenti sinusoidali di pulsazione $omega$, tutte le grandezze a regime sono sinusoidali di uguale pulsazione $omega$. L'analisi richiede quindi somme algebriche e derivate temporali di sinusoidi isofrequenziali.

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Consideriamo $s (t) = sqrt(2) sin (omega t)$ e $c (t) = sqrt(2) cos (omega t) = sqrt(2) sin (omega t + pi \/ 2)$, entrambe di valore efficace unitario. Applicando la prostaferesi alla somma $r (t) = s (t) + c (t)$, mostrata a lato, risulta $r (t) = 2 sin (omega t + pi \/ 4)$, sinusoide di pulsazione $omega$ e valore efficace $R = sqrt(2) != 1 + 1$.
  ],
  [
    #fig-safe(include "../../figs/slide-c3-p1-02.typ") /* figura slide-c3-p1-02, pagina 9: Grafico pulito su $omega t in [0, 2 pi]$ delle tre curve $s (t)$ (picco $sqrt(2)$ in $pi / */
  ],
)

#block(breakable: false)[
  Analogamente, la derivata temporale di $s (t) = sqrt(2) S sin (omega t)$ (che compare nelle relazioni costitutive di $L$ e $C$) vale:

  $ (dif s) / (dif t) = omega sqrt(2) S cos (omega t) = omega sqrt(2) S sin (omega t + pi / 2) $
]

Sia la somma sia la derivata conservano la pulsazione $omega$ (la derivata moltiplica l'ampiezza per $omega$ e anticipa la fase di $pi \/ 2$). Per evitare il laborioso calcolo trigonometrico diretto, le sinusoidi si rappresentano con vettori rotanti (_metodo simbolico_ di Steinmetz), trasformando le equazioni differenziali in relazioni algebriche complesse.

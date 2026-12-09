#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Numeri complessi e fasori

Il *metodo simbolico* associa alle grandezze sinusoidali isofrequenziali dei numeri complessi, trasformando le equazioni differenziali di rete in equazioni algebriche. Nel piano complesso di Argand-Gauss un numero complesso $overline(z)$ si esprime in *forma cartesiana* o in *forma polare* (esponenziale):

$ overline(z) = a + j b = |overline(z)| e^(j theta) = |overline(z)| (cos theta + j sin theta) $

dove $j = sqrt(-1)$ è l'unità immaginaria, $a = Re [overline(z)] = |overline(z)| cos theta$ è la parte reale, $b = Im [overline(z)] = |overline(z)| sin theta$ è la parte immaginaria, $|overline(z)| = sqrt(a^2 + b^2)$ è il modulo e $theta = arctan (b \/ a)$ è l'argomento (aggiungendo $plus.minus pi$ quando $a < 0$, così da collocare $theta$ nel quadrante corretto).

Un punto che ruota attorno all'origine con pulsazione $omega$ e posizione iniziale $phi$ è descritto dal vettore rotante $overline(z) (t) = F_M e^(j (omega t + phi))$, la cui proiezione sull'asse immaginario coincide con la funzione sinusoidale $f (t) = F_M sin (omega t + phi) = Im [overline(z) (t)]$. Ricordando che $F_M = sqrt(2) F$, si può separare la dipendenza temporale:

$ f (t) = Im [sqrt(2) F e^(j phi) e^(j omega t)] $

In una #ipotesi[rete lineare isofrequenziale] tutti i vettori ruotano alla stessa velocità angolare $omega$; il fattore $e^(j omega t)$ è comune a tutte le grandezze e può essere sottinteso. Si definisce *fasore* della funzione $f (t)$ il numero complesso stazionario:

$ overline(F) = F e^(j phi) = F (cos phi + j sin phi) $

il cui modulo coincide con il _valore efficace_ $F$ e il cui argomento coincide con la fase iniziale $phi$ della sinusoide.

#nota-attenzione(titolo: "Attenzione — Modulo del fasore in valore efficace")[Il modulo del fasore è il valore efficace $F = F_M \/ sqrt(2)$ e non l'ampiezza massima $F_M$. Nel passaggio inverso dal dominio fasoriale al tempo da $overline(F) = F e^(j phi)$ occorre quindi reinserire il fattore $sqrt(2)$: $f (t) = sqrt(2) F sin (omega t + phi)$.]

La corrispondenza si estende alla derivata temporale, poiché $dif e^(j omega t) \/ dif t = j omega e^(j omega t)$ e $j = e^(j pi \/ 2)$:

$ (dif f (t)) / (dif t) = Im [sqrt(2) (j omega overline(F)) e^(j omega t)] ==> overline(F)' = j omega overline(F) = omega F e^(j (phi + pi \/ 2)) $

Derivare una grandezza sinusoidale rispetto al tempo equivale dunque, nel dominio fasoriale, a moltiplicare il suo fasore per $j omega$ (moltiplicando il modulo per $omega$ e anticipando la fase di $pi \/ 2$).

== Leggi di Kirchhoff e bipoli in regime sinusoidale

Per la linearità dell'operatore $Im [dot]$, le leggi di Kirchhoff nel dominio del tempo si traducono in somme algebriche di numeri complessi (somme vettoriali nel piano complesso): $sum_k overline(I)_k = 0$ a ogni nodo e $sum_k overline(V)_k = 0$ lungo ogni maglia.

Applicando la regola di derivazione alle equazioni costitutive dei bipoli passivi lineari tempo-invarianti (con la convenzione degli utilizzatori), si ricavano le relazioni fasoriali fondamentali:

- *Resistore*: da $v (t) = R i (t)$ segue $overline(V) = R overline(I)$, quindi $V = R I$ e $phi_V = phi_I$; tensione e corrente sono _in fase_;
- *Induttore*: da $v (t) = L dif i \/ dif t$ segue $overline(V) = j omega L overline(I) = omega L I e^(j (phi_I + pi \/ 2))$, quindi $V = omega L I$ e $phi_V = phi_I + pi \/ 2$; la corrente è _in ritardo_ di $pi \/ 2$ rispetto alla tensione;
- *Condensatore*: da $i (t) = C dif v \/ dif t$ segue $overline(I) = j omega C overline(V)$, cioè $overline(V) = overline(I) \/ (j omega C) = -j \/ (omega C) overline(I)$, quindi $I = omega C V$ e $phi_I = phi_V + pi \/ 2$; la corrente è _in anticipo_ di $pi \/ 2$ rispetto alla tensione.

#block(breakable: false)[
  #table(
    columns: (0.95fr, 1.0fr, 1.25fr, 0.9fr, 1.35fr),
    [*Componente*], [*Nel tempo*], [*Forma fasoriale*], [*Impedenza* $overline(Z)$], [*Sfasamento* $theta$],
    [Resistore $R$], [$v = R i$], [$overline(V) = R overline(I)$], [$R$], [$0$ (in fase)],
    [Induttore $L$], [$v = L dif i \/ dif t$], [$overline(V) = j omega L overline(I)$], [$j omega L$], [$+pi \/ 2$ ($overline(I)$ in ritardo)],
    [Condensatore $C$], [$i = C dif v \/ dif t$], [$overline(V) = display(- j / (omega C)) overline(I)$], [$-j \/ (omega C)$], [$-pi \/ 2$ ($overline(I)$ in anticipo)],
  )
]

#domanda-esame(numero: 15)[Impedenza in forma cartesiana e polare: sfasamento tra tensione e corrente e carattere ohmico-induttivo o ohmico-capacitivo.]
== Impedenza e ammettenza

Le equazioni costitutive dei tre bipoli hanno la medesima struttura algebrica, nota come *legge di Ohm in forma simbolica*:

$ overline(V) = overline(Z) overline(I) $

dove il coefficiente complesso $overline(Z)$ (in $Omega$) è l'*impedenza* del bipolo. In forma cartesiana e polare essa si scrive:

$ overline(Z) = R + j X = Z e^(j theta) $

dove la parte reale $R = Re [overline(Z)] = Z cos theta$ è la *resistenza* e la parte immaginaria $X = Im [overline(Z)] = Z sin theta$ è la *reattanza* ($X_L = omega L > 0$ per l'induttore, $X_C = -1 \/ (omega C) < 0$ per il condensatore). Confrontando le forme polari di $overline(V) = V e^(j phi_V)$ e $overline(I) = I e^(j phi_I)$ si ottiene:

$ overline(Z) = overline(V) / overline(I) = V / I e^(j (phi_V - phi_I)) ==> Z = |overline(Z)| = V / I = sqrt(R^2 + X^2), quad theta = phi_V - phi_I = arctan (X / R) $

Per un #ipotesi[bipolo passivo] ($R gt.eq 0$) l'angolo di sfasamento $theta = phi_V - phi_I$ è compreso in $[-pi \/ 2, pi \/ 2]$ e individua il carattere del carico:

- $X > 0$ ($0 < theta lt.eq pi \/ 2$): carattere *ohmico-induttivo*, la tensione è in anticipo sulla corrente (corrente in ritardo di $theta$ rispetto alla tensione);
- $X < 0$ ($-pi \/ 2 lt.eq theta < 0$): carattere *ohmico-capacitivo*, la corrente è in anticipo di $|theta|$ rispetto alla tensione;
- $X = 0$ ($theta = 0$): carattere *puramente resistivo*, tensione e corrente sono in fase.

Si definisce inoltre l'*ammettenza* $overline(Y)$ (in $"S"$) come il reciproco dell'impedenza:

$ overline(Y) = 1 / overline(Z) = G + j B ==> overline(I) = overline(Y) overline(V) $

con $G$ *conduttanza* e $B$ *suscettanza* (attenzione: se $R, X != 0$ non vale $G = 1 \/ R$ né $B = 1 \/ X$, bensì $G = R \/ (R^2 + X^2)$ e $B = -X \/ (R^2 + X^2)$).

#nota[L'impedenza $overline(Z)$ e l'ammettenza $overline(Y)$ sono operatori complessi, non fasori: non rappresentano grandezze sinusoidali nel tempo, ma il rapporto tra i fasori di tensione e corrente.]

#domanda-esame(numero: 16)[Kirchhoff e partitori in forma fasoriale: correnti in un resistore e in un induttore in parallelo.]
== Collegamenti, partitori e teoremi di rete

Grazie alla natura algebrica di $overline(V) = overline(Z) overline(I)$, le formule di riduzione e partizione delle reti resistive si estendono al regime sinusoidale sostituendo alle resistenze le impedenze complesse.

Per impedenze in *serie* (percorse dalla stessa corrente $overline(I)$) la LKT fornisce $overline(V) = sum_k overline(Z)_k overline(I)$, quindi $overline(Z)_"eq" = sum_k overline(Z)_k$. Per due impedenze in serie vale il *partitore di tensione*:

$ overline(V)_1 = overline(Z)_1 / (overline(Z)_1 + overline(Z)_2) overline(V), quad overline(V)_2 = overline(Z)_2 / (overline(Z)_1 + overline(Z)_2) overline(V) $

Per impedenze in *parallelo* (soggette alla stessa tensione $overline(V)$) la LKC fornisce $overline(I) = (sum_k 1 \/ overline(Z)_k) overline(V)$, quindi $overline(Y)_"eq" = 1 \/ overline(Z)_"eq" = sum_k 1 \/ overline(Z)_k$. Per due impedenze in parallelo $overline(Z)_"eq" = (overline(Z)_1 overline(Z)_2) \/ (overline(Z)_1 + overline(Z)_2)$ e vale il *partitore di corrente*:

$ overline(I)_1 = overline(Z)_2 / (overline(Z)_1 + overline(Z)_2) overline(I), quad overline(I)_2 = overline(Z)_1 / (overline(Z)_1 + overline(Z)_2) overline(I) $

Nel caso di un *resistore $R$ e un induttore $L$ in parallelo* alimentati da una corrente totale $overline(I)$ (con $overline(Z)_R = R$ e $overline(Z)_L = j omega L$), il partitore di corrente fornisce:

$ overline(I)_R = (j omega L) / (R + j omega L) overline(I), quad overline(I)_L = R / (R + j omega L) overline(I) $

Poiché la tensione ai capi dei due rami è la stessa $overline(V)$, la corrente resistiva $overline(I)_R = overline(V) \/ R$ è in fase con $overline(V)$ mentre la corrente induttiva $overline(I)_L = overline(V) \/ (j omega L) = -j overline(V) \/ (omega L)$ è in ritardo di $pi \/ 2$ rispetto a $overline(V)$ (quindi in quadratura rispetto a $overline(I)_R$). Per la LKC vale $overline(I) = overline(I)_R + overline(I)_L$ come somma vettoriale, sicché i valori efficaci soddisfano $I = sqrt(I_R^2 + I_L^2)$ e non la somma scalare $I_R + I_L$.

Analogamente, per il parallelo di un resistore $R$ e un condensatore $C$ si ha $overline(Y)_"eq" = 1 \/ R + j omega C$ e, razionalizzando, $overline(Z)_"eq" = R \/ (1 + j omega R C) = (R - j omega R^2 C) \/ (1 + omega^2 R^2 C^2)$, che presenta parte immaginaria negativa (carattere ohmico-capacitivo).

In una #ipotesi[rete lineare isofrequenziale] valgono in forma fasoriale anche tutti i teoremi di rete. Il *teorema di Thevenin* sostituisce la sottorete vista dai morsetti $A$–$B$ con il generatore di tensione a vuoto $overline(E)_"th" = overline(V)_(A B, 0)$ in serie all'impedenza equivalente $overline(Z)_"th"$ calcolata a generatori indipendenti spenti. Per più rami in parallelo tra i nodi $A$ e $B$ il *teorema di Millman* fornisce direttamente:

$ overline(V)_(A B) = (sum_k overline(E)_k \/ overline(Z)_k + sum_m overline(A)_m) / (sum_k 1 \/ overline(Z)_k) $

con i segni al numeratore coerenti col verso di $overline(V)_(A B)$ ed escludendo dal denominatore le impedenze in serie ai generatori ideali di corrente.

== Circuiti RL e RC e diagrammi vettoriali

Poiché i fasori sono vettori nel piano complesso, le equazioni di Kirchhoff si visualizzano mediante *diagrammi vettoriali* che mostrano immediatamente moduli e sfasamenti relativi.

#block(breakable: false)[
  Consideriamo un *circuito RL serie* alimentato da un generatore sinusoidale assunto a fase nulla, $overline(E) = E e^(j 0)$. L'impedenza serie vale $overline(Z) = R + j omega L$ e la corrente di maglia è:

  $ overline(I) = overline(E) / (R + j omega L) ==> I = E / sqrt(R^2 + (omega L)^2), quad phi_I = -arctan ((omega L) / R) < 0 $
]

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Le tensioni ai capi dei due bipoli sono $overline(V)_R = R overline(I)$ (in fase con $overline(I)$) e $overline(V)_L = j omega L overline(I)$ (in anticipo di $pi \/ 2$ rispetto a $overline(I)$). Nel diagramma vettoriale a lato i due fasori ortogonali si sommano secondo la LKT $overline(E) = overline(V)_R + overline(V)_L$, evidenziando che la corrente $overline(I)$ è in ritardo di $|phi_I|$ rispetto alla tensione $overline(E)$.
  ],
  [
    #fig-safe(include "../../figs/slide-c3-p2-01.typ") /* figura slide-c3-p2-01, pagina 44: Diagramma vettoriale pulito del circuito RL serie: fasore orizzontale $overline(E)$, fasor */
  ],
)

#block(breakable: false)[
  Consideriamo analogamente un *circuito RC serie* alimentato da $overline(E) = E e^(j 0)$. L'impedenza serie vale $overline(Z) = R - j \/ (omega C)$ e la corrente risulta:

  $ overline(I) = overline(E) / (R - j \/ (omega C)) ==> I = E / sqrt(R^2 + (1 \/ (omega C))^2), quad phi_I = arctan (1 / (omega R C)) > 0 $
]

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Le tensioni parziali sono $overline(V)_R = R overline(I)$ (in fase con $overline(I)$) e $overline(V)_C = -j \/ (omega C) overline(I)$ (in ritardo di $pi \/ 2$ rispetto a $overline(I)$). Il triangolo rettangolo chiuso da $overline(E) = overline(V)_R + overline(V)_C$ mostra che nel circuito ohmico-capacitivo la corrente $overline(I)$ è in anticipo di $phi_I$ rispetto alla tensione $overline(E)$.
  ],
  [
    #fig-safe(include "../../figs/slide-c3-p2-02.typ") /* figura slide-c3-p2-02, pagina 46: Diagramma vettoriale pulito del circuito RC serie: fasore orizzontale $overline(E)$, fasor */
  ],
)

#esempio-esame[Analisi di una rete in regime sinusoidale][
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1.2em,
    align: (left + horizon, center + horizon),
    [
      Nel circuito in regime sinusoidale in figura sono dati $overline(V)_s = j 100 #u("V")$ (valore efficace), $R_1 = 10 #u("Ω")$, $j X_(C 1) = -j 5 #u("Ω")$, $R_2 = 5 #u("Ω")$, $j X_(L 1) = j 2 #u("Ω")$, $R_3 = 4 #u("Ω")$, $j X_(C 2) = -j 2 #u("Ω")$, $R_4 = 8 #u("Ω")$ e $j X_(L 2) = j 5 #u("Ω")$. Si chiede di calcolare: (a) il fasore della corrente $overline(I)_3$ in $R_3$; (b) la potenza attiva $P_4$ assorbita da $R_4$; (c) la potenza attiva $P_s$ erogata da $overline(V)_s$.
    ],
    [
      #fig-safe(include "../../figs/slide-c3-p2-03.typ") /* figura slide-c3-p2-03, pagina 1: Circuito dell'esercizio d'esame (pag. 1 di 03-2 appunti esame) pulito, senza riquadri colo */
    ],
  )

  Riduciamo la rete da destra verso sinistra calcolando le impedenze equivalenti parziali:

  $
    overline(Z)_1 &= R_4 + j X_(C 2) + j X_(L 2) = (8 + j 3) #u("Ω") \
    overline(Z)_2 &= R_3 parallel overline(Z)_1 = (4 (8 + j 3)) / (12 + j 3) = (2.745 + j 0.314) #u("Ω") \
    overline(Z)_3 &= R_2 + j X_(L 1) + overline(Z)_2 = (7.745 + j 2.314) #u("Ω") \
    overline(Z)_(A B) &= R_1 + (j X_(C 1) parallel overline(Z)_3) = (12.881 - j 4.001) #u("Ω")
  $

  Determiniamo la corrente erogata dal generatore tramite la legge di Ohm simbolica e applichiamo due partitori di corrente successivi per ricavare $overline(I)_2$ e $overline(I)_3$:

  $
    overline(I)_s &= overline(V)_s / overline(Z)_(A B) = (j 100) / (12.881 - j 4.001) = (-2.199 + j 7.080) #u("A") = 7.414 angle 107.3 degree #u("A") \
    overline(I)_2 &= (j X_(C 1)) / (j X_(C 1) + overline(Z)_3) overline(I)_s = (3.641 + j 2.682) #u("A") = 4.522 angle 36.4 degree #u("A") \
    overline(I)_3 &= overline(Z)_1 / (overline(Z)_1 + R_3) overline(I)_2 = (2.288 + j 2.126) #u("A") = 3.124 angle 42.9 degree #u("A")
  $

  Per la LKC al nodo superiore di $R_3$ si ottiene la corrente nel ramo di $R_4$, $overline(I)_4 = overline(I)_2 - overline(I)_3 = (1.353 + j 0.556) #u("A") = 1.462 angle 22.3 degree #u("A")$, da cui la potenza attiva dissipata in $R_4$ e la potenza attiva erogata dal generatore in convenzione dei generatori (v. Sez. 3.4):

  $
    P_4 &= R_4 I_4^2 = 17.107 #u("W") \
    P_s &= Re [overline(V)_s overline(I)_s^*] = 708.03 #u("W")
  $
]

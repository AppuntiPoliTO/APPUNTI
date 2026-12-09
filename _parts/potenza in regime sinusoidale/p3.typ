#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Rendimento della linea ed effetti della potenza reattiva

Una linea di trasmissione è modellata in regime sinusoidale mediante un'impedenza serie $overline(Z)_l = R_l + j X_l$, con $R_l = rho L \/ S$. Indicando con $P_"out"$ la potenza attiva assorbita dal carico e con $P_"linea" = R_l I^2$ le perdite per effetto Joule lungo la linea, il bilancio di potenza attiva impone $P_"in" = P_"out" + P_"linea"$, per cui il *rendimento* della linea vale:

$ eta = P_"out" / P_"in" = P_"out" / (P_"out" + P_"linea") = P_"out" / (P_"out" + R_l I^2) $

Poiché la corrente efficace in linea dipende da entrambe le potenze a valle secondo $I = S_"out" \/ V = sqrt(P_"out"^2 + Q_"out"^2) \/ V$, sostituendo nel rendimento si ottiene:

$ eta = P_"out" / (P_"out" + R_l (P_"out"^2 + Q_"out"^2) / V^2) $

A parità di #ipotesi[potenza attiva $P_"out"$ richiesta dal carico e di tensione di alimentazione $V$], un valore elevato di $Q_"out"$ aumenta la corrente in linea, incrementa le perdite $P_"linea"$ e riduce $eta$. Negli impianti industriali prevalgono carichi ohmico-induttivi come i motori ($Q_"out" > 0$): per ridurre le perdite senza modificare la potenza attiva al carico si produce localmente potenza reattiva mediante un condensatore vicino al carico, operazione detta *rifasamento*.

#domanda-esame(numero: 20)[Rifasamento: cosa cambia e cosa resta invariato; calcolo della capacità di rifasamento.]

== Rifasamento con condensatore in parallelo

Per rifasare un carico induttivo che assorbe $P > 0$ e $Q > 0$ con sfasamento $phi > 0$, si collega un condensatore di capacità $C$ in parallelo al carico, mantenendo #ipotesi[invariata la tensione efficace $V$ ai morsetti del carico].

#fig-safe(include "../../figs/slide-c4-p3-01.typ") /* figura slide-c4-p3-01, pagina 12: Due pannelli affiancati: a sinistra triangolo delle potenze ($P$, $Q$, $S$, $phi$), segmen */

#block(breakable: false)[
  #grid(
    columns: (1.25fr, 0.75fr),
    column-gutter: 1.2em,
    align: (left + horizon, center + horizon),
    [
      Il confronto tra le grandezze a valle e a monte del condensatore mostra cosa resta invariato e cosa cambia:
      - sul carico (a valle) restano invariati la tensione $overline(V)$, la corrente $overline(I)$, la potenza attiva $P$ e la potenza reattiva $Q$;
      - la potenza attiva in linea resta invariata ($P' = P$), perché il condensatore ideale non assorbe potenza attiva;
      - a monte del condensatore la potenza reattiva scende a $Q' = Q + Q_C < Q$, poiché $Q_C < 0$;
      - si riducono lo sfasamento ($phi' < phi$, quindi $cos phi' > cos phi$) e la potenza apparente $S' = sqrt(P^2 + Q'^2) < S$;
      - al nodo $overline(I)' = overline(I) + overline(I)_C$, la corrente $overline(I)_C$ (in anticipo di $90 degree$ su $overline(V)$) compensa la componente reattiva di $overline(I)$, riducendo la corrente di linea ($I' = S' \/ V < I$), le perdite $P'_"linea" = R_l I'^2 < P_"linea"$ e aumentando il rendimento.
    ],
    [
      #fig-safe(include "../../figs/fig-c4-rifas-fasori.typ")
    ],
  )
]

#nota-attenzione(titolo: "Attenzione — Potenza attiva invariata")[Il rifasamento non modifica né la potenza attiva $P$ né la corrente $I$ sul carico: agisce solo a monte del condensatore, riducendo $Q'$, la corrente di linea $I'$ e le perdite.]

=== Calcolo della capacità di rifasamento

Noti $V$, $P$ e $Q$ del carico ($tan phi = Q \/ P$) e fissato il fattore di potenza obiettivo $cos phi'$ ($phi' < phi$), dal teorema di Boucherot a monte del condensatore ($P' = P$, $Q' = Q + Q_C$) e da $tan phi' = Q' \/ P' = (Q + Q_C) \/ P$ si ricava la potenza reattiva richiesta al condensatore:

$ Q_C = Q' - Q = P tan phi' - P tan phi = P (tan phi' - tan phi) $

Poiché $phi' < phi$, risulta $Q_C < 0$, coerentemente con la potenza reattiva di un condensatore ideale sotto tensione $V$ alla pulsazione $omega = 2 pi f$:

$ Q_C = V^2 / (|X_C|) sin (- pi / 2) = - omega C V^2 $

Uguagliando le due relazioni si ottiene la capacità di rifasamento:

$ C = (- Q_C) / (omega V^2) = (P (tan phi - tan phi')) / (omega V^2) $

=== Scelta del fattore di potenza obiettivo

Un rifasamento totale ($Q_C = - Q$, $cos phi' = 1$) richiede capacità elevate e rischia il sovrarifasamento al variare del carico. Il valore obiettivo è fissato dalle norme sulla fatturazione in base alle energie attiva $W_P = integral_T P dif t$ (in $"kWh"$) e reattiva $W_Q = integral_T Q dif t$ (in $"kvarh"$) nel periodo $T$. Per la Direttiva 2012/27/UE (Delibera AEEG 180/2013/R/EEL) non si applicano penali se:

$ W_Q lt.eq W_P / 3 ==> tan overline(phi) lt.eq 1 / 3 ==> cos overline(phi) approx 0.95 $

In nessun caso è ammessa l'immissione di potenza reattiva capacitiva in rete ($Q' gt.eq 0$).

#esempio-esame[Rifasamento di due carichi in parallelo][
  #grid(
    columns: (1.15fr, 0.85fr),
    column-gutter: 1.2em,
    align: (left + horizon, center + horizon),
    [
      In regime sinusoidale sono noti $V = 230 #u("V")$, $overline(Z) = (100 + j 150) #u("mΩ")$, $P_1 = 3 #u("kW")$, $cos phi_1 = 0.4$ (induttivo), $P_2 = 5 #u("kW")$, $Q_2 = 6 #u("kvar")$ e $f = 50 #u("Hz")$. Calcolare:
      - (a) il modulo di $overline(I)_T$ prima del rifasamento;
      - (b) la capacità $C$ per rifasare i due carichi a $cos phi' = 0.95$;
      - (c) il modulo di $overline(E)$ con il condensatore inserito.
    ],
    [
      #fig-safe(include "../../figs/slide-c4-p3-02.typ") /* figura slide-c4-p3-02, pagina 1: Circuito d'esame (pag. 1, senza note a mano): ingresso $overline(E)$ a sinistra, impedenza */
    ],
  )

  *(a)* Essendo il carico 1 induttivo ($phi_1 > 0$), si ha $tan phi_1 = tan (arccos (0.4)) = 2.291$ e $Q_1 = P_1 tan phi_1 = 6.874 #u("kvar")$. Per Boucherot sui due carichi in parallelo:

  $
    P_T &= P_1 + P_2 = 8 #u("kW") \
    Q_T &= Q_1 + Q_2 = 12.874 #u("kvar")
  $

  Da $S_T = sqrt(P_T^2 + Q_T^2) = V I_T$ si ricava la corrente totale prima del rifasamento:

  $ I_T = sqrt(P_T^2 + Q_T^2) / V = 65.9 #u("A") $

  *(b)* Con $tan phi_T = Q_T \/ P_T = 1.609$ e $tan phi' = tan (arccos (0.95)) = 0.3287$, la potenza reattiva del condensatore vale $Q_C = P_T (tan phi' - tan phi_T) = - 10.244 #u("kvar")$, da cui con $omega = 2 pi f$:

  $ C = (- Q_C) / (2 pi f V^2) = 616.425 #u("μF") $

  *(c)* Con $C$ inserito si hanno $P' = P_T = 8 #u("kW")$, $Q' = P' tan phi' = 2.629 #u("kvar")$ e $I'_T = sqrt(P'^2 + Q'^2) \/ V = 36.61 #u("A")$. Sull'impedenza di linea $overline(Z) = R + j X = (0.1 + j 0.15) #u("Ω")$ si hanno $P'_l = R (I'_T)^2 = 134.1 #u("W")$ e $Q'_l = X (I'_T)^2 = 201.1 #u("var")$. Per Boucherot al generatore $P_g = P'_l + P' = 8.134 #u("kW")$ e $Q_g = Q'_l + Q' = 2.831 #u("kvar")$, quindi:

  $ E = sqrt(P_g^2 + Q_g^2) / I'_T = 235.228 #u("V") $
]

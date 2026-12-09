#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Flusso utile, f.e.m. e coppia elettromagnetica

Integrando l'induzione al traferro $B_t (alpha)$ su un passo polare di una macchina bipolare ($p = 1$) di raggio $r$ e lunghezza attiva $l$, si ottiene il *flusso magnetico utile* e l'*induzione media* equivalente:
$ Phi_u = r l integral_0^pi B_t (alpha) dif alpha , quad B_(t,"media") = Phi_u / (pi r l) $
Con $Z = N_"cave" z$ conduttori attivi di rotore, la f.e.m. media sul singolo conduttore è $E_c = B_(t,"media") l r omega$. Le spazzole ripartiscono l'avvolgimento in due vie in parallelo da $Z \/ 2$ conduttori in serie, dando $E = (Z \/ 2) E_c = Z / (2 pi) Phi_u omega$. Per una macchina generale con $p$ coppie polari e $a$ coppie di vie in parallelo, introdotta la *costante di avvolgimento* $K$, risulta:
$ E = K Phi_u omega , quad K = Z / (2 pi) p / a $

Dualmentemente, ogni conduttore percorso da corrente $I_c$ subisce la *forza di Lorentz* tangenziale $F = I_c B_t l$, generando la coppia elementare $C_c = B_t l r I_c$. Il *collettore a lamelle* con le spazzole sull'asse neutro inverte la corrente in ciascuna spira al passaggio dove $B_t = 0$, rendendo concordi tutte le coppie elementari. Ripartendo la corrente d'armatura $I_a$ sulle vie in parallelo ($I_c = I_a \/ 2$ per $a = 1$) ed estendendo al caso generale $(p, a)$ si ricava:
$ C = Z B_(t,"media") l r I_a / 2 = Z / (2 pi) Phi_u I_a quad arrow.r.double quad C = K Phi_u I_a $
Nella macchina ideale f.e.m. e coppia condividono la stessa costante ($K_E = K_T = K Phi_u$). Nella realtà vale invece $K_T < K_E$, poiché i *flussi dispersi* (soprattutto nelle spire prossime all'asse neutro) contribuiscono alla f.e.m. indotta ma non producono coppia. Si definisce *coppia nominale* la *coppia continuativa all'albero* erogabile in servizio permanente nel rispetto dei limiti termici.

== Circuito equivalente d'armatura e bilancio di potenza

Raggruppando resistenza, induttanza e f.e.m. mozionale dei conduttori di rotore tra le spazzole e #ipotesi[trascurando le cadute di tensione alle spazzole], il modello dinamico d'armatura è una maglia $R_a$--$L_a$--$E$:
$ v_a (t) = e (t) + R_a i_a (t) + L_a (dif i_a) / (dif t) $
Nel #ipotesi[funzionamento a regime stazionario] ($I_a = "cost"$), risulta $(dif i_a) \/ (dif t) = 0$: l'*induttanza di armatura $L_a$ è ininfluente a regime* e l'equazione si riduce a:
$ V_a = E + R_a I_a $

#fig-safe(include "../../figs/sorgenti-c5-p2-01.typ", caption: [Circuito equivalente d'armatura: simbolo, modello dinamico e modello a regime ($I_a = "cost"$).]) /* figura sorgenti-c5-p2-01, pagina 19: Tre schemi affiancati da sinistra a destra: simbolo dell'armatura con spazzole, tensione V */

Dalle equazioni di f.e.m. e coppia segue l'identità di conversione elettromeccanica ideale:
$ P_"em" = E I_a = K Phi_u I_a omega = C omega $
Le perdite includono le *perdite Joule* $P_(j a) = R_a I_a^2$ (e $P_(j e) = R_e I_e^2$ nell'eccitazione), le *perdite meccaniche* $P_"av"$ e le *perdite nel ferro* $P_"fe"$; queste ultime *si minimizzano laminando rotore e statore*, poiché il rotore ruota in un campo fisso e le cave inducono variazioni locali di flusso anche sullo statore. Sottraendo $P_0 = P_"av" + P_"fe"$ da $P_"em"$ si ottiene la potenza utile all'albero.

La macchina è reversibile e opera nei *quattro quadranti* del piano $(omega, C)$ (equivalente a $(E, I_a)$ a flusso fissato): nei quadranti I e III ($C omega > 0$) lavora da *motore*; nei quadranti II e IV ($C omega < 0$) lavora da *generatore* o *freno* con carico attivo o trascinamento.

#nota-attenzione(titolo: "Attenzione — Convenzione di segno e unità di misura")[
  In $E = K Phi_u omega$ e $P_"em" = C omega$ va sempre usata $omega$ in $"rad/s"$ ($omega = pi n \/ 30$). Con la convenzione da motore ($V_a = E + R_a I_a$), in funzionamento da *generatore* (dinamo) la corrente è uscente ($I_a < 0$), quindi $E = V_a + R_a |I_a| > V_a$.
]

== Tipologie di eccitazione e modello a regime

Nelle macchine ad eccitazione avvolta, il circuito di campo segue $v_e (t) = R_e i_e (t) + L_M (dif i_e) \/ (dif t)$, che a regime diventa $V_e = R_e I_e$.

#figrid(
  [
    La *caratteristica di eccitazione* $Phi_u (I_e)$ è non lineare per la saturazione del ferro. Il *punto nominale* $(I_(e N), Phi_(u N))$ si colloca vicino al ginocchio: oltre tale punto aumentano fortemente $I_e$ e le perdite Joule; al di sotto si opera il *deflussaggio*. In assenza della curva completa si adotta l'#ipotesi[ipotesi di linearità magnetica] $Phi_u = M_n I_e$ con $M_n = Phi_(u N) \/ I_(e N)$.
  ],
  [
    #fig-safe(include "../../figs/sorgenti-c5-p2-02.typ") /* figura sorgenti-c5-p2-02, pagina 25: Grafico della caratteristica di eccitazione Phi_u in funzione di I_e con curva blu saturan */
  ],
  columns: (1.15fr, 0.85fr),
)

Le principali architetture di eccitazione sono:
- *Eccitazione separata avvolta*: armatura e campo hanno alimentatori indipendenti. Fissata $I_e$ ($Phi_u = "cost"$), la coppia a regime è *direttamente proporzionale alla corrente di armatura* $I_a$:
  $ V_e = R_e I_e , quad Phi_u = M I_e , quad V_a = E + R_a I_a , quad E = K Phi_u omega , quad C = K Phi_u I_a = C_r $
- *Magneti permanenti*: priva di circuito di campo (compatta e senza $P_(j e)$), ma a flusso fisso e sensibile alla temperatura; usa le costanti di targa $E = K_E omega$ e $C = K_T I_a$ ($K_T < K_E$ nella realtà).
- *Eccitazione serie*: campo in serie all'armatura ($I_e = I_a$, un solo alimentatore); in zona lineare $Phi_u = M I_a$ e $C = K M I_a^2$. Poiché l'inversione di $I_a$ mantiene positivo il segno della coppia, può operare anche in AC monofase (*motore universale*).
- *Eccitazione derivata*: campo in parallelo all'armatura alla tensione $V_a$, analoga alla separata a tensione costante.

#esempio-esame[Dinamo a corrente continua ad eccitazione separata][
  Una dinamo ad eccitazione separata eroga $I_a = 60 "A"$ a $V_a = 600 "V"$ e $n = 1460 "rpm"$. Rispetto a $P_g$ le perdite sono $P_(j a) = 4% P_g$, $P_(j e) = 1% P_g$, $P_"av" + P_"fe" = 2% P_g$; parametri termici $tau_"th" = 500 "s"$, $C_"th" = 10000 "J/" degree "C"$, $T_"amb" = 40 degree "C"$.

  #lead[*a) Rendimento.*] Con $P_g = V_a I_a = 36000 #u("W")$, le perdite valgono $P_(j a) = 1440 #u("W")$, $P_(j e) = 360 #u("W")$ e $P_"av" + P_"fe" = 720 #u("W")$, per un totale $P_p = 2520 #u("W")$:
  $ eta = P_g / (P_g + P_p) = 36000 / (36000 + 2520) = 0.9346 = 93.46% $

  #lead[*b) Coppia all'asse.*] Essendo l'eccitazione separata, $P_(j e)$ non proviene dall'albero. Con $omega = pi n \/ 30 = 152.89 #u("rad/s")$:
  $ P_"asse" = P_g + P_(j a) + P_"av" + P_"fe" = 38160 #u("W") , quad C_"asse" = P_"asse" / omega = 38160 / 152.89 = 249.59 #u("N m") $

  #lead[*c) Parametri d'armatura.*] Da $P_(j a) = R_a I_a^2$ e dalla relazione da generatore $E = V_a + R_a I_a$:
  $ R_a = P_(j a) / I_a^2 = 1440 / 60^2 = 0.40 #u("Ω") , quad E = 600 + 0.40 dot 60 = 624 #u("V") , quad K Phi_u = E / omega = 624 / 152.89 = 4.08 #u("V s/rad") $

  #lead[*d) Temperatura di regime.*] Con $R_"th" = tau_"th" \/ C_"th" = 500 \/ 10000 = 0.05 #u("°C/W")$ e dissipazione totale $P_p$:
  $ T_"reg" = T_"amb" + R_"th" P_p = 40 + 0.05 dot 2520 = 166 #u("°C") $
]

#nota-esame(titolo: "Quiz d'esame")[
  - *65.* In una macchina DC con architettura ad eccitazione separata la coppia a regime può essere considerata: → _Direttamente proporzionale alla corrente di alimentazione $I_a$_;
  - *67.* La coppia nominale di una macchina DC è definita come: → _Coppia continuativa all'albero_;
]

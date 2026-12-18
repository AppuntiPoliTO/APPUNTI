#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Caratteristiche elettromeccaniche, spunto e stabilità

Le *caratteristiche elettromeccaniche* descrivono il comportamento #ipotesi[a regime stazionario] del motore, legando corrente $I_a (omega)$ e coppia elettromagnetica $C (omega)$ alla velocità angolare $omega$ a tensioni $V_a$ e $V_e$ imposte. Per l'eccitazione separata (o a magneti permanenti), fissato $Phi_u$, da $V_a = K Phi_u omega + R_a I_a$ e $C = K Phi_u I_a$ si ottengono due rette decrescenti:
$
  I_a (omega) &= V_a / R_a - (K Phi_u) / R_a omega \
  C (omega) &= K Phi_u V_a / R_a - (K Phi_u)^2 / R_a omega
$

#figrid(
  [
    Due punti estremi individuano entrambe le rette:
    - *allo spunto* ($omega = 0$, $E = 0$): $I_(a,"sp") = V_a \/ R_a$ e $C_"sp" = K Phi_u I_(a,"sp")$;
    - *a vuoto ideale* ($C = 0$, $I_a = 0$, $E = V_a$): il motore raggiunge la *velocità a vuoto* $omega_0 = V_a \/ (K Phi_u)$.
  ],
  [
    #include "../../figs/sorgenti-c5-p3-01.typ" /* figura sorgenti-c5-p3-01, pagina 5: Caratteristiche lineari C (omega) (rosso) e I_a (omega) (blu) nel piano (omega, C e I_a),  */
  ],

)

Con un carico di coppia resistente $C_r (omega)$ e inerzia $J$, la dinamica dell'albero segue:
$ J (dif omega) / (dif t) = C (omega) - C_r (omega) $
Il *punto di equilibrio a regime* è l'intersezione $C (omega) = C_r (omega)$. La caratteristica del motore ad eccitazione separata è *stabile*: se $C_r$ aumenta ($C_r > C$), si ha $(dif omega) \/ (dif t) < 0$, quindi $omega$ ed $E = K Phi_u omega$ calano, $I_a = (V_a - E) \/ R_a$ cresce e $C$ risale fino al nuovo equilibrio; l'opposto accade se $C_r$ diminuisce.

I *valori nominali* ($V_(a N)$, $I_(a N)$, $V_(e N)$, $Phi_N$, $omega_N$) sono riferiti al tipo di servizio: la *coppia nominale* $C_N$ è la coppia utile continuativa all'albero entro il limite termico, e la *potenza nominale* $P_N = C_N omega_N$ è la potenza meccanica utile all'albero. In condizioni nominali $omega_N = omega_(0 N) - R_a I_(a N) \/ (K Phi_N)$, per cui il calo percentuale di velocità da vuoto a carico coincide con la caduta di tensione relativa sull'armatura:
$ (omega_(0 N) - omega_N) / omega_(0 N) = (R_a I_(a N)) / V_(a N) approx 0.05 div 0.10 $
Le caratteristiche nominali sono quindi molto *ripide*, ma alimentando il motore fermo a tensione nominale la *corrente di spunto* è elevatissima:
$ I_(a,"sp") / I_(a N) = V_(a N) / (R_a I_(a N)) approx 10 div 20 $
Tali sovracorrenti causano sovraccarichi termici e, nei motori a magneti permanenti, rischiano la *smagnetizzazione irreversibile* (limite transitorio $I_"max"$). Per limitare $I_(a,"sp")$ senza convertitori si inserisce un *reostato di avviamento* $R_"avv"$ in serie all'armatura (escluso gradualmente al crescere di $omega$). A $V_a$ costante, una resistenza in serie riduce $I_(a,"sp")$ e $C_"sp"$ lasciando invariata $omega_0$: la regolazione reostatica *ruota* quindi la caratteristica $C (omega)$ attorno a $omega_0$ (cambiandone la pendenza) anziché traslarla, con forti perdite Joule.

Nel motore ad *eccitazione serie* ($I_e = I_a$), in regime lineare ($Phi_u = M I_a$), valgono $E = K_s I_a omega$ e $C = K_s I_a^2$ (con $K_s = K M$ costante di eccitazione serie, in $"N·m/A"^2$, da non confondere con la costante di coppia lineare $K_T$ dell'eccitazione separata): la caratteristica $C (omega)$ è fortemente decrescente (quasi iperbolica), con coppia elevata alle basse velocità (adatta a spunti gravosi) ma tendenza alla *fuga* a vuoto ($C arrow.r 0$, $omega arrow.r infinity$).

== Regolazione della velocità e azionamenti

Esplicitando $omega$ dalla caratteristica elettromeccanica ad eccitazione separata emergono le due leve di regolazione efficiente:
$ omega = V_a / (K Phi_u) - (R_a C) / (K Phi_u)^2 $
- *Regolazione della tensione di armatura*: variando $V_a$ a flusso costante, la pendenza resta invariata e $C (omega)$ subisce una *traslazione parallela*; $omega_0$, $I_(a,"sp")$ e $C_"sp"$ variano proporzionalmente a $V_a$.
- *Regolazione di campo (deflussaggio)*: variando $V_e$ a $V_a$ costante si varia $Phi_u$. Riducendo il flusso ($Phi_1 < Phi_2$), $omega_0 = V_a \/ (K Phi_u)$ cresce, $C_"sp"$ diminuisce e la pendenza si riduce, mentre $I_(a,"sp") = V_a \/ R_a$ non cambia. La regolazione di campo provoca quindi la *roto-traslazione della caratteristica di coppia* $C (omega)$ e la *rotazione della caratteristica di corrente* $I_a (omega)$ attorno al punto fisso $(0, I_(a,"sp"))$. Nei motori a magneti permanenti non è attuabile.

#figure(
 include "../../figs/sorgenti-c5-p3-02.typ" 
) /* figura sorgenti-c5-p3-02, pagina 14: Due grafici affiancati per regolazione di campo a V_a costante (Phi_1 < Phi_2, rosso per P */

Negli *azionamenti elettrici*, motore, due convertitori DC/DC (armatura ed eccitazione), sensori e microcontrollore operano in *anello chiuso* in due regimi successivi a corrente limite fissata $I_a^*$ (vincolo termico):
+ *Zona a coppia limite costante* ($0 <= omega <= omega_b$): a flusso nominale $Phi_N$ (*pieno flusso*) si regola $V_a$ fino al valore massimo/nominale $V_(a N)$; la coppia limite è costante ($C^* = K Phi_N I_a^*$) e la potenza cresce linearmente. Il limite di tensione definisce la *velocità base* $omega_b$, cioè la *velocità massima raggiungibile dalla macchina a pieno flusso*.
+ *Zona a potenza limite costante* ($omega_b < omega <= omega_"max"$): a $V_a = V_(a N)$ si attua il *deflussaggio*, riducendo il flusso in ragione inversa di $omega$ per mantenere $E = E_(a N)$ costante:
$ Phi_u (omega) = Phi_N omega_b / omega quad arrow.r.double quad C^(**) (omega) = C^* omega_b / omega , quad P^(**) = C^(**) omega = C^* omega_b = "cost" $
A parità di $I_a^*$, la coppia limite decresce iperbolicamente con $omega$ mentre la potenza limite resta costante fino a $omega_"max"$.

#fig-safe(include "../../figs/sorgenti-c5-p3-03.typ", caption: [Campi di regolazione di un azionamento in CC a coppia costante ($0 <= omega <= omega_b$) e a potenza costante in deflussaggio ($omega_b < omega <= omega_"max"$).]) /* figura sorgenti-c5-p3-03, pagina 34: Due grafici impilati con asse comune omega (0, omega_b, omega_max). In alto: inviluppo di  */

Tale inviluppo vale sui *quattro quadranti* (motore e freno nei due sensi) ed equivale a un cambio continuo di velocità, rendendo i motori deflussabili ideali per la trazione elettrica senza cambio meccanico. I motori a *magneti permanenti*, non deflussabili, sono più compatti ed efficienti ma non dispongono della zona a potenza costante oltre $omega_b$.

== Perdite, coppia utile e rendimento

La conversione elettromeccanica comporta quattro contributi di perdita che determinano rendimento e sovratemperatura:
- *perdite Joule d'armatura* $P_(j a) = R_a I_a^2 + Delta V_s I_a$ ($R_a$ riportata a caldo, es. $75 degree "C"$; caduta alle spazzole $Delta V_s approx 1 "V"$, spesso trascurata nei calcoli semplificati) e *di eccitazione* $P_(j e) = R_e I_e^2 = V_e I_e$ (se avvolta);
- *perdite nel ferro* $P_"fe"$: rotazionali sul rotore (e addizionali trasformatoriche sullo statore con alimentazione switching), minimizzate laminando rotore e statore;
- *perdite meccaniche* $P_"av" = P_"attrito" + P_"vent"$, con $P_"attrito" prop omega$ (coppia costante) e $P_"vent" prop omega^3$ (coppia quadratica).

Il *bilancio energetico* e il *rendimento* $eta$ valgono:
$ P_i = P_u + P_(j a) + P_(j e) + P_"fe" + P_"av" , quad eta = P_u / P_i $
Da *motore* $P_i = V_a I_a + P_(j e)$ e $P_u = C_u omega$; da *dinamo* $P_i = P_"mecc" + P_(j e)$ (l'eccitazione è sempre potenza entrante dissipata) e $P_u = V_a I_a$.

#nota-attenzione(titolo: "Attenzione — Potenza nominale, eccitazione e costante di f.e.m.")[
  La potenza nominale $P_N = C_N omega_N$ è sempre la *potenza meccanica utile all'albero*, mai $V_(a N) I_(a N)$: la potenza elettrica totale entrante è $P_N \/ eta_N$, da cui va sottratta $P_(j e)$ per ottenere $V_(a N) I_(a N)$. Inoltre, conviene sempre ricavare $K Phi_u$ dalla f.e.m. ($K Phi_u = E \/ omega$) e non da $C_u \/ I_a$, che risente della corrente a vuoto $I_(a 0)$.
]

Nel funzionamento *a vuoto reale* ($C_u = 0$) il motore assorbe $I_(a 0) > 0$ per coprire le *perdite a vuoto* $P_0 = P_"fe" + P_"av"$. Poiché #ipotesi[le perdite Joule a vuoto $P_(j a 0) = R_a I_(a 0)^2$ sono trascurabili]:
$ P_(a 0) = V_a I_(a 0) approx P_0 = E_0 I_(a 0) = K Phi_u omega'_0 I_(a 0) $
Con $E_0 = V_a - R_a I_(a 0) < V_a$, la *velocità a vuoto reale* $omega'_0 = E_0 \/ (K Phi_u)$ è inferiore a $omega_0$. Assumendo #ipotesi[$P_0$ costante col carico], si definiscono la *coppia a vuoto* $C_0 = K Phi_u I_(a 0) = P_0 \/ omega'_0$ e la *coppia utile* all'albero:
$ P_u = C_u omega = E I_a - P_0 , quad C_u = C - C_0 = K Phi_u (I_a - I_(a 0)) $
La caratteristica utile $C_u (omega)$ trasla verso il basso di $C_0$ e taglia l'asse in $omega'_0 < omega_0$; il fattore di coppia utile $K_T$ risulta dunque inferiore al fattore di f.e.m. $K_E$:
$ K_E = K Phi_u , quad K_T = K Phi_u (I_a - I_(a 0)) / I_a < K_E $

#esempio-esame[Motore in corrente continua ad eccitazione serie][
  Un motore in CC ad eccitazione serie ha dati nominali $V_(a N) = 180 "V"$, $I_(a N) = 100 "A"$, $n_N = 1500 "rpm"$. All'avviamento la corrente è limitata a $I_(a N)$ con un reostato $R_"avv" = 1.571 "Ω"$. Disinserito $R_"avv"$, il motore trascina un carico a $n = 1000 "rpm"$ con $C_u = 80 "N m"$ e $P_0 = 900 "W"$. Parametri termici: $tau_"th" = 900 "s"$, $R_"th" = 0.05 degree "C/W"$, $theta (0) = 0$. Il circuito equivalente a regime è una singola maglia serie con $V_a$, $R_T = R_a + R_e$ (più $R_"avv"$ allo spunto) ed $E = K_s I_a omega$.

  #lead[*a) Resistenza totale $R_T$ e costante $K_s$.*] Allo spunto ($omega = 0$, $E = 0$) la corrente $I_(a N)$ è limitata da $R_T + R_"avv"$:
  $ R_T = V_(a N) / I_(a N) - R_"avv" = 180 / 100 - 1.571 = 0.2290 #u("Ω") $
  A regime nominale $omega_N = pi n_N \/ 30 = 157.08 #u("rad/s")$ ed $E_(a N) = V_(a N) - R_T I_(a N) = 157.1 #u("V")$, da cui:
  $ K_s = E_(a N) / (omega_N I_(a N)) = 157.1 / (157.08 dot 100) = 0.0100 #u("N·m/A²") $

  #lead[*b) Coppia nominale.*] Poiché il testo assegna le perdite a vuoto $P_0 = 900 "W"$ solo per il punto di lavoro a $1000 "rpm"$ (e non a $1500 "rpm"$), qui si calcola la *coppia elettromagnetica* nominale usando il valore non arrotondato di $K_s$ in $C = K_s I_a^2$:
  $ C_N = K_s I_(a N)^2 = 100.013 #u("N·m") $

  #lead[*c) Nuova tensione di armatura.*] A $n = 1000 "rpm"$ ($omega = 104.72 #u("rad/s")$), le perdite $P_0$ danno $C_0 = P_0 \/ omega = 8.594 #u("N·m")$; corrente, f.e.m. e tensione valgono:
  $ I_a = sqrt((C_u + C_0) / K_s) = 94.12 #u("A") , quad E = K_s I_a omega = 98.57 #u("V") , quad V_a = R_T I_a + E = 120.13 #u("V") $

  #lead[*d) Rendimento.*] Con $P_u = C_u omega = 8377.6 #u("W")$ e $P_i = V_a I_a = 11306.1 #u("W")$:
  $ eta = (C_u omega) / (V_a I_a) = 8377.6 / 11306.1 = 74.10% $

  #lead[*e) Sovratemperatura dopo $10 "min"$.*] Le perdite dissipate sono $P_d = P_i - P_u = 2928.6 #u("W")$, quindi $theta_infinity = R_"th" P_d = 146.43 degree "C"$ e dopo $t = 600 #u("s")$:
  $ theta (600) = theta_infinity (1 - e^(-t / tau_"th")) = 146.43 dot (1 - e^(-600 / 900)) = 71.25 degree "C" $
]

#nota-esame(titolo: "Quiz d'esame")[
  - *69.* La velocità base $omega_b$ di una macchina DC è definita come: → _la velocità massima raggiungibile dalla macchina a pieno flusso_;
  - *76.* In una macchina DC la regolazione della velocità tramite il campo provoca: → _la roto-traslazione della caratteristica di coppia e la rotazione della caratteristica di corrente_.
]

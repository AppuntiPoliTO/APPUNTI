#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Riscaldamento e tipi di servizio

== Perdite, limiti termici e modello omogeneo

Durante il funzionamento, una macchina elettrica dissipa una potenza totale $P_d$ dovuta alle perdite Joule ($P_"cu"$), nel ferro ($P_"fe"$) e, nelle macchine rotanti, meccaniche ($P_"av"$), che si converte in calore.

Il riscaldamento è limitato dai materiali più sensibili:
- *Isolanti*: oltre il limite di classe perdono le proprietà dielettriche con rischio di cortocircuito; la vita utile si dimezza ogni $10 degree "C"$ oltre la temperatura nominale.
- *Magneti permanenti*: al crescere della temperatura calano $B_r$ e $H_c$, avvicinando la smagnetizzazione irreversibile sotto elevate correnti di armatura.

Adottiamo #ipotesi[il modello termico omogeneo, che schematizza la macchina come un corpo a temperatura uniforme $theta$ immerso in un ambiente a temperatura costante $theta_a$]. Dati massa $G$, calore specifico $c$, superficie di scambio $S$ e coefficiente di scambio convettivo $k$, il bilancio termico nel tempo $dif t$ è:
$ P_d dif t = c G dif theta + k S (theta - theta_a) dif t $

Introducendo la *sovratemperatura* $Delta theta = theta - theta_a$, la *capacità termica* $C_"th" = c G$, la *resistenza termica* $R_"th" = 1 \/ (k S)$ e la *costante di tempo termica* $tau_"th" = R_"th" C_"th"$, si ottiene:
$ C_"th" (dif Delta theta) / (dif t) + (Delta theta) / R_"th" = P_d $

#figrid(
  [
    L'equazione corrisponde a un circuito RC equivalente dove la tensione rappresenta la temperatura, il generatore $P_d$ le perdite, $C_"th"$ l'accumulo termico e $R_"th"$ lo scambio verso il termostato ambiente $theta_a$.
  ],
  [
    #img-flag("me-c6-p1-01", pagina: 17, src: "page_16_image_4.jpg", kind: "diagram", desc: "Circuito termico equivalente RC a parametri concentrati. A sinistra generatore di corrente verso l'alto $P_d$, nodo superiore con ramo discendente $P_accum$ sul condensatore $C_th$ verso il riferimento inferiore, e ramo destro $P_scamb$ sulla resistenza $R_th$ fino al generatore di tensione ideale $theta_a$ con segno + in alto. Frecce di tensione: $theta (t)$ su $C_th$ e $Delta theta (t)$ su $R_th$ verso sinistra. Etichette in Typst math.")
  ],
)

== Transitori di riscaldamento e raffreddamento

Con perdite $P_d$ costanti a gradino e sovratemperatura iniziale $Delta theta_0 = theta_0 - theta_a$, la soluzione dell'equazione termica vale:
$ Delta theta (t) = Delta theta_0 e^(-t \/ tau_"th") + Delta theta_"reg" (1 - e^(-t \/ tau_"th")), quad Delta theta_"reg" = R_"th" P_d = P_d / (k S) $

Da temperatura ambiente ($theta_0 = theta_a$, cioè $Delta theta_0 = 0$) si ha:
$ theta (t) = theta_a + R_"th" P_d (1 - e^(-t \/ tau_"th")) $

#img-flag("me-c6-p1-02", pagina: 21, src: "page_20_chart_4.jpg", kind: "diagram", caption: [Andamento percentuale di $Delta theta (t)$ durante il riscaldamento in servizio continuo S1.], desc: "Grafico cartesiano del riscaldamento esponenziale con asse orizzontale t e asse verticale Delta theta %. Curva rossa crescente da 0 fino all'asintoto orizzontale tratteggiato al 100% con etichetta $Delta theta_regime = R_th P_d$. Linee tratteggiate evidenziano ($tau_th$, 63%), ($3 tau_th$, 95%) e ($5 tau_th$, 99%). Assi, tacche e formule pulite.")

A $t = tau_"th"$ la sovratemperatura raggiunge il $63%$ del valore asintotico: dal profilo termico di una macchina avviata da temperatura ambiente in servizio S1 si può quindi stimare la *costante di tempo termica* $tau_"th"$. Per $t > 5 tau_"th"$ si supera il $99%$ e si raggiunge la *temperatura di regime termico* $theta_"reg" = theta_a + R_"th" P_d$, limite termico in servizio S1 ($theta_"reg" <= theta_"max"$). Valori tipici di $tau_"th"$ vanno da decine di minuti a poche ore e si riducono con ventilazione forzata.

Nel *raffreddamento* ($P_d = 0$, $Delta theta_0 > 0$), a pari scambio termico, la sovratemperatura decade con la stessa $tau_"th"$ (nei motori *autoventilati* a macchina ferma lo scambio convettivo peggiora, quindi il raffreddamento è più lento: $tau'_"th" > tau_"th"$):
$ Delta theta (t) = Delta theta_0 e^(-t \/ tau_"th") $

== Tipi di servizio normalizzati

La norma CEI EN 60034-1 definisce nove tipi di servizio riferiti a $theta_a = 40 degree "C"$ (in assenza di indicazioni di targa, la potenza nominale è S1).

- *Servizio S1 (continuo)*: carico costante per $t > 5 tau_"th"$ fino al regime termico ($theta_"reg" <= theta_"max"$).
- *Servizio S2 (di durata limitata)*: carico costante per $Delta t_"ON" < 5 tau_"th"$ seguito da riposo $Delta t_"OFF" > 5 tau_"th"$ fino a $theta_a$. La macchina opera in *sovraccarico non ripetitivo* per un periodo limitato (nel limite di smagnetizzazione); imponendo la stessa $Delta theta_"max"$ del servizio S1 a rendimento costante si ottiene la curva di sovraccaricabilità:
  $ P_(u "S2") = P_(u "S1") / (1 - e^(-Delta t_"ON" \/ tau_"th")) > P_(u "S1") $
- *Servizio S3 (intermittente periodico)*: cicli di periodo $T_C = Delta t_P + Delta t_R$ con carico $Delta t_P < 5 tau_"th"$ e riposo $Delta t_R < 5 tau_"th"$ (senza ritorno a $theta_a$), e *duty cycle* $delta = Delta t_P \/ T_C$. Grazie alle pause, la potenza erogabile è *superiore* a quella continuativa S1 (si calcola imponendo a sistema i due tratti esponenziali ON/OFF con picco pari a $theta_"max"$).

#fig-safe(include "../../figs/me-c6-p1-03.typ", caption: [Profili qualitativi di potenza $P (t)$ e temperatura $theta (t)$ nei servizi normalizzati S1 (continuo), S2 (durata limitata con ritorno a $theta_a$) e S3 (intermittente periodico senza ritorno a $theta_a$).])

- *Servizi S4 e S5*: intermittenti periodici con avviamenti ($Delta t_D$, S4) e frenature elettriche ($Delta t_F$, S5); duty cycle $(Delta t_D + Delta t_P) \/ T_C$ e $(Delta t_D + Delta t_P + Delta t_F) \/ T_C$.
- *Servizi S6, S7 e S8*: ininterrotti periodici senza pause; S6 alterna carico e marcia a vuoto, S7 include avviamenti e frenature ($delta = 1$), S8 varia carico e velocità in modo correlato.
- *Servizio S9*: variazioni non periodiche di carico e velocità con sovraccarichi; la sovratemperatura si stima dai valori efficaci $C_"eff"$ e $omega_"eff"$ rispetto al regime S1 a $65 degree "C"$, scalando le perdite Joule nominali $P_(j N) = P_(d N) - P_(d 0)$ col quadrato della coppia e le perdite a vuoto $P_(d 0)$ col quadrato della velocità (nelle slide compare talvolta $P_(d N)$ nel primo termine approssimando $P_(d 0) << P_(d N)$, ma la forma coerente in condizioni nominali impiega $P_(j N)$):
$ Delta theta = (65 degree "C") / P_(d N) [ (C_"eff" / C_N)^2 P_(j N) + (omega_"eff" / omega_b)^2 P_(d 0) ], quad C_"eff" = sqrt((sum_k C_k^2 t_k) / (sum_k t_k)), quad omega_"eff" = sqrt((sum_k omega_k^2 t_k) / (sum_k t_k)) $

#nota-attenzione(titolo: "Attenzione — Perdite nel modello termico")[
  In $R_"th"$ vanno inserite le *perdite totali* $P_d$, mai la potenza utile; a flusso e velocità costanti $P_0 = P_"fe" + P_"av"$ resta fissa e variano le sole perdite Joule.
]

== Esempio d'esame

Applichiamo il modello termico a un caso d'esame su motore in CC a magneti permanenti.

#esempio-esame[Motore in CC a magneti permanenti con transitorio termico][
  Un motore in CC a magneti permanenti con $V_(a N) = 600 #u("V")$, $P_N = 10 #u("kW")$, $n_N = 1500 #u("rpm")$, $eta_N = 90%$ e $R_a = 950 #u("mΩ") = 0.95 #u("Ω")$ raggiunge a regime $theta_m = 75 #u("°C")$ con $theta_a = 25 #u("°C")$. A pari velocità, $R_"th"$ e $P_0$, si applica $V'_a = 620 #u("V")$ per $t = 20 #u("min")$ da $theta_a$ ($tau_"th" = 900 #u("s")$).

  #lead[*a) Corrente di armatura nominale.*] Con $P_"in" = P_N \/ eta_N = 11.111 #u("kW")$:
  $ I_(a N) = P_"in" / V_(a N) = (10 dot 10^3) / (0.90 dot 600) = 18.5185 #u("A") $

  #lead[*b) Perdite Joule di armatura.*] $P_(j a) = R_a I_(a N)^2 = 0.95 dot 18.5185^2 = 325.7888 #u("W")$.

  #lead[*c) Perdite nel ferro e meccaniche.*] $P_0 = P_"in" - P_N - P_(j a) = 785.3224 #u("W")$.

  #lead[*d) Resistenza termica.*] Con $P_d = P_"in" - P_N = 1111.11 #u("W")$:
  $ R_"th" = (theta_m - theta_a) / P_d = (75 - 25) / 1111.11 = 0.0450 #u("°C/W") $

  #lead[*e) Corrente a $V'_a = 620 #u("V")$.*] A velocità e flusso costanti $E_a = V_(a N) - R_a I_(a N) = 582.4074 #u("V")$ non varia:
  $ I'_a = (V'_a - E_a) / R_a = (620 - 582.4074) / 0.95 = 39.5712 #u("A") $

  #lead[*f) Temperatura dopo $20 #u("min")$.*] Con $P'_d = P_0 + R_a (I'_a)^2 = 2272.905 #u("W")$ e $t = 1200 #u("s")$:
  $ theta_"max" = theta_a + P'_d R_"th" (1 - e^(-t \/ tau_"th")) = 100.3198 #u("°C") $
]

#nota-esame(titolo: "Quiz d'esame")[
  - *80.* Dato un profilo di temperatura di una macchina elettrica avviata da temperatura ambiente in servizio S1, è possibile stimarne: → _La costante di tempo termica $tau_"th"$_;
  - *94.* In servizio S2 una macchina elettrica è: → _In sovraccarico non ripetitivo_;
  - *97.* Rispetto alla potenza continuativa, la potenza erogabile in servizio intermittente S3 è: → _Superiore, perché il servizio S3 ha delle pause_;
]

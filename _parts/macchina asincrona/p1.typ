#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Macchina asincrona

La macchina asincrona (*macchina a induzione*) sfrutta il campo magnetico rotante prodotto dallo statore trifase per indurre f.e.m. e correnti nel rotore; la loro interazione genera la coppia motrice solo quando la velocità rotorica differisce da quella del campo.

== Struttura e collegamenti

La macchina ha geometria cilindrica a rotore interno, nucleo laminato a *grani non orientati* (poiché il flusso ruota continuamente) e traferro radiale ridotto.

Lo *statore*, in carcassa alettata, ospita nelle cave un avvolgimento trifase distribuito in rame, separato dal *rotore* laminato (calettato sull'albero) tramite il traferro. Il rotore può essere:
- *avvolto*: trifase con stesso numero di coppie polari $p$ dello statore, accessibile tramite tre anelli e spazzole (grandi potenze e modello didattico);
- *a gabbia di scoiattolo*: sbarre in alluminio pressofuso cortocircuitate da anelli frontali; senza contatti striscianti, economico e robusto, è il più diffuso.

Le cave rotoriche sono inclinate assialmente (*skewing*, circa un passo cava) per *limitare le oscillazioni di coppia*. I sei morsetti di statore ($U_1 - U_2$, $V_1 - V_2$, $W_1 - W_2$) consentono il collegamento a *stella* ($Y$, tensione di fase $V \/ sqrt(3)$) o a *triangolo* ($Delta$, tensione di fase $V$): un motore $230 "V" (Delta) \/ 400 "V" (Y)$ mantiene così la tensione di fase nominale di $230 "V"$.

#fig-safe(include "../../figs/sorgenti-c8-p1-01.typ", caption: [Rotore a gabbia di scoiattolo con sbarre inclinate (*skewing*) e anelli di cortocircuito (sinistra) e morsettiera statorica nei collegamenti a stella $Y$ e a triangolo $Delta$ (destra).])

== Principio di funzionamento e scorrimento

Studiamo un rotore avvolto #ipotesi[con statore alimentato da terna simmetrica a frequenza $f$ e pulsazione $omega = 2 pi f$] in tre passi.

*1. Rotore fermo ($s = 1$) e fasi aperte.* Non circolano correnti nel rotore; lo statore assorbe la sola corrente magnetizzante e la macchina equivale a un *trasformatore trifase a vuoto*. Il flusso utile rotante di picco $hat(Phi)_u$ induce f.e.m. a frequenza $f$:
$ overline(E)_s = j 4.44 N_s^* f hat(Phi)_u, quad overline(E)_r = j 4.44 N_r^* f hat(Phi)_u, quad E_s / E_r = N_s^* / N_r^* $
con $N_s^*$ e $N_r^*$ spire equivalenti di statore e rotore.

*2. Rotore in movimento e fasi aperte.* Il campo statorico ruota alla *velocità di sincronismo* $Omega_s = omega / p$, ovvero $n_s = 60 f / p$ (a $50 "Hz"$: $3000 "rpm"$ per $p = 1$, cioè $2$ poli; $1500 "rpm"$ per $p = 2$; $1000 "rpm"$ per $p = 3$; $750 "rpm"$ per $p = 4$). Alla velocità rotorica $Omega$ ($n$ in $"rpm"$), si definisce lo *scorrimento*:
$ s = (Omega_s - Omega) / Omega_s = (n_s - n) / n_s $
con $s = 0$ al sincronismo ($Omega = Omega_s$) e $s = 1$ a rotore fermo ($Omega = 0$). La velocità relativa $Omega_"sc" = Omega_s - Omega$ dà pulsazione elettrica rotorica $p Omega_"sc" = s omega$ (frequenza $f_r = s f$); indicando con $overline(lambda)_r$ il fasore in *valore efficace* del flusso concatenato ($|overline(lambda)_r| = hat(lambda)_r \/ sqrt(2) = N_r^* hat(Phi)_u \/ sqrt(2)$), la f.e.m. rotorica vale:
$ overline(E)_r = j s omega overline(lambda)_r = j 4.44 N_r^* s f hat(Phi)_u $
La f.e.m. rotorica si annulla per $s = 0$. Un motore a $50 "Hz"$ che gira a carico a $2940 "rpm"$ lavora appena sotto $3000 "rpm"$ e ha quindi $p = 1$ ($2$ poli).

*3. Rotore in movimento con fasi in cortocircuito.* Per $s != 0$ le f.e.m. rotoriche generano correnti simmetriche di frequenza $s f$, *proporzionale allo scorrimento*. La f.m.m. rotorica ruota a $s omega / p$ rispetto al rotore e dunque, rispetto allo statore, a:
$ Omega + (s omega) / p = Omega + (omega - p Omega) / p = omega / p = Omega_s $
Campo statorico e f.m.m. rotorica sono *sincroni* a $Omega_s$ e generano (forza di Lorentz) una coppia continua per ogni $Omega != Omega_s$. Al sincronismo ($s = 0$) f.e.m. e correnti rotoriche si annullano e non si produce coppia: il rotore gira sincrono solo se trascinato.

== Circuito equivalente monofase

Per analogia con il trasformatore, lo statore ha $R_s$, reattanza di dispersione $X_(d s) = omega L_(d s)$ e ramo trasversale ($X_m = omega L_m$), mentre il rotore in cortocircuito ha $R_r$ e $s omega L_(d r)$ a pulsazione $s omega$. Riportando il rotore alle spire statoriche ($N_s^* / N_r^*$) si ha $overline(E)'_r = s overline(E)_s$, $R'_r = R_r (N_s^* / N_r^*)^2$ e $X'_(d r) = omega L_(d r) (N_s^* / N_r^*)^2$. Dividendo per $s$ tensione e impedenza rotoriche si rendono isofrequenziali i due circuiti senza alterare la corrente:
$ overline(I)'_r = (s overline(E)_s) / (R'_r + j s X'_(d r)) = overline(E)_s / (R'_r / s + j X'_(d r)), quad R'_r / s = R'_r + R'_r (1 - s) / s $
Eliminato il trasformatore ideale, $R'_r / s$ assorbe l'intera potenza al traferro: $R'_r$ rappresenta le perdite Joule rotoriche e $R'_r (1 - s) / s$ la potenza elettromeccanica convertita.

#figrid(
  [
    Il circuito completo include $R_"fe"$ in parallelo a $X_m$ per le perdite nel ferro di statore; #ipotesi[le perdite nel ferro di rotore si trascurano] perché allo scorrimento nominale ($s approx 3% - 5%$) si ha $s f << f$. Per la presenza del traferro, la corrente magnetizzante $I_m$ è minore ma *significativa* rispetto a $I_N$ ($30% - 60%$).
  ],
  [
    #fig-safe(include "../../figs/sorgenti-c8-p1-02.typ") /* figura sorgenti-c8-p1-02, pagina 58: Circuito equivalente monofase completo della macchina asincrona: tensione di fase V_s, cor */
  ],
)

#nota-attenzione(titolo: "Attenzione — Traferro e resistenza fittizia")[
  Poiché $I_m$ vale il $30% - 60%$ di $I_N$, la caduta su $R_s$ e $X_(d s)$ a vuoto non è trascurabile e non si può spostare il ramo trasversale ai morsetti di ingresso. Inoltre, $R'_r / s$ assorbe tutta la potenza al traferro, non solo quella meccanica.
]

Il circuito equivalente si estende direttamente al rotore a gabbia.

#nota-esame(titolo: "Quiz d'esame")[
  - *91.* La corrente di magnetizzazione $I_m$ di una macchina asincrona è: → _minore, ma significativa rispetto alla corrente nominale_;
  - *93.* In un motore asincrono, per le correnti di rotore è valida la seguente affermazione: → _hanno frequenza proporzionale allo scorrimento_;
  - *96.* Una macchina asincrona alimentata alla tensione nominale e a $50 "Hz"$, se lavora da motore a carico a $2940 "rpm"$, ha: → _2 poli_.
]

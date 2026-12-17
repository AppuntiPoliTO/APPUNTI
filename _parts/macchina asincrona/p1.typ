#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Macchina asincrona

La *macchina asincrona* (o *a induzione*) è il motore elettrico più diffuso in ambito industriale e opera grazie all'interazione fra il campo magnetico rotante statorico e le correnti da esso indotte nel rotore.

== Struttura costruttiva e collegamenti

Statore fisso e rotore interno sono cilindrici, coassiali e separati da un sottile traferro; entrambi i nuclei sono pacchi di lamierini ferromagnetici a grani non orientati (poiché il flusso ruota nello spazio), alloggiati in una carcassa alettata.

#figrid(
  [
    Sul traferro si affacciano le *cave* per gli avvolgimenti, separate dai *denti*, mentre le parti anulari esterne costituiscono le *corone* (o *gioghi*). Lo statore porta un avvolgimento trifase distribuito a $p$ coppie polari; il pacco rotorico è calettato sull'albero massiccio.
  ],
  [
    #fig-safe(include "../../figs/sorgenti-c8-p1-01.typ") /* figura sorgenti-c8-p1-01, pagina 3: Sezione trasversale di mezza macchina asincrona: tenere corona statore, carcassa con alett */
  ],
)

Il rotore può essere *avvolto* (avvolgimento trifase con lo stesso $p$ dello statore, accessibile tramite tre anelli e spazzole; usato per grandi potenze e in didattica) oppure *a gabbia di scoiattolo* (sbarre in alluminio pressofuso cortocircuitate da due anelli frontali; economico, robusto e senza contatti striscianti). Le cave rotoriche sono inclinate assialmente di circa un passo cava (*skewing*) per limitare le oscillazioni di coppia (_ripple_) dovute alla dentatura.

#figrid(
  [
    I sei capi delle fasi statoriche ($U_1, V_1, W_1$ e $U_2, V_2, W_2$) fanno capo alla morsettiera per il collegamento a *stella* ($Y$, tensione di fase $V \/ sqrt(3)$) o a *triangolo* ($Delta$, tensione di fase $V$). Un motore da $230 "V"$ di fase opera così sia a $400 "V"$ ($Y$) sia a $230 "V"$ ($Delta$).
  ],
  [
    #fig-safe(include "../../figs/sorgenti-c8-p1-02.typ") /* figura sorgenti-c8-p1-02, pagina 16: Morsettiera trifase a 6 morsetti su due file (U1, V1, W1 in alto; W2, U2, V2 in basso): in */
  ],
  columns: (1.25fr, 0.75fr),
)

== Principio di funzionamento e scorrimento

Alimentando lo statore con una terna simmetrica di tensioni a frequenza $f$ ($omega = 2 pi f$), il campo magnetico al traferro ruota alla *velocità di sincronismo*:
$ Omega_s = omega / p, quad n_s = (60 f) / p $
A $50 "Hz"$ essa vale $3000 "rpm"$ ($p = 1$, $2$ poli), $1500 "rpm"$ ($p = 2$, $4$ poli), $1000 "rpm"$ ($p = 3$, $6$ poli) e $750 "rpm"$ ($p = 4$, $8$ poli). Analizziamo per gradi una macchina a rotore avvolto.

*Rotore fermo a fasi aperte.* Con $Omega = 0$ e rotore aperto non circolano correnti rotoriche e lo statore assorbe la sola corrente magnetizzante. Il flusso utile di picco $Phi_u$ induce su entrambi gli avvolgimenti f.e.m. trasformatoriche di pulsazione $omega$, pari a $E_s = 4.44 N_s^* f Phi_u$ ed $E_r = 4.44 N_r^* f Phi_u$: la macchina equivale a un *trasformatore trifase a vuoto* con rapporto $E_s \/ E_r = N_s^* \/ N_r^*$.

*Rotore in movimento a fasi aperte.* Se il rotore ruota a velocità $Omega$ nel verso del campo, si definisce lo *scorrimento*:
$ s = (Omega_s - Omega) / Omega_s = (n_s - n) / n_s $
con $s = 1$ a rotore fermo e $s = 0$ al sincronismo. Da motore a carico $s$ è piccolo ($2%$–$5%$): così $2940 "rpm"$ a $50 "Hz"$ corrisponde a $n_s = 3000 "rpm"$ ($2$ poli). La pulsazione elettrica vista dal rotore è $p (Omega_s - Omega) = s omega$ (frequenza $f_r = s f$), quindi $E_r = 4.44 N_r^* s f Phi_u$.

*Rotore in cortocircuito.* Per $s != 0$ le f.e.m. rotoriche generano correnti trifase di frequenza $s f$ (pulsazione $s omega$). La loro f.m.m. ruota a $s omega \/ p = s Omega_s$ rispetto al rotore e quindi a $Omega + s Omega_s = Omega_s$ rispetto allo statore: campo statorico e f.m.m. rotorica sono sincroni e producono coppia continua per la legge di Lorentz. #ipotesi[Al sincronismo ($Omega = Omega_s$, $s = 0$) f.e.m., correnti rotoriche e coppia sono nulle]: il rotore gira a $Omega_s$ solo se trascinato dall'esterno.

== Circuito equivalente monofase

In analogia con il trasformatore, statore (pulsazione $omega$) e rotore (pulsazione $s omega$) hanno resistenze $R_s$, $R_r$, induttanze di dispersione $L_(d s)$, $L_(d r)$ (flussi che non attraversano il traferro) e induttanza di magnetizzazione $L_m$. Riportando il rotore alle spire di statore con $t = N_s^* \/ N_r^*$ si ha $overline(E)'_r = s overline(E)_s$, $R'_r = t^2 R_r$ e $L'_(d r) = t^2 L_(d r)$. Dividendo per $s$ tensioni e impedenze rotoriche, i circuiti diventano isofrequenziali a parità di $overline(I)'_r$:
$ overline(I)'_r = (s overline(E)_s) / (R'_r + j s omega L'_(d r)) = overline(E)_s / (R'_r / s + j X'_r) $
con $X'_r = omega L'_(d r)$.

#figrid(
  [
    Eliminato il trasformatore ideale, si scompone $R'_r \/ s = R'_r + R'_r (1 - s) \/ s$, dove $R'_r$ modella le perdite Joule di rotore e $R'_r (1 - s) \/ s$ la potenza elettrica convertita in meccanica. Nel circuito completo compare $R_"fe"$ in parallelo a $X_m = omega L_m$ per le perdite nel ferro di statore (quelle di rotore sono trascurabili a carico perché $s f << f$).
  ],
  [
    #fig-safe(include "../../figs/sorgenti-c8-p1-03.typ") /* figura sorgenti-c8-p1-03, pagina 58: Circuito equivalente monofase completo a T della macchina asincrona: a sinistra tensione d */
  ],
)

#nota-attenzione(titolo: "Attenzione — Corrente di magnetizzazione e ramo trasversale")[
  Per la presenza del traferro, la corrente di magnetizzazione $I_m$ è minore della corrente nominale ma significativa ($30%$–$60%$ di $I_N$), ben maggiore che nel trasformatore: la caduta su $R_s$ e $X_s$ a vuoto non è trascurabile e il ramo trasversale non va spostato a monte.
]

Lo stesso circuito vale per il rotore a gabbia, equivalente a un avvolgimento trifase riportato a statore.

#nota-esame(titolo: "Quiz d'esame")[
  - *91.* La corrente di magnetizzazione $I_m$ di una macchina asincrona è: → _Minore, ma significativa rispetto alla corrente nominale_;
  - *93.* In un motore asincrono, per le correnti di rotore è valida la seguente affermazione: → _Hanno frequenza proporzionale allo scorrimento_;
  - *96.* Una macchina asincrona alimentata da rete alla tensione nominale e frequenza di $50 "Hz"$, se lavora da motore e ruota a carico a $2940 "rpm"$, ha: → _2 poli_.
]

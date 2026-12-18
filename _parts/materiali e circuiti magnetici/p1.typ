#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Materiali e circuiti magnetici

Le prestazioni e il costo delle macchine elettriche dipendono dai materiali impiegati per nuclei magnetici, conduttori e isolanti.

== Classificazione magnetica, domini di Weiss e saturazione

I materiali si classificano mediante la *permeabilità magnetica relativa* $mu_r = mu \/ mu_0$, con $mu = B \/ H$ e $mu_0 = 4 pi dot 10^(-7) "H/m"$:
- *diamagnetici* ($mu_r < 1$, $mu_r approx 1$): rame, oro, argento;
- *paramagnetici* ($mu_r > 1$, $mu_r approx 1$): aria, alluminio, molti isolanti;
- *ferromagnetici* ($mu_r >> 1$, tipicamente $10^2 div 10^4$): ferro, cobalto, nickel e relative leghe.

Nei materiali ferromagnetici $mu_r$ dipende dal punto di lavoro: la struttura cristallina è suddivisa in *domini di Weiss* (regioni a magnetizzazione propria separate dai *muri di Bloch*), orientati casualmente a campo nullo. Applicando un campo magnetico $H$, i domini tendono a orientarsi concordemente a $H$ per spostamento dei muri di Bloch e rotazione. Partendo da materiale smagnetizzato ($H = 0$, $B = 0$) si traccia la *curva di prima magnetizzazione* $B (H)$: dopo un tratto ad alta permeabilità si supera il _ginocchio_ e si raggiunge la *saturazione magnetica*, quando tutti i domini sono allineati. #ipotesi[Oltre la saturazione i materiali ferromagnetici si comportano come materiali paramagnetici] ($mu_r -> 1$, pendenza $mu_0$).

== Ciclo di isteresi, materiali dolci e duri

#figrid(
  [
    Riducendo $H$ da $+H_M$ a zero permane un'*induzione residua* $B_r$; per annullarla occorre un campo opposto pari al *campo coercitivo* $-H_c$. In eccitazione alternata simmetrica tra $-H_M$ e $+H_M$ il punto di lavoro percorre il *ciclo di isteresi*: l'area azzurra interna rappresenta l'energia dissipata per unità di volume in un periodo, mentre i due triangoli grigi tratteggiati tra la curva di discesa e l'asse $B$ corrispondono all'energia magnetica restituita dal materiale in fase di diseccitazione. Il luogo dei vertici $(H_M, B_M)$ dei cicli simmetrici al variare dell'ampiezza definisce la *curva normale* $B(H)$ in c.a. (ad esempio, per un lamierino Fe-Si a $50 "Hz"$ la permeabilità relativa $mu_r$ cala da circa $6000$ a $0.3 "T"$ fino a circa $220$ a $1.7 "T"$).
  ],
  [
    #include "../../figs/sorgenti-c2-p1-01.typ" /* figura sorgenti-c2-p1-01, pagina 18: Ciclo di isteresi simmetrico nel piano H-B con curva di prima magnetizzazione dall'origine */
  ],
)

In base all'ampiezza del ciclo i materiali ferromagnetici si dividono in:
- *ferromagnetici dolci* (soft): ciclo stretto, basso $H_c$ ($30 div 100 "A/m"$), elevata permeabilità e basse perdite per isteresi; usati nei nuclei delle macchine (leghe Fe-Si);
- *ferromagnetici duri* (hard): ciclo ampio, elevato $H_c$ e bassa permeabilità; mantengono una forte magnetizzazione anche sotto campi smagnetizzanti e sono adatti alla realizzazione di *magneti permanenti* (ferriti, AlNiCo, SmCo, NdFeB).

== Perdite nel ferro e lamierini magnetici

In un nucleo eccitato in corrente alternata a frequenza $f$ ($omega = 2 pi f$) con induzione di picco $hat(B)$ si manifestano due contributi di perdita:
- *perdite per isteresi* (attriti nei muri di Bloch, formula di Steinmetz con $eta in [1.6, 2.2]$): $p_i = K_i f hat(B)^eta quad ["W/kg"]$;
- *perdite per correnti parassite*: il flusso variabile induce f.e.m. nel nucleo conduttore generando correnti chiuse ortogonali al flusso; per un lamierino sottile di spessore $d$ e resistività $rho$ valgono $p_"cp" = (omega^2 hat(B)^2) / rho dot d^2 / 24 quad ["W/m"^3]$.

Riferite all'unità di massa, le perdite specifiche totali nel ferro valgono:
$ p_"tot" = K_i f hat(B)^eta + K_"cp" f^2 hat(B)^2 quad ["W/kg"] $
Per confrontare i lamierini commerciali si definisce la *cifra di perdita*: la potenza specifica (in $"W/kg"$) dissipata in $1 "kg"$ di lamiera sottoposta a magnetizzazione sinusoidale a $f = 50 "Hz"$ con induzione di picco $hat(B) = 1.5 "T"$.

#figrid(
  [
    Per ridurre le perdite per correnti parassite si aumenta $rho$ aggiungendo silicio e si realizza il nucleo con *lamierini* sottili ($0.35 div 0.65 "mm"$) isolati e disposti #ipotesi[parallelamente al flusso $Phi (t)$], interrompendo i percorsi delle correnti parassite (dipendenza da $d^2$). I lamierini a *grani non orientati* (isotropi, $mu_r approx 10^3$) si impiegano in motori e generatori; quelli a *grani orientati*, ottenuti tramite laminazione a freddo ($mu_r approx 10^4$ lungo la laminazione), sono sfruttati per il pacco lamellare dei trasformatori.
  ],
  [
    #include "../../figs/sorgenti-c2-p1-02.typ" /* figura sorgenti-c2-p1-02, pagina 34: Confronto tra due pacchi lamellari attraversati verticalmente dal flusso Phi(t). A sinistr */
  ],
)

#nota-esame(titolo: "Quiz d'esame")[
  - *11.* La realizzazione di circuiti magnetici per mezzo di lamierini è effettuata per: → _ridurre le perdite per correnti parassite_;
  - *16.* Oltre la saturazione, i materiali ferromagnetici: → _si comportano come materiali paramagnetici_.
]

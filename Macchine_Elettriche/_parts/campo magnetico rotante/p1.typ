#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Campo magnetico rotante

== Struttura e avvolgimenti distribuiti

#figrid(
  [
    Le macchine rotanti in corrente alternata constano di uno *statore* esterno fisso e di un *rotore* interno separati dal *traferro*, entrambi con pacchi di lamierini a *cave*, *denti* e *corone* (gioghi) entro una *carcassa* alettata. Le tre fasi ($U$, $V$, $W$) occupano le cave statoriche: i *tratti attivi* in cava sono affacciati al traferro e realizzano la conversione elettromeccanica, mentre le *connessioni frontali* chiudono le spire generando solo perdite Joule.
  ],
  [
    #img-flag("me-c7-p1-01", pagina: 9, src: "page_8_image_2.jpg", kind: "diagram", desc: "Sezione trasversale di statore e rotore con etichette: Carcassa con alettatura, Corona statore, Dente statore, Cava statore, Corona rotore, Dente rotore, Cava rotore, Albero e Raggio traferro; omettere il frammento troncato «corone = g» in basso a destra.")
  ],
)

== Forza magnetomotrice e vettore spaziale

Assumiamo #ipotesi[traferro di spessore $l_t$ costante, permeabilità del ferro infinita ($mu_r >> 1$) e conduttori puntiformi]. Per circuitazione su una bobina diametrale di $N_1$ spire con corrente $i$, la caduta nel ferro è nulla ($2 H_t l_t = N_1 i$): sulla coordinata angolare $alpha$, la f.m.m. $A (alpha) = H_t (alpha) l_t$ è un'onda quadra di ampiezza $N_1 i \/ 2$ (positiva per $0 < alpha < pi$), sviluppabile in sole armoniche dispari ($h = 1, 3, 5, dots$):
$ A (alpha) = sum_(h = 1, 3, 5, dots) 4 / pi dot (N_1 i) / 2 dot (sin (h alpha)) / h $
Le armoniche superiori danno ondulazione di coppia e perdite; la sola *armonica fondamentale* ($h = 1$) è utile e vale $A_1 (alpha) = A_1 sin (alpha)$ con $A_1 = 2 / pi N_1 i$. Distribuendo le $N_1$ spire in $q$ cave per polo per fase ($N_"cave" = 6 q$ a due poli trifase), il *coefficiente di distribuzione* $K_d <= 1$ definisce le *spire equivalenti* $N'_1 = 2 / pi K_d N_1$, da cui $A_1 = N'_1 i$. L'onda fondamentale si rappresenta col *vettore spaziale* $overline(A)_1$ lungo l'asse magnetico (verso il polo Nord), cui corrisponde al traferro $B_(t, 1) (alpha) = mu_0 H_(t, 1) (alpha) = (mu_0 A_1 (alpha)) / l_t$.

== Campo pulsante monofase

#figrid(
  [
    Alimentando una fase ($2 q$ cave) con corrente $i (t) = hat(I) cos (omega t) = sqrt(2) I cos (2 pi f t)$, il campo fondamentale $H_(t, 1) (alpha, t) = (N'_1 hat(I)) / l_t sin (alpha) cos (omega t)$ ha asse fisso e ampiezza variabile (*campo pulsante*). Per prostaferesi equivale a due vettori controrotanti di uguale ampiezza, mostrati a $t = 0$ e $t = alpha / omega$.
  ],
  [
    #img-flag("me-c7-p1-02", pagina: 25, src: "page_24_image_6.jpg", kind: "diagram", desc: "Due circonferenze affiancate per $t = 0$ e $t = alpha / omega$ che rappresentano il campo pulsante monofase $overline(H)_t$ come somma di due vettori controrotanti di uguale modulo con velocità angolari $omega$ e $-omega$, con angolo $alpha$ e conduttori di andata e ritorno sull'asse orizzontale.")
  ],
)

Esplicitando i due termini si somma un campo *controrotante* ($-omega$) e uno *rotante* ($+omega$):
$ H_(t, 1) (alpha, t) = 1 / 2 dot (N'_1 hat(I)) / l_t sin (alpha + omega t) + 1 / 2 dot (N'_1 hat(I)) / l_t sin (alpha - omega t) $
Una singola fase genera quindi un campo pulsante e non produce un campo magnetico rotante.

#nota-esame(titolo: "Quiz d'esame")[
  - *85.* In una macchina elettrica ad induzione trifase: → _Una singola fase non è in grado di generare un campo magnetico rotante_
]

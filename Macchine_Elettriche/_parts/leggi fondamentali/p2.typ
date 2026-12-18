#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Forza di Lorentz e f.e.m. mozionale

Un conduttore in moto con velocità $overline(v)$ in un campo di induzione magnetica $overline(B)$ sviluppa sul tratto elementare $dif overline(l)$ la *f.e.m. mozionale* $dif E = (overline(v) times overline(B)) dot dif overline(l)$ (polarità data dalla *regola della mano sinistra*: _indice_ = $overline(B)$, _medio_ = $overline(v)$, _pollice_ = verso positivo di $E$). Se un conduttore rettilineo di lunghezza $l$ trasla a velocità $v$ in un campo uniforme $B$ #ipotesi[perpendicolarmente alle linee di campo], la f.e.m. indotta è massima ($E = B l v$); se il moto è parallelo al campo è invece $E = 0$.

Dualmente, un conduttore percorso da corrente $I$ in un campo $overline(B)$ subisce la *forza di Lorentz* $dif overline(F) = I (dif overline(l) times overline(B))$, con verso ancora dalla regola della mano sinistra (_indice_ = $overline(B)$, _medio_ = $I$, _pollice_ = $overline(F)$). Per un tratto rettilineo di lunghezza $l$ #ipotesi[ortogonale a un campo uniforme $B$], il modulo è massimo ($F = B l I$), mentre si annulla ($F = 0$) se il conduttore è parallelo al campo.

== Spira rotante in campo uniforme

Consideriamo una spira rettangolare di lunghezza assiale $l$ e larghezza $d$ in rotazione a velocità angolare costante $Omega$ in un campo uniforme $B$ #ipotesi[perpendicolare all'asse di rotazione], con angolo $beta (t) = Omega t$ e velocità tangenziale $v = Omega d \/ 2$ sui due lati attivi (i tratti di chiusura non contribuiscono).

#fig-safe(include "../../figs/sorgenti-c1-p2-01.typ", caption: [Spira rettangolare rotante a velocità angolare $Omega$ in campo magnetico uniforme $B$: vista assonometrica (sinistra) e sezione trasversale (destra).]) /* figura sorgenti-c1-p2-01, pagina 7: Due viste affiancate della spira rotante in campo uniforme B (linee rosse orizzontali vers */

Sommando in serie le f.e.m. dei due lati attivi e indicando con $hat(lambda) = B l d$ l'ampiezza del flusso concatenato, la tensione risultante ai morsetti è sinusoidale:
$ E (t) = 2 B l v sin (Omega t) = hat(lambda) Omega sin (Omega t) $
Se la spira è percorsa da una corrente costante $I$, sui due lati attivi agiscono due forze uguali e opposte di modulo $F = B l I$ con braccio $(d \/ 2) sin beta$, generando una *coppia elettromagnetica* variabile con la posizione angolare $beta$:
$ C (beta) = 2 F (d / 2) sin beta = B l d I sin beta = hat(lambda) I sin beta $
In assenza di perdite ($eta = 1$), la potenza elettrica e quella meccanica coincidono istante per istante: $P_"el" = E (t) I = hat(lambda) Omega I sin (Omega t) = C (t) Omega = P_"mecc"$.

== Forza tra due conduttori paralleli

Due conduttori rettilinei paralleli di lunghezza $l$, posti nel vuoto a distanza $d$ e percorsi dalla stessa corrente $i$, interagiscono tramite il campo $B = mu_0 i \/ (2 pi d)$ con una forza per conduttore pari a $F = B l i = mu_0 l i^2 \/ (2 pi d)$, attrattiva per correnti concordi e repulsiva per correnti discordi.

#nota-esame(titolo: "Quiz d'esame")[
  - *4.* Una spira percorsa da corrente $I$ costante in un campo magnetico uniforme perpendicolare al suo asse di rotazione è sottoposta: → _ad una coppia variabile a seconda della sua posizione angolare_;
  - *5.* Ai capi di un conduttore in movimento con velocità $v$ in un campo magnetico $B$ si induce una f.e.m.: → _che è massima se il conduttore si muove in direzione perpendicolare alle linee di campo_;
]

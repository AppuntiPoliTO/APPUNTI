#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Rendimento del trasformatore

Il *rendimento* è riferito alla sola potenza attiva, come rapporto tra potenza utile erogata e potenza assorbita:
$ eta = P_"utile" / (P_"utile" + P_"fe" + P_"cu") $

Le perdite constano di due contributi: le *perdite nel ferro* $P_"fe"$ (isteresi e correnti parassite), che dipendono dalla tensione di alimentazione e #ipotesi[sono praticamente indipendenti dal carico] ($P_"fe" approx P_0$), e le *perdite nel rame* $P_"cu" approx R''_"cc" I_2^2$ negli avvolgimenti. Introducendo il *fattore di carico* $alpha = I_2 \/ I_(2 N)$, si ha $P_"cu" = alpha^2 P_"cc"$ (con $P_"cc" = R''_"cc" I_(2 N)^2$). #ipotesi[Trascurando la caduta di tensione] ($V_2 approx V_(2 N)$) e ponendo $S_N = V_(2 N) I_(2 N)$, si definisce il *rendimento convenzionale*:
$ eta_"conv" (alpha, cos phi_2) = (alpha S_N cos phi_2) / (alpha S_N cos phi_2 + P_0 + alpha^2 P_"cc") = 1 / (1 + (P_0 + alpha^2 P_"cc") / (alpha S_N cos phi_2)) $

Il rendimento dipende dalla corrente erogata ($alpha$) e dal fattore di potenza: si annulla a vuoto ($I_2 = 0$), in cortocircuito ($V_2 = 0$) e per $cos phi_2 = 0$, e diminuisce al diminuire di $cos phi_2$. Fissato $cos phi_2$, annullando $(partial eta_"conv") \/ (partial alpha) = 0$ si ottiene la condizione di massimo rendimento:
$ alpha_(eta_"max") = sqrt(P_0 / P_"cc") quad arrow.l.r.double quad P_"fe" = P_"cu" $

Il massimo si ha dunque quando le perdite nel rame eguagliano quelle nel ferro; in progetto lo si colloca intorno a $alpha approx 0.75$ per mantenere $eta$ elevato ($0.95$--$0.99$) sull'intero intervallo di carico. Nelle grandi macchine (MVA) le perdite crescono col volume mentre la superficie dissipante cresce col quadrato, imponendo raffreddamento ad olio.

== Parallelo di due trasformatori

Due trasformatori A e B sono in *parallelo* quando condividono rete primaria e carico secondario. Il parallelo permette di aumentare la potenza disponibile, garantire continuità di servizio in caso di guasto e migliorare il rendimento della conversione adeguando il numero di macchine al carico. Per ottenere $S_(N "par") = S_(N A) + S_(N B)$ occorrono tre condizioni sul circuito a L.

#figrid(
  [
    Nel circuito a L ridotto al secondario i rami trasversali sono indipendenti dal carico; restano i generatori $overline(V)_(2 0 A)$ e $overline(V)_(2 0 B)$ in serie a $overline(Z)''_("cc" A)$ e $overline(Z)''_("cc" B)$, in parallelo sul carico $overline(Z)_c$.
  ],
  [
    #fig-safe(include "../../figs/sorgenti-c3-p5-01.typ") /* figura sorgenti-c3-p5-01, pagina 18: Conservare solo lo schema inferiore al secondario: due generatori overline(V)_(2 0 A) e ov */
  ],
)

*A vuoto.* Alimentati alla stessa tensione nominale primaria $V_(1 N)$, una differenza tra $overline(V)_(2 0 A)$ e $overline(V)_(2 0 B)$ genera la corrente di circolazione $overline(I)_"circ" = (overline(V)_(2 0 A) - overline(V)_(2 0 B)) \/ (overline(Z)''_("cc" A) + overline(Z)''_("cc" B))$. Per annullarla servono lo *stesso rapporto di trasformazione* ($t_A = t_B$) e polarità concordi (invertirle provoca cortocircuito).

*A carico.* A parità di tensione secondaria, $overline(Z)''_("cc" A) overline(I)_(2 A) = overline(Z)''_("cc" B) overline(I)_(2 B)$, ossia $overline(I)_(2 A) \/ overline(I)_(2 B) = overline(Z)''_("cc" B) \/ overline(Z)''_("cc" A)$. Perché le correnti siano in fase (minimizzando le perdite) serve $cos phi_("cc" A) = cos phi_("cc" B)$. Perché siano proporzionali alle correnti nominali ($alpha_A = alpha_B$) occorre inoltre:
$ I_(2 A) / I_(2 B) = I_(2 N A) / I_(2 N B) = Z''_("cc" B) / Z''_("cc" A) quad arrow.r.double quad V_("cc" A) = V_("cc" B) quad arrow.l.r.double quad v_("cc" A)% = v_("cc" B)% $

== Autotrasformatore

L'*autotrasformatore* impiega un unico avvolgimento di $N_1$ spire con presa intermedia a $N_2$ spire comune a primario e secondario. A parità di potenza passante, la potenza di dimensionamento si riduce nel rapporto $(N_1 - N_2) \/ N_1 <= 1$, diminuendo dimensioni e costo (conveniente per $N_1 <= 4 N_2$, risparmio $>= 25%$), ma si perde l'*isolamento galvanico* tra i due circuiti. Con una presa a contatto strisciante si realizza il *variac*, usato per regolare con continuità la tensione (ad esempio nelle prove di laboratorio).

#nota-esame(titolo: "Quiz d'esame")[
  - *40.* Il rendimento convenzionale di un trasformatore reale: → _Diminuisce al diminuire del fattore di potenza del carico_;
  - *50.* Il rendimento massimo di un trasformatore a pieno carico si ottiene: → _Per il valore di corrente tale che $P_"fe" = P_"cu"$_;
  - *100.* Se due trasformatori monofase collegati in parallelo hanno la stessa tensione di cortocircuito: → _Le correnti erogate dalle due macchine sono proporzionali alle loro correnti nominali_.
]

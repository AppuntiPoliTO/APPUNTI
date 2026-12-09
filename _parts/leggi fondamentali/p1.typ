#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Leggi fondamentali

== Conversione elettromeccanica dell'energia

Una *macchina elettrica* converte potenza tra forma elettrica e meccanica (motori/generatori, bidirezionali) oppure tra forme elettriche diverse (trasformatori) mediante l'interazione tra *circuiti elettrici* e *circuiti magnetici*. Le perdite elettriche ($R I^2$), magnetiche (nel ferro a flusso variabile) e meccaniche (attrito e ventilazione) mantengono sempre il *rendimento* $eta < 1$ e generano calore che limita prestazioni e durata.

== Legge di Ampère e relazione costitutiva

I fenomeni magnetici sono descritti da *campo magnetico* $H$ ($"A/m"$), *induzione* $B$ ($"T" = "Wb/m"^2$) e *flusso magnetico* scalare $Phi$ ($"Wb"$): la corrente $I$ genera $H$, il mezzo lega $H$ a $B$ e $B$ produce f.e.m. indotte e forze meccaniche. Per la *legge di Ampère* (circuitazione magnetica), lungo una linea chiusa $ell$ che delimita una superficie $S$:

$ integral.cont_ell overline(H) dot dif overline(ell) = integral_S overline(J) dot dif overline(S) = sum_k i_k $

con $overline(J)$ ($"A/m"^2$) densità di corrente e versi legati dalla *regola della mano destra*. Con #ipotesi[simmetria geometrica] si ricava $overline(H)$ analiticamente: per un *filo rettilineo indefinito* le linee sono circonferenze ortogonali al filo con $H = I \/ (2 pi r)$ all'esterno (lineare all'interno); per un *toroide* uniforme di $N$ spire vale $H = N I \/ (2 pi r)$ sul raggio $r$.

#figrid(
  [
    Nel *toroide di raggio infinito* (solenoide lungo), la simmetria determina modulo, direzione e verso di $overline(H)$. Su un percorso rettangolare chiuso di lato interno $Delta ell$ parallelo all'asse, i tratti ortogonali danno contributo nullo e il campo esterno è trascurabile: $H Delta ell = Delta N I$, quindi $H = (Delta N \/ Delta ell) I = n I$ ($n$ spire al metro).
  ],
  [
    #fig-safe(include "../../figs/sorgenti-c1-p1-01.typ") /* figura sorgenti-c1-p1-01, pagina 37: Sezione di solenoide molto lungo (toroide di raggio infinito) con correnti uscenti in alto */
  ],
)

Nei mezzi magneticamente inerti vale la *relazione costitutiva* $B = mu H = mu_r mu_0 H$, con $mu_0 = 4 pi dot 10^(-7) "H/m"$ e *permeabilità relativa* $mu_r = mu \/ mu_0$; nei magneti permanenti si aggiunge la magnetizzazione residua $M$ ($B = mu_r mu_0 H + M$). I materiali *paramagnetici* hanno $mu_r approx 1$ costante; i *ferromagnetici* (ferro, nichel, cobalto e leghe) hanno $mu_r >> 1$ _non lineare_ (funzione di $B$) e raggiungono $1$–$2 "T"$.

== Flusso magnetico, solenoidalità e legge di Faraday-Lenz

Il *flusso magnetico* attraverso una superficie $S$ di contorno chiuso $c$ è $Phi = integral_S overline(B) dot dif overline(S)$. In campo uniforme su superficie piana inclinata di $alpha$ tra normale e $overline(B)$, vale $Phi = B S cos alpha$: massimo ($B S$) se $overline(B)$ è normale a $S$, nullo se $overline(B)$ è parallelo a $S$ (come per una lastra piana perpendicolare a un filo rettilineo, le cui linee di $overline(B)$ giacciono nel piano della lastra). Poiché il campo è *solenoidale* (linee chiuse), il flusso attraverso ogni superficie chiusa è nullo e quello attraverso una superficie aperta #ipotesi[dipende solo dal suo contorno].

#figrid(
  [
    Le linee di induzione passanti per un contorno $c$ formano un *tubo di flusso* in cui il flusso si conserva ($B_1 S_1 = B_2 S_2$): al restringersi della sezione $B$ aumenta. Se una bobina di $N$ spire concatena l'intero tubo, il *flusso concatenato* vale $lambda = N Phi = N B S cos alpha$.
  ],
  [
    #fig-safe(include "../../figs/sorgenti-c1-p1-02.typ") /* figura sorgenti-c1-p1-02, pagina 48: Tubo di flusso chiuso con linea di induzione tratteggiata interna e due sezioni ortogonali */
  ],
)

Per la *legge di Faraday-Lenz*, ogni variazione temporale di $lambda$ induce ai capi della bobina una *forza elettromotrice* (f.e.m.):

$ e (t) = - (dif lambda) / (dif t) $

Il segno meno (Lenz) indica che la f.e.m. si oppone alla variazione del flusso: ruotando una spira di un angolo acuto e riportandola nella posizione iniziale nello stesso intervallo di tempo, la f.e.m. indotta ha uguale valore e segno opposto. La f.e.m. è *trasformatorica* se varia $B (t)$ a bobina ferma, oppure *mozionale* se varia $alpha (t)$ o $S (t)$ per moto relativo.

#figrid(
  [
    Quando una corrente variabile $i (t)$ genera il proprio flusso concatenato (*autoinduzione*), nel tratto lineare del nucleo vale $lambda = L i$ ($L$ *autoinduttanza*) e, in convenzione degli utilizzatori, $v (t) = e (t) = L (dif i) \/ (dif t)$. In saturazione $mu_r$ cala riducendo $L$; se il flusso concatena una seconda bobina isolata si ha il trasformatore.
  ],
  [
    #fig-safe(include "../../figs/sorgenti-c1-p1-03.typ") /* figura sorgenti-c1-p1-03, pagina 54: Nucleo ferromagnetico chiuso rettangolare con bobina di N spire su una colonna, alimentata */
  ],
)

#nota-esame(titolo: "Quiz d'esame")[
  - *2.* Lastra piana di superficie $S$ perpendicolare a un filo conduttore infinito percorso da corrente $I$: il flusso di $B$ attraverso $S$ è → _Nullo_;
  - *6.* Una spira perpendicolare a $B$ ruota di un angolo acuto inducendo una f.e.m., poi torna nella posizione iniziale nello stesso intervallo di tempo → _La forza elettromotrice indotta ha lo stesso valore e segno opposto_;
]

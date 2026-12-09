#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Potenza in regime sinusoidale

Nelle applicazioni industriali le reti in _regime sinusoidale_ trasferiscono energia elettrica dai generatori ai carichi. Sotto la #ipotesi[convenzione degli utilizzatori], la potenza istantanea mette in evidenza due meccanismi fisici distinti: un flusso medio di energia assorbita dal bipolo e un'oscillazione energetica a valor medio nullo tra generatore ed elementi dinamici.

#domanda-esame(numero: 17)[Potenza istantanea assorbita da un'impedenza: valor medio, frequenza, intervalli in cui è negativa; casi del resistore, dell'induttore e del condensatore.]
== Potenza istantanea e sue componenti

Consideriamo un bipolo lineare passivo in #ipotesi[regime sinusoidale] alla pulsazione $omega = 2 pi f$, con tensione e corrente espresse tramite i valori efficaci $V$ e $I$:

$
  v (t) &= sqrt(2) V sin (omega t + phi_V) \
  i (t) &= sqrt(2) I sin (omega t + phi_I)
$

La *potenza istantanea* assorbita dal bipolo è $p (t) = v (t) i (t)$. Quando tensione e corrente sono sfasate, $p (t)$ diventa negativa negli intervalli in cui $v (t)$ e $i (t)$ hanno segni discordi: in tali intervalli il bipolo restituisce temporaneamente energia alla rete.

#fig-safe(include "../../figs/slide-c4-p1-01.typ", caption: [Andamento su un periodo di $v (t)$, $i (t)$ e $p (t)$ per sfasamento $phi = -pi \/ 4$: la potenza oscilla a frequenza doppia $2 f$ e risulta negativa quando $v (t)$ e $i (t)$ hanno segni discordi.]) /* figura slide-c4-p1-01, pagina 4: Ridisegna il grafico delle forme d'onda su un periodo (asse orizzontale $t / T$ da $0$ a $ */

Applicando la formula di Werner $sin alpha sin beta = (1 \/ 2) [cos (alpha - beta) - cos (alpha + beta)]$, si ricava:

$
  p (t) = 2 V I sin (omega t + phi_V) sin (omega t + phi_I) = V I [cos (phi_V - phi_I) - cos (2 omega t + phi_V + phi_I)]
$

Lo sfasamento $phi = phi_V - phi_I$ coincide con l'argomento dell'impedenza del bipolo, poiché $overline(Z) = overline(V) / overline(I) = (V / I) e^(j (phi_V - phi_I))$, con $-pi \/ 2 lt.eq phi lt.eq pi \/ 2$ per un bipolo passivo. Scrivendo $2 omega t + phi_V + phi_I = 2 (omega t + phi_I) + phi$ e sviluppando il coseno della somma, si ottiene la scomposizione canonica:

$
  p (t) = V I cos phi { 1 - cos [2 (omega t + phi_I)] } + V I sin phi sin [2 (omega t + phi_I)]
$

La potenza istantanea è quindi somma di due contributi, $p (t) = p_a (t) + p_r (t)$, entrambi periodici a _frequenza doppia_ $2 f$ (pulsazione $2 omega$, periodo $T \/ 2$) rispetto a tensione e corrente:

- *componente attiva* $p_a (t) = V I cos phi { 1 - cos [2 (omega t + phi_I)] }$, sempre non negativa per un'impedenza passiva ($cos phi gt.eq 0$), con valor medio $V I cos phi$ ed escursione tra $0$ e $2 V I cos phi$;
- *componente reattiva* $p_r (t) = V I sin phi sin [2 (omega t + phi_I)]$, puramente sinusoidale a valor medio nullo e ampiezza $V I |sin phi|$.

Per un'impedenza passiva con $phi != 0$ entrambe le componenti sono presenti: poiché $p_a (t)$ si annulla periodicamente mentre $p_r (t)$ cambia segno, la potenza $p (t)$ risulta negativa in due intervalli per periodo.

#fig-safe(include "../../figs/slide-c4-p1-02.typ", caption: [Scomposizione della potenza istantanea $p (t)$ in componente attiva $p_a (t)$ e componente reattiva $p_r (t)$ per $phi = -pi \/ 4$.]) /* figura slide-c4-p1-02, pagina 16: Ridisegna il grafico delle tre curve $p (t)$, $p_a (t)$ e $p_r (t)$ sull'intervallo $[0, 2 */

#nota-attenzione(titolo: "Attenzione — Frequenza e segno della potenza istantanea")[
  In regime sinusoidale alla frequenza $f$, la potenza istantanea $p (t)$ oscilla a frequenza doppia $2 f$ attorno al valor medio $V I cos phi$. Anche per un'impedenza passiva, $p (t)$ è negativa negli intervalli in cui tensione e corrente hanno segno opposto, cioè sempre tranne nel caso puramente resistivo ($phi = 0$).
]

== Bipoli elementari: resistore, condensatore e induttore

=== Resistore

Per un resistore ideale si ha $overline(Z) = R$, quindi $phi = 0$, $cos phi = 1$ e $sin phi = 0$. La componente reattiva è nulla e la potenza istantanea coincide con la sola componente attiva:

$ p (t) = p_a (t) = V I { 1 - cos [2 (omega t + phi_I)] } $

La potenza è sempre non negativa ($p (t) gt.eq 0$), ha valor medio $V I$ e oscilla tra $0$ e $2 V I$: il resistore assorbe continuamente energia e la dissipa integralmente per effetto Joule senza mai restituirla alla rete.

=== Condensatore

Per un condensatore ideale si ha $overline(Z) = -j \/ (omega C)$, quindi la corrente è in anticipo di $pi \/ 2$ sulla tensione: $phi = -pi \/ 2$, $cos phi = 0$ e $sin phi = -1$. La componente attiva si annulla e resta solo la componente reattiva:

$ p (t) = p_r (t) = -V I sin [2 (omega t + phi_I)] $

La potenza ha valor medio nullo e oscilla tra $-V I$ e $+V I$, risultando positiva per metà periodo (accumulo di energia nel campo elettrico) e negativa per l'altra metà (restituzione integrale alla rete).

=== Induttore

Per un induttore ideale si ha $overline(Z) = j omega L$, quindi la tensione è in anticipo di $pi \/ 2$ sulla corrente: $phi = +pi \/ 2$, $cos phi = 0$ e $sin phi = 1$. Anche in questo caso $p_a (t) = 0$ e la potenza è puramente reattiva:

$ p (t) = p_r (t) = V I sin [2 (omega t + phi_I)] $

La potenza ha valor medio nullo e ampiezza $V I$: per metà periodo l'induttore immagazzina energia nel campo magnetico ($p (t) > 0$) e nell'altra metà la restituisce integralmente alla rete ($p (t) < 0$).

#nota[
  A parità di tensione applicata, le potenze istantanee di condensatore e induttore sono in opposizione di fase: quando l'induttore assorbe energia dal circuito, il condensatore la cede e viceversa. Questa proprietà è alla base del _rifasamento_.
]

== Potenza attiva e potenza reattiva

L'energia elettrica scambiata dal bipolo nell'intervallo $[0, t]$ è l'integrale della potenza istantanea:

$ w (t) = integral_0^t p (t') dif t' = integral_0^t p_a (t') dif t' + integral_0^t p_r (t') dif t' $

Assumendo per semplicità $phi_I = 0$, l'integrale della componente attiva vale:

$ w_a (t) = integral_0^t V I cos phi (1 - cos (2 omega t')) dif t' = V I cos phi (t - 1 / (2 omega) sin (2 omega t)) $

Il termine oscillatorio $-(V I cos phi) \/ (2 omega) sin (2 omega t)$ è limitato e a media nulla, quindi l'energia trasferita su tempi lunghi rispetto al periodo è governata dal termine lineare $V I cos phi dot t$. Tale coefficiente, coincidente con il valor medio di $p (t)$ su un periodo, definisce la *potenza attiva* $P$:

$ P = V I cos phi $

La potenza attiva si misura in watt ($"W"$), mentre $cos phi$ è detto *fattore di potenza*. Per un bipolo passivo $P gt.eq 0$, con $P = 0$ nei bipoli puramente reattivi ($L$ e $C$ ideali).

L'integrale della componente reattiva $p_r (t)$ su un periodo è invece nullo, perché gli elementi dinamici immagazzinano e restituiscono la stessa energia a ogni ciclo. Per quantificare questo scambio oscillante si definisce la *potenza reattiva* $Q$ come il coefficiente (con segno) di $p_r (t)$:

$ Q = V I sin phi $

La potenza reattiva si misura in volt-ampere reattivi ($"var"$). Per un bipolo passivo il suo segno identifica la natura del carico: $Q > 0$ per un carico _induttivo_ ($0 < phi lt.eq pi \/ 2$), $Q < 0$ per un carico _capacitivo_ ($-pi \/ 2 lt.eq phi < 0$) e $Q = 0$ per un carico puramente _resistivo_ ($phi = 0$).

#nota[
  Sebbene $P$ e $Q$ abbiano le stesse dimensioni fisiche del prodotto tensione per corrente, si usano unità distinte ($"W"$ e $"var"$) per distinguere il trasferimento netto di energia ($P$, valor medio di $p (t)$) dall'ampiezza dello scambio ciclico a media nulla ($Q$).
]

#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Teoremi di Gauss e di Stokes

Data una superficie cartesiana $Sigma subset.eq RR^3$, grafico di $g: D -> RR$ di classe $C^1$ con $D subset.eq RR^2$, il vettore normale diretto verso l'alto è $N(x, y) = (- (partial g)/(partial x), - (partial g)/(partial y), 1)$. Richiamiamo le due famiglie di integrali di superficie su $Sigma$, per una funzione scalare $f: RR^3 -> RR$ (prima specie) e per un campo vettoriale $F: RR^3 -> RR^3$ nella direzione del versore normale $arrow(n)$ verso l'alto (seconda specie o *flusso*):

$ integral_Sigma f dif sigma = integral_D f(x, y, g(x, y)) abs(N(x, y)) dif x dif y, quad integral_Sigma F dot arrow(n) dif sigma = integral_D F(x, y, g(x, y)) dot N(x, y) dif x dif y $

=== Teorema di Gauss (o della divergenza)

==== Divergenza di un campo vettoriale

Sia $F: Omega subset.eq RR^3 -> RR^3$ un campo vettoriale di classe $C^1$ di componenti $F = (F_1, F_2, F_3)$. Si definisce *divergenza* di $F$ la funzione scalare reale:

$ op("div") F = (partial F_1)/(partial x) + (partial F_2)/(partial y) + (partial F_3)/(partial z) $

La divergenza trasforma un campo vettoriale in una *funzione scalare* a tre variabili, ottenuta sommando le derivate parziali di ciascuna componente rispetto alla corrispondente variabile.

*Esempio.* Per il campo $F(x, y, z) = (x y, z^2, -2 x y z)$, derivando rispettivamente rispetto a $x$, $y$ e $z$ si ottiene:

$ op("div") F(x, y, z) = (partial)/(partial x)(x y) + (partial)/(partial y)(z^2) + (partial)/(partial z)(-2 x y z) = y + 0 - 2 x y = y - 2 x y $

==== Enunciato e significato operativo

Siano $Omega subset.eq RR^3$ un #ipotesi[solido regolare] delimitato dalla #ipotesi[superficie chiusa $Sigma = partial Omega$], $arrow(n)$ il #ipotesi[versore normale esterno] (uscente da $Omega$) e $F: Omega -> RR^3$ un campo vettoriale #ipotesi[di classe $C^1$]. Vale allora il *teorema di Gauss* (o *della divergenza*):

$ integral_(partial Omega) F dot arrow(n) dif sigma = integral_Omega op("div") F(x, y, z) dif x dif y dif z $

Il primo membro rappresenta il *flusso di $F$ uscente da $Omega$* attraverso l'intera superficie di bordo $partial Omega$; il secondo membro è un *integrale triplo* sul solido $Omega$ della funzione scalare $op("div") F$. Negli esercizi, la richiesta di calcolare il *flusso uscente* da un solido segnala l'applicazione diretta di questo teorema, evitando la scomposizione del bordo in più superfici.

=== Teorema di Stokes (o del rotore)

==== Enunciato e orientazione coerente

Sia $D subset.eq RR^2$ una #ipotesi[regione di Jordan] e sia $Sigma subset.eq RR^3$ il grafico di una funzione $g: D -> RR$ #ipotesi[di classe $C^1$]. Siano inoltre $F: RR^3 -> RR^3$ un campo vettoriale #ipotesi[di classe $C^1$] e $arrow(n)$ il versore normale a $Sigma$ che punta #ipotesi[verso l'alto] (con $partial Sigma$ in #ipotesi[verso antiorario] visto dall'alto).

Il bordo $partial Sigma$ è una curva chiusa nello spazio $RR^3$. Scelto $arrow(n)$ verso l'alto e orientato $partial Sigma$ in *verso antiorario* (visto dall'alto), il *teorema di Stokes* (o *del rotore*) stabilisce l'uguaglianza tra la *circuitazione* di $F$ lungo $partial Sigma$ e il *flusso del rotore* di $F$ attraverso $Sigma$:

$ integral.cont_(partial Sigma) F dot dif ell = integral_Sigma op("rot") F dot arrow(n) dif sigma $

Entrambi i membri sono integrali di seconda specie, quindi l'inversione dell'orientazione di $partial Sigma$ o di $arrow(n)$ ne cambia il segno: le convenzioni *"verso l'alto"* e *"verso antiorario"* garantiscono la coerenza dei segni. Negli esercizi, la richiesta del *flusso del rotore* segnala di sostituire l'integrale di superficie a destra con la circuitazione lungo il bordo $partial Sigma$, generalmente più semplice da calcolare.

==== Parametrizzazione antioraria del bordo

Poiché $Sigma$ è il grafico $z = g(x, y)$ su $D$, la curva $partial Sigma$ si ottiene sollevando su $Sigma$ il bordo piano $partial D$. Scelta una parametrizzazione antioraria $overline(gamma): [a, b] -> RR^2$, $overline(gamma)(t) = (x(t), y(t))$, del bordo $partial D$, la curva:

$ gamma: [a, b] -> RR^3, quad gamma(t) = (x(t), y(t), g(x(t), y(t))) $

parametrizza $partial Sigma$ esattamente in *verso antiorario*.

==== Legame con il teorema di Green e superfici con lo stesso bordo

*Estensione del teorema di Green.* Il teorema di Green nel piano è il caso particolare del teorema di Stokes per una superficie piatta giacente nel piano $x y$. Fissata $g: D -> RR$ identicamente nulla ($g(x, y) = 0$ per ogni $(x, y) in D$), la superficie $Sigma$ coincide con il dominio piano $D$ immerso in $RR^3$ a quota $z = 0$ e il versore normale verso l'alto vale costantemente $arrow(n) = arrow(k) = (0, 0, 1)$.

Estendendo un campo piano $F: RR^2 -> RR^2$ a $RR^3$ mediante $F(x, y, z) = (F_1(x, y), F_2(x, y), 0)$, il teorema di Stokes fornisce proprio la formula di Green con $partial D$ orientato in verso antiorario:

$ integral.cont_(partial D) F dot dif ell &= integral.cont_(partial Sigma) F dot dif ell = integral_Sigma op("rot") F dot arrow(n) dif sigma \
&= integral_D op("rot") F dot arrow(k) dif x dif y = integral_D ((partial F_2)/(partial x) - (partial F_1)/(partial y)) dif x dif y $

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *Superfici con lo stesso bordo.* Siano $Sigma_1$ e $Sigma_2$ due superfici cartesiane aventi il medesimo bordo $partial Sigma_1 = partial Sigma_2$ (entrambe orientate con $arrow(n)$ verso l'alto). Per qualunque campo $F in C^1$, il flusso del *rotore* attraverso $Sigma_1$ e $Sigma_2$ coincide, poiché entrambi gli integrali eguagliano la circuitazione di $F$ lungo il bordo comune:

    $ integral_(Sigma_1) op("rot") F dot arrow(n) dif sigma = integral.cont_(partial Sigma_1) F dot dif ell = integral_(Sigma_2) op("rot") F dot arrow(n) dif sigma $

    (questa invarianza vale per il flusso di $op("rot") F$, non in generale per il flusso di un campo arbitrario).
  ],
  [
    #img-flag("appunti_an2-c7-p2-07", pagina: 11, src: "page_10_image_5.jpg", kind: "diagram", desc: "Due superfici cartesiane distinte Sigma_1 e Sigma_2 nello spazio (x, y, z) aventi il medesimo bordo comune dSigma_1 = dSigma_2 orientato con frecce in verso antiorario, entrambe con versori normali n diretti verso l'alto")
  ],
)

#mappa-decisionale([Mappa 4 — Teoremi integrali: Potenziale, Green, Gauss, Stokes])[
  #table(
    columns: (1.0fr, 1.45fr, 1.35fr, 1.1fr),
    inset: 4.5pt,
    [*Richiesta*], [*Formula / Strategia*], [*Ipotesi chiave*], [*Segno / Verso*],
    [*Lavoro $integral_gamma F dif ell$*], [Potenziale $U(B) - U(A)$], [$Omega$ sempl. conn. + $"rot" F = 0$], [Da $A$ a $B$],
    [*Circuit. 2D $integral.cont_(partial D) F dif ell$*], [Green: $integral_D (partial_x F_2 - partial_y F_1) dif x dif y$], [$D$ Jordan, $F in C^1(D)$], [$partial D$ antiorario ($+$)],
    [*Flusso uscente $integral_(partial Omega) F dot arrow(n) dif sigma$*], [Gauss: $integral_Omega op("div") F dif x dif y dif z$], [$partial Omega$ *chiusa*, $F in C^1(Omega)$], [$arrow(n)$ *esterno* ($+$)],
    [*Flusso rotore $integral_Sigma "rot" F dot arrow(n) dif sigma$*], [Stokes: $integral.cont_(partial Sigma) F dot dif ell$], [$Sigma$ grafico $C^1$, $F in C^1$], [$arrow(n)$ alto $<=>$ $partial Sigma$ antiorario],
  )
]

#nota-attenzione(titolo: "Trappola d'esame — Superficie chiusa vs aperta (tappo mancante)")[
  - *Gauss richiede un bordo chiuso $partial Omega$!* Se devi calcolare il flusso di $F$ attraverso la sola calotta $z = 1 - x^2 - y^2$ ($z >= 0$) *senza* il disco di base $z = 0$, puoi usare Gauss *solo* chiudendo $Omega$ con il disco $D$ e sottraendo il flusso attraverso $D$ (con normale esterna $(0, 0, -1)$).
  - *Stokes:* se $arrow(n)$ punta verso il basso ($arrow(n) dot arrow(k) < 0$), usa $partial Sigma$ in verso *orario* (oppure calcola con $partial Sigma$ antiorario e cambia segno!).
]

=== Applicazione fisica: legge di Gauss ed equazione di Maxwell

Oltre a semplificare il calcolo degli integrali negli esercizi, i teoremi di Gauss e Stokes permettono di passare dalle leggi integrali alle equazioni differenziali locali della fisica matematica. Ne è un esempio la derivazione della prima equazione di Maxwell per l'elettrostatica a partire dalla *legge sperimentale di Gauss*.

Siano $Omega subset.eq RR^3$ un solido arbitrario, $E: Omega -> RR^3$ il *campo elettrico* (di classe $C^1$), $Q$ la *carica elettrica totale* contenuta in $Omega$, $q = q(x, y, z)$ la *densità volumica di carica* e $epsilon_0$ la costante dielettrica nel vuoto. La legge di Gauss afferma che, per qualunque solido $Omega$, la carica totale $Q$ è proporzionale al flusso di $E$ uscente da $partial Omega$; d'altra parte $Q$ è l'integrale triplo della densità $q$:

$ integral_(partial Omega) E dot arrow(n) dif sigma = Q / epsilon_0, quad Q = integral_Omega q(x, y, z) dif x dif y dif z $

Uguagliando le due relazioni e trasformando il flusso uscente tramite il *teorema della divergenza* di Gauss si ottiene:

$ integral_Omega op("div") E dif x dif y dif z = integral_(partial Omega) E dot arrow(n) dif sigma = 1 / epsilon_0 integral_Omega q(x, y, z) dif x dif y dif z $

Poiché questa uguaglianza integrale sussiste per *ogni* possibile scelta del solido $Omega subset.eq RR^3$, le due funzioni integrande devono coincidere punto per punto, conducendo alla *prima equazione di Maxwell*:

$ op("div") E = q / epsilon_0 $

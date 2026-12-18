#import "template.typ": *
// Per compilazione autonoma decommentare: #show: conf

= Convessità

#nota[
  *Notazione del capitolo.* $dom f$ indica il dominio di $f$ e $Gamma(f)$ il suo grafico. $B(x_0)$ indica un intorno di $x_0$, $B_delta (x_0) = (x_0 - delta, x_0 + delta)$ un intorno di raggio $delta > 0$, e $I$ un intervallo di $RR$.
]

Se la derivata prima descrive la pendenza del grafico (crescita e decrescita), la convessità studia il *verso in cui la curva si piega*: stabilire dove il grafico sta al di sopra delle proprie rette tangenti e al di sotto delle proprie corde consente sia di completare il tracciamento qualitativo in studio di funzione, sia di individuare i *punti di flesso* e sfruttare potenti disuguaglianze geometriche.

// ============================================================
== Concavità, convessità locale e punti di flesso
// ============================================================

A livello puntuale (in un singolo punto interno $x_0$ in cui la funzione ammette retta tangente), la convessità confronta il grafico $Gamma(f)$ con la sua retta tangente $y = f(x_0) + f'(x_0)(x - x_0)$ in un intorno sufficientemente piccolo di $x_0$.

*Definizione 4.1.1.* Sia $f$ #ipotesi[derivabile in $x_0$, punto interno a $dom f$].
- Si dice che $f$ è *localmente convessa* in $x_0$ se esiste un intorno $B(x_0) subset.eq dom f$ tale che:
  $
    forall x in B(x_0) quad f(x) >= f(x_0) + f'(x_0)(x - x_0). quad (*)
  $
- Si dice che $f$ è *localmente concava* in $x_0$ se esiste un intorno $B(x_0) subset.eq dom f$ tale che:
  $
    forall x in B(x_0) quad f(x) <= f(x_0) + f'(x_0)(x - x_0). quad (**)
  $
- Si parla di convessità o concavità *stretta* se $(*)$ e $(**)$ valgono in senso stretto ($>$ oppure $<$) per ogni $x in B(x_0) without {x_0}$.
- Si dice che $x_0$ è un *punto di flesso* di $f$ se esiste $B_delta (x_0) = (x_0 - delta, x_0 + delta) subset.eq dom f$ tale che si verifichi uno dei due cambi di lato *stretti* rispetto alla tangente:
  + *(flesso ascendente)* $forall x in (x_0 - delta, x_0)$ si ha $f(x) < f(x_0) + f'(x_0)(x - x_0)$ e $forall x in (x_0, x_0 + delta)$ si ha $f(x) > f(x_0) + f'(x_0)(x - x_0)$;
  + *(flesso discendente)* oppure accade il viceversa ($>$ a sinistra di $x_0$ e $<$ a destra di $x_0$).
  _(Le disuguaglianze strette escludono il caso banale di una retta affine $f(x) = m x + q$, che coincide ovunque con la propria tangente.)_

I *punti di flesso* riguardano esclusivamente punti interni $x_0 in intA(dom f)$, poiché occorre che la curva possa passare da un lato all'altro della retta tangente su entrambi i lati di $x_0$; la nozione di *convessità o concavità locale*, invece, si estende naturalmente anche a un eventuale estremo $x_0 in dom f$ (dove esista la derivata unilaterale), richiedendo che $(*)$ o $(**)$ valga su $B_varepsilon (x_0) inter dom f$.

=== Significato geometrico

La retta $y = f(x_0) + f'(x_0)(x - x_0)$ è la *retta tangente* al grafico $Gamma(f)$ in $P_0 (x_0, f(x_0))$. Nella convessità locale la differenza $g(x) = f(x) - [f(x_0) + f'(x_0)(x - x_0)]$ è $>= 0$ vicino a $x_0$, dunque $Gamma(f)$ sta localmente *al di sopra* della tangente; nella concavità vale $g(x) <= 0$ e $Gamma(f)$ sta *al di sotto*; in un punto di flesso $g(x)$ cambia segno attraversando $x_0$, quindi $Gamma(f)$ *attraversa* la tangente in $P_0$.

#block(breakable: false)[
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1.2em,
  align: (center + horizon, center + horizon),
  [
    #include "figs/convessita_riassunto/convessita_riassunto-fig01.typ"
    #v(3pt)
    #text(size: 9.5pt, weight: "bold", fill: c-primario)[Localmente convessa in $x_0$]
  ],
  [
    #include "figs/convessita_riassunto/convessita_riassunto-fig02.typ"
    #v(3pt)
    #text(size: 9.5pt, weight: "bold", fill: c-primario)[Localmente concava in $x_0$]
  ],
)
]

#block(breakable: false)[
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1.2em,
  align: (center + horizon, center + horizon),
  [
    #include "figs/convessita_riassunto/convessita_riassunto-fig03.typ"
    #v(3pt)
    #text(size: 9.5pt, weight: "bold", fill: c-vel)[Flesso ascendente (caso a)]
  ],
  [
    #include "figs/convessita_riassunto/convessita_riassunto-fig04.typ"
    #v(3pt)
    #text(size: 9.5pt, weight: "bold", fill: c-vel)[Flesso discendente (caso b)]
  ],
)
]

#v(0.2cm)

Per capire subito se $Gamma(f)$ sta sopra o sotto la retta tangente in $x_0$, basta scrivere lo sviluppo di Taylor al secondo ordine: lo scarto tra curva e tangente vale $1/2 f''(x_0)(x - x_0)^2 + o((x - x_0)^2)$, quantità positiva quando $f''(x_0) > 0$ e negativa quando $f''(x_0) < 0$.

#block(breakable: false)[
  *Teorema 4.1.1 (Criterio della derivata seconda locale).* Sia $f$ #ipotesi[derivabile due volte in $x_0$ punto interno a $dom f$]. Allora:
  1. $f$ localmente convessa in $x_0 ==> f''(x_0) >= 0$;
  2. $f$ localmente concava in $x_0 ==> f''(x_0) <= 0$;
  3. $f''(x_0) > 0 ==> f$ è localmente strettamente convessa in $x_0$;
  4. $f''(x_0) < 0 ==> f$ è localmente strettamente concava in $x_0$;
  5. $x_0$ punto di flesso di $f ==> f''(x_0) = 0$.
]

#dimostrazione(titolo: "Dimostrazione (Teorema 4.1.1)")[
  1. *Sviluppo di Taylor al secondo ordine:* poiché $f$ è derivabile due volte in $x_0$, esiste $B(x_0)$ tale che per $x -> x_0$:
     $
       f(x) = f(x_0) + f'(x_0)(x - x_0) + 1/2 f''(x_0)(x - x_0)^2 + o((x - x_0)^2).
     $
     Indicando con $g(x) = f(x) - [f(x_0) + f'(x_0)(x - x_0)]$ lo scarto tra curva e tangente e con $h(x) = 1/2 f''(x_0)(x - x_0)^2$ il termine quadratico, vale $g(x) = h(x) + o((x - x_0)^2)$. Per il lemma sul segno locale (Cap. 3), quando $f''(x_0) != 0$ esiste $B'(x_0) subset.eq dom f$ su cui $g(x)$ e $h(x)$ hanno lo stesso segno per ogni $x != x_0$.

  2. *Condizioni sufficienti (punti 3 e 4):* se $f''(x_0) > 0$, allora $h(x) > 0$ per $x != x_0$, e quindi $g(x) > 0$ su $B'(x_0) without {x_0}$, ossia $f$ è localmente strettamente convessa. Il punto 4 segue simmetricamente invertendo i segni.

  3. *Condizioni necessarie (punti 1, 2 e 5):*
     - se $f$ è localmente convessa in $x_0$, si ha $g(x) >= 0$ in un intorno di $x_0$; non può dunque valere $f''(x_0) < 0$ (altrimenti per il punto 4 sarebbe $g(x) < 0$ in $B'(x_0) without {x_0}$), per cui $f''(x_0) >= 0$ (il punto 2 è analogo);
     - se $x_0$ è punto di flesso, $g(x)$ cambia segno attraversando $x_0$, dunque non può avere segno costante attorno a $x_0$: per i punti 3 e 4 sono esclusi sia $f''(x_0) > 0$ sia $f''(x_0) < 0$, e resta necessariamente $f''(x_0) = 0$.

  Restano così provati tutti e cinque i punti del criterio.
]

Prima di passare alla definizione globale su un intervallo, ricordiamo il significato geometrico di Taylor: quando $f''(x_0) > 0$, la parabola di Taylor di grado $2$ volge la concavità verso l'alto e il grafico si adagia localmente al di sopra della retta tangente.

Va però notato che la convessità locale in un *unico* punto è più debole di quella globale su un intervallo: non impedisce alla curva di cambiare concavità altrove (es. $f(x) = x^3 - 3x^2$ ha $f''(0) = -6 < 0$ ma diventa convessa su $(1, +infinity)$).
// ============================================================
== Convessità e concavità globale
// ============================================================

Passiamo ora alla definizione *globale* su un intervallo $I$: qui *non si richiede nemmeno la derivabilità di $f$*, perché l'idea è puramente geometrica e coinvolge soltanto le corde che uniscono coppie di punti del grafico. Ad esempio anche $f(x) = |x|$ (che ha uno spigolo in $0$) è globalmente convessa su tutto $RR$, perché qualsiasi segmento che unisce due punti del suo grafico non scende mai al di sotto della spezzata.

#domanda-esame(numero: 25)[Dare la definizione di funzione convessa (e concava) su un intervallo $I$, enunciare la caratterizzazione tramite la derivata prima e dimostrare il criterio della derivata seconda.]

*Definizione 4.2.1.* Sia $f$ una funzione definita su #ipotesi[un intervallo $I$].
- $f$ è *convessa su $I$* se per ogni $x_1, x_2 in I$ e per ogni $t in [0, 1]$:
  $
    f(x_1 + t(x_2 - x_1)) <= f(x_1) + t[f(x_2) - f(x_1)]. quad (* * *)
  $
- $f$ è *concava su $I$* se vale la disuguaglianza opposta ($>=$).
- Si parla di convessità/concavità *strette* se per ogni $x_1 != x_2$ e $t in (0, 1)$ vale $<$ (risp. $>$).

#figrid(
  [
    *Significato geometrico della corda:* per $t in [0, 1]$ e $x_1 < x_2$:
    - $x = x_1 + t(x_2 - x_1)$ descrive tutti i punti dell'intervallo $[x_1, x_2]$ (per $t = 0$ vale $x_1$, per $t = 1$ vale $x_2$);
    - $f(x_1) + t[f(x_2) - f(x_1)]$ è l'ordinata del punto corrispondente sulla corda che unisce $P_1(x_1, f(x_1))$ a $P_2(x_2, f(x_2))$.

    Quindi la disuguaglianza $(* * *)$ esprime esattamente il fatto che per ogni coppia $P_1, P_2 in Gamma(f)$, il segmento $overline(P_1 P_2)$ sta *al di sopra* di $Gamma(f)$ su tutto $[x_1, x_2]$.
  ],
  include "figs/convessita_riassunto/convessita_riassunto-fig05.typ",
  columns: (0.9fr, 1.1fr),
)

Come esempio diretto della disuguaglianza delle corde (Definizione 4.2.1), verifichiamo algebricamente perché $f(x) = x^2$ è strettamente convessa su tutto $RR$ senza neppure usare le derivate: scelti $x_1 != x_2$ in $RR$ e $t in (0, 1)$, calcoliamo la differenza tra il valore sulla corda e il valore sulla parabola:
$
  [f(x_1) + t(f(x_2) - f(x_1))] - f(x_1 + t(x_2 - x_1))
  &= (1 - t) x_1^2 + t x_2^2 - [(1 - t) x_1 + t x_2]^2 \
  &= (1 - t) t (x_1^2 - 2 x_1 x_2 + x_2^2) \
  &= t(1 - t)(x_1 - x_2)^2 > 0,
$
dove l'ultima disuguaglianza è stretta perché $t > 0$, $1 - t > 0$ e $x_1 != x_2$. Questo calcolo mostra che la distanza verticale tra la corda e il grafico parabolico cresce con il quadrato della lunghezza della corda e si azzera soltanto agli estremi $t = 0$ e $t = 1$.

Se $f$ è derivabile sull'intervallo aperto $I$, la definizione globale tramite le corde equivale a due proprietà molto comode: in ogni punto $x_0 in I$ il grafico sta globalmente sopra la retta tangente in $x_0$, e la pendenza $f'(x)$ della tangente è crescente su $I$.

Conviene visualizzare perché queste tre formulazioni della convessità su un intervallo $I$ — corda sopra il grafico, pendenze crescenti e grafico sopra ogni tangente — siano equivalenti. Fissati tre punti $x_1 < x < x_2$ in $I$, la pendenza della corda su $[x_1, x]$ non supera quella su $[x_1, x_2]$, che a sua volta non supera quella su $[x, x_2]$:
$
  (f(x) - f(x_1)) / (x - x_1) <= (f(x_2) - f(x_1)) / (x_2 - x_1) <= (f(x_2) - f(x)) / (x_2 - x).
$
Passando al limite per $x -> x_1^+$ e per $x -> x_2^-$ si ottiene $f'(x_1) <= f'(x_2)$: le tangenti ruotano in senso antiorario e il grafico resta sopra ciascuna di esse.

Da questa proprietà (*disuguaglianza della tangente*) seguono disuguaglianze immediate: poiché $e^x$ è convessa su $RR$ sta sopra la tangente in $0$ ($e^x >= 1 + x$); analogamente $log x$ è concava su $(0, +infinity)$, dunque sta sotto la tangente in $1$ ($log x <= x - 1$).

#block(breakable: false)[
  *Teorema 4.2.1 (Caratterizzazione tramite la tangente / derivata prima).* Sia $f$ #ipotesi[derivabile su un intervallo aperto $I$]. Sono equivalenti:
  1. $f$ è *convessa* (risp. *strettamente convessa*) su $I$;
  2. $f'$ è *crescente* (risp. *strettamente crescente*) su $I$;
  3. $forall x, x_0 in I, quad f(x) >= f(x_0) + f'(x_0)(x - x_0)$ (risp. $>$ per ogni $x != x_0$).
  _(Per la concavità valgono le disuguaglianze opposte e $f'$ è decrescente.)_
]

Combinando il punto 2 del Teorema 4.2.1 con il test di monotonia applicato alla funzione $f'$, segue immediatamente il criterio operativo usato negli studi di funzione: studiare il segno della derivata seconda $f''$ su $I$!

#block(breakable: false)[
  *Teorema 4.2.2 (Criterio della derivata seconda globale).* Sia $f$ #ipotesi[derivabile due volte su un intervallo aperto $I$].
  1. *(Convessità):* $f''(x) > 0$ su $I ==> f$ è *strettamente convessa* su $I$; $f''(x) >= 0$ su $I ==> f$ è *convessa* su $I$.
  2. *(Concavità):* $f''(x) < 0$ su $I ==> f$ è *strettamente concava* su $I$; $f''(x) <= 0$ su $I ==> f$ è *concava* su $I$.
]

#dimostrazione(titolo: "Dimostrazione (Teorema 4.2.2)")[
  1. *Formula di Taylor-Lagrange al primo ordine:* fissati due punti qualunque $x_0, x in I$ con $x != x_0$, esiste un punto $c(x)$ strettamente compreso tra $x_0$ e $x$ (e quindi appartenente all'intervallo $I$) tale che:
     $
       f(x) = f(x_0) + f'(x_0)(x - x_0) + 1 / 2 f''(c(x))(x - x_0)^2.
     $

  2. *Segno del resto e conclusione:* se $f''(y) > 0$ per ogni $y in I$, in particolare risulta $f''(c(x)) > 0$, da cui $1/2 f''(c(x))(x - x_0)^2 > 0$ per ogni $x != x_0$. Pertanto vale:
     $
       f(x) > f(x_0) + f'(x_0)(x - x_0) quad forall x != x_0,
     $
     che per la caratterizzazione del Teorema 4.2.1 equivale alla stretta convessità di $f$ su $I$. I casi deboli ($>=$) e di concavità ($<, <=$) seguono allo stesso modo invertendo i segni.
]

#nota-attenzione(titolo: [Attenzione — Intervalli di convessità e zeri di $f''$])[
  1. Come per la monotonia, gli intervalli di convessità e concavità vanno separati con *virgole*, *mai con il simbolo $union$*.
  2. La condizione $f''(x_0) = 0$ è *necessaria* (se $f''$ esiste) affinché $x_0$ sia punto di flesso, ma *non è sufficiente*: ad esempio $f(x) = x^4$ ha $f''(0) = 0$ ma è strettamente convessa ovunque (minimo locale in $0$).
]

Conviene chiarire entrambe le trappole appena segnalate, perché compaiono spesso nelle prove orali e scritte:
- *Domini sconnessi e intervalli separati:* $f(x) = 1/x$ su $RR without {0}$ ha $f''(x) = 2/x^3$, dunque è concava su $(-infinity, 0)$ e convessa su $(0, +infinity)$, ma non è corretto parlare di convessità sull'unione né chiamare $x_0 = 0$ «punto di flesso» (poiché $0 in.not dom f$).
- *$f''(x_0) = 0$ né necessaria né sufficiente per un flesso:* non è sufficiente (si pensi a $f(x) = x^4$ in $x_0 = 0$); e non è nemmeno necessaria se $f''(x_0)$ non esiste, come per $f(x) = x|x|$ in $0$ ($C^1 (RR)$, cambia concavità attraversando la tangente $y = 0$, senza possedere $f''(0)$) o $f(x) = root(3, x)$ in $0$.

// ============================================================
== Derivate successive, estremi locali e flessi
// ============================================================

Quando in un punto $x_0 in intA(dom f)$ si annulla $f''(x_0) = 0$, la formula di Taylor permette ancora di classificare la geometria locale attorno a $x_0$ individuando la *prima derivata non nulla di ordine $k >= 2$*, indipendentemente dal fatto che $f'(x_0)$ si annulli oppure no. A differenza del Teorema 3.6.1 (dedicato ai punti critici con $f'(x_0) = 0$), qui si confronta il grafico con la retta tangente in $x_0$, potendo così individuare anche flessi a *tangente obliqua*: ad esempio, per $f(x) = x + x^3$ in $x_0 = 0$ si ha $f'(0) = 1 != 0$, $f''(0) = 0$ e $f'''(0) = 6 > 0$, quindi $x_0 = 0$ è un punto di flesso ascendente con tangente obliqua $y = x$.

#block(breakable: false)[
  *Teorema 4.3.1 (Criterio generale delle derivate successive).* Sia $f$ #ipotesi[derivabile $n$ volte ($n >= 2$) in $x_0 in intA(dom f)$], ed esista $k in {2, 3, dots, n}$ tale che:
  $
    cases(
      f''(x_0) = dots.c = f^((k-1))(x_0) = 0 quad ("nessuna condizione intermedia se" k = 2),
      f^((k))(x_0) != 0
    )
  $
  (senza imporre ipotesi su $f'(x_0)$). Allora:
  1. Se $k$ è *pari*: $f^((k))(x_0) > 0 ==> f$ è *localmente strettamente convessa* in $x_0$ (e $x_0$ è *minimo locale stretto* se $f'(x_0) = 0$); $f^((k))(x_0) < 0 ==> f$ è *localmente strettamente concava* in $x_0$ (e $x_0$ è *massimo locale stretto* se $f'(x_0) = 0$).
  2. Se $k$ è *dispari*: $x_0$ è *punto di flesso* di $f$ (*ascendente* se $f^((k))(x_0) > 0$, *discendente* se $f^((k))(x_0) < 0$), a *tangente obliqua* se $f'(x_0) != 0$ oppure a *tangente orizzontale* se $f'(x_0) = 0$.
]

#dimostrazione(titolo: "Dimostrazione (Teorema 4.3.1)")[
  1. *Sviluppo dello scarto dalla retta tangente:* consideriamo la funzione scarto $g(x) = f(x) - [f(x_0) + f'(x_0)(x - x_0)]$. Poiché $f''(x_0) = dots.c = f^((k-1))(x_0) = 0$, la formula di Taylor di ordine $k$ centrata in $x_0$ fornisce:
     $
       g(x) = 1 / (k!) f^((k))(x_0)(x - x_0)^k + o((x - x_0)^k) quad "per " x -> x_0.
     $

  2. *Analisi del segno tramite il Lemma 3.6.1:* poiché $(f^((k))(x_0)) / (k!) != 0$, esiste un intorno forato $B_delta (x_0) without {x_0}$ su cui $g(x)$ ha lo stesso segno di $f^((k))(x_0)(x - x_0)^k$:
     - se $k$ è *pari*, $(x - x_0)^k > 0$ per ogni $x != x_0$: se $f^((k))(x_0) > 0$ si ha $g(x) > 0$, dunque il grafico sta strettamente sopra la tangente in $B_delta (x_0) without {x_0}$ (convessità locale stretta, e minimo locale stretto se $f'(x_0) = 0$); se $f^((k))(x_0) < 0$ si ha $g(x) < 0$ (concavità locale stretta, e massimo locale stretto se $f'(x_0) = 0$);
     - se $k$ è *dispari*, $(x - x_0)^k$ cambia segno attraversando $x_0$: se $f^((k))(x_0) > 0$ risulta $g(x) < 0$ su $(x_0 - delta, x_0)$ e $g(x) > 0$ su $(x_0, x_0 + delta)$ (*flesso ascendente*); se $f^((k))(x_0) < 0$ risulta $g(x) > 0$ a sinistra e $g(x) < 0$ a destra (*flesso discendente*).

  In ogni caso, il grafico si confronta direttamente con la tangente $y = f(x_0) + f'(x_0)(x - x_0)$, obliqua per $f'(x_0) != 0$ od orizzontale per $f'(x_0) = 0$.
]

Un secondo criterio operativo, valido anche quando $f''(x_0)$ *non esiste* o tutte le derivate successive in $x_0$ si annullano, sfrutta direttamente il cambio di segno di $f''$ in un intorno forato di $x_0$.

#block(breakable: false)[
  *Proposizione 4.3.2 (Flessi e convessità via cambio di segno di $f''$).* Sia $f in C^1 (B(x_0))$ #ipotesi[derivabile due volte in $B(x_0) without {x_0}$] (senza richiedere l'esistenza di $f''(x_0)$).
  1. Se $f'' > 0$ (risp. $< 0$) su tutto $B(x_0) without {x_0}$, allora $f$ è *strettamente convessa* (risp. *strettamente concava*) sull'intero intorno $B(x_0)$.
  2. Se $f''$ *cambia segno* attraversando $x_0$ in $B(x_0) without {x_0}$, allora $x_0$ è *punto di flesso* per $f$: *ascendente* se $f'' < 0$ a sinistra e $f'' > 0$ a destra di $x_0$, *discendente* nel caso opposto.
]

È proprio questo criterio a spiegare subito il comportamento di $f(x) = x |x|$ in $x_0 = 0$: pur non esistendo $f''(0)$, $f in C^1 (RR)$ soddisfa $f''(x) = -2 < 0$ per $x < 0$ e $f''(x) = 2 > 0$ per $x > 0$, quindi $x_0 = 0$ è un punto di flesso ascendente.

#esempio(titolo: "Esempi svolti: studio completo di convessità, flessi e posizione rispetto alla tangente", breakable: true)[
  1. *Studio di $f(x) = log(1 + x^2)$ su $RR$:* la funzione è pari, di classe $C^infinity (RR)$ poiché $1 + x^2 >= 1 > 0$ ovunque. Calcoliamo successivamente la derivata prima e la derivata seconda:
     $
       f'(x) = (2 x) / (1 + x^2), quad quad f''(x) = (2(1 + x^2) - 2 x (2 x)) / ((1 + x^2)^2) = (2(1 - x^2)) / ((1 + x^2)^2).
     $
     Poiché il denominatore è sempre strettamente positivo, il segno di $f''(x)$ dipende unicamente da $1 - x^2$:
     - per $x in (-1, 1)$ vale $f''(x) > 0$: dunque $f$ è *strettamente convessa* su $(-1, 1)$ (in particolare $x_0 = 0$ è minimo assoluto con $f(0) = 0$);
     - per $x < -1$ oppure $x > 1$ vale $f''(x) < 0$: dunque $f$ è *strettamente concava* su $(-infinity, -1)$, $(1, +infinity)$ (separati da virgola, mai uniti con $union$);
     - nei punti $x = -1$ e $x = 1$ la derivata seconda si annulla e cambia segno: $(-1, log 2)$ e $(1, log 2)$ sono entrambi *punti di flesso* a tangente obliqua. Ad esempio in $x_0 = 1$, la pendenza della tangente è $f'(1) = 1$, quindi la retta tangente ha equazione $y = log 2 + (x - 1)$: subito a sinistra di $1$ ($f'' > 0$) il grafico sta sopra tale retta, mentre subito a destra di $1$ ($f'' < 0$) passa al di sotto.
  2. *Studio di $g(x) = x e^(-x)$ su $RR$:* calcoliamo le prime due derivate:
     $
       g'(x) = (1 - x) e^(-x), quad quad g''(x) = (x - 2) e^(-x).
     $
     Poiché $e^(-x) > 0$ ovunque su $RR$, il segno di $g''$ coincide con quello di $x - 2$:
     - su $(2, +infinity)$ vale $g''(x) > 0$, dunque $g$ è strettamente convessa su $(2, +infinity)$;
     - su $(-infinity, 2)$ vale $g''(x) < 0$, dunque $g$ è strettamente concava su $(-infinity, 2)$;
     - in $x_0 = 2$ la derivata seconda cambia segno da negativa a positiva, quindi $(2, 2 e^(-2))$ è un *punto di flesso* a tangente obliqua di equazione $y = 2 e^(-2) - e^(-2)(x - 2) = e^(-2)(4 - x)$.
  3. *Studio completo della curva gaussiana $h(x) = e^(-x^2)$ su $RR$:* la funzione è strettamente positiva, pari e di classe $C^infinity (RR)$, con $lim_(x -> plus.minus infinity) h(x) = 0$. Calcoliamo le prime due derivate:
     $
       h'(x) = -2 x e^(-x^2), quad quad h''(x) = (-2 + 4 x^2) e^(-x^2) = 2(2 x^2 - 1) e^(-x^2).
     $
     Poiché $h'(x) = 0 <==> x = 0$ (massimo assoluto $h(0) = 1$), lo studio della convessità dipende dal fattore quadratico $2x^2 - 1$:
     - per $|x| < 1/sqrt(2)$, ossia $x in (-1/sqrt(2), 1/sqrt(2))$, vale $h''(x) < 0$: la curva a campana è *strettamente concava* in tutta la fascia centrale attorno al massimo;
     - per $|x| > 1/sqrt(2)$ vale $h''(x) > 0$: dunque $h$ è *strettamente convessa* sulle due code esterne $(-infinity, -1/sqrt(2))$, $(1/sqrt(2), +infinity)$, consentendo al grafico di raccordarsi dolcemente dall'alto all'asintoto orizzontale $y = 0$;
     - nei punti simmetrici $x = plus.minus 1/sqrt(2)$ la derivata seconda si annulla cambiando segno: $(-1/sqrt(2), e^(-1/2))$ e $(1/sqrt(2), e^(-1/2))$ sono due *punti di flesso* a tangente obliqua (con pendenze $h'(plus.minus 1/sqrt(2)) = minus.plus sqrt(2) e^(-1/2)$).
]
In chiusura, vale la pena notare un test rapido spesso utile per verificare rapidamente la *non convessità* di una funzione anche quando non è derivabile: nella Definizione 4.2.1, scegliendo $t = 1/2$ si ottiene la condizione del punto medio:
$
  f((x_1 + x_2) / 2) <= (f(x_1) + f(x_2)) / 2 quad forall x_1, x_2 in I.
$
Basta trovare una sola coppia di punti $x_1, x_2 in I$ in cui il valore nel punto medio supera la media aritmetica dei valori agli estremi per escludere immediatamente che $f$ sia convessa su $I$.

Dalla Definizione 4.2.1 seguono poi in modo naturale due applicazioni notevoli:
- *Disuguaglianza tra media geometrica e media aritmetica:* poiché $f(x) = log x$ ha $f''(x) = -1/x^2 < 0$ su $(0, +infinity)$, è strettamente concava; presi dunque due numeri positivi qualunque $a, b > 0$ con $t = 1/2$, si ha:
  $
    log((a + b) / 2) >= 1/2 log a + 1/2 log b = log sqrt(a b) ==> sqrt(a b) <= (a + b) / 2,
  $
  con uguaglianza se e solo se $a = b$.
- *Punti di flesso nello studio qualitativo dei grafici:* combinando concavità e asintoti, spesso è possibile dedurre *a priori* l'esistenza di un punto di flesso anche prima di calcolare $f''(x)$. Se infatti una funzione $C^2$ tende orizzontalmente a $0$ dall'alto per $x -> +infinity$ dopo aver raggiunto un massimo locale in $x_0$ (dove $f''(x_0) < 0$), da concava non potrebbe scendere asintoticamente verso $y = 0$: deve cambiare curvatura almeno una volta in $(x_0, +infinity)$ diventando convessa.

#mappa-decisionale("Schema rapido di classificazione (convessità e flessi)")[
  - *Locale ($f$ derivabile 2 volte in $x_0$):* $f''(x_0) > 0 =>$ strett. convessa; $f''(x_0) < 0 =>$ strett. concava; $x_0$ flesso $=> f''(x_0) = 0$ (necessaria, non sufficiente: $f(x) = x^4$ in $0$).
  - *Globale ($I$ aperto):* $f'' >= 0$ su $I =>$ convessa su $I$; $f'' > 0$ su $I =>$ strett. convessa su $I$ (analogo per la concavità con $<=$ e $<$).
  - *Derivate successive ($f''(x_0) = 0$, con $f'(x_0)$ qualsiasi):* cerca il minimo $k >= 2$ con $f^((k))(x_0) != 0$; $k$ pari dà convessità/concavità locale stretta (e minimo/massimo locale se $f'(x_0) = 0$), $k$ dispari dà flesso (ascendente/discendente, a tangente obliqua se $f'(x_0) != 0$); per $f in C^1$ senza $f''(x_0)$ usa il cambio di segno di $f''$ su $B(x_0) without {x_0}$.
]

=== Sguardo d'insieme su monotonia e concavità nello studio di funzione

Concludiamo illustrando come la conoscenza simultanea dei segni di $f'$ e $f''$ permetta di controllare con sicurezza l'andamento completo di una curva razionale classica: consideriamo $f(x) = x / (1 + x^2)$ su $RR$.
1. *Simmetrie e comportamento agli estremi:* $f$ è *dispari* ($f(-x) = -f(x)$), di classe $C^infinity (RR)$, con $lim_(x -> plus.minus infinity) f(x) = 0$ (asintoto orizzontale $y = 0$, positivo a destra e negativo a sinistra).
2. *Derivata prima (monotonia ed estremi):*
   $
     f'(x) = frac(1 - x^2, (1 + x^2)^2),
   $
   da cui $f'(x) > 0$ su $(-1, 1)$ e $f'(x) < 0$ su $(-infinity, -1)$, $(1, +infinity)$: quindi $(-1, -1/2)$ è minimo assoluto e $(1, 1/2)$ è massimo assoluto.
3. *Derivata seconda (concavità e tre flessi):* derivando $f'(x)$ otteniamo:
   $
     f''(x) = frac(2 x (x^2 - 3), (1 + x^2)^3).
   $
   Il segno del numeratore cambia in $x = -sqrt(3)$, $x = 0$ e $x = sqrt(3)$: su $(0, sqrt(3))$ la curva è *concava* (scende verso l'asse passando per il massimo in $1$), poi in $x = sqrt(3)$ cambia concavità diventando *convessa* su $(sqrt(3), +infinity)$ per adagiarsi dall'alto sull'asintoto orizzontale $y = 0$; per disparità lo stesso raccordo avviene a sinistra passando per il flesso di simmetria $x = 0$ (con retta tangente $y = x$) e $x = -sqrt(3)$.

#block(breakable: false)[
  #align(center)[
    #cetz.canvas(length: 1.2cm, {
      import cetz.draw: *
      let sy = 2.4

      line((-4.4, 0), (4.6, 0), stroke: 0.75pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.7))
      line((0, -1.65), (0, 1.75), stroke: 0.75pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.7))
      content((4.75, -0.15), text(size: 8.5pt)[$x$])
      content((0.18, 1.78), text(size: 8.5pt)[$y$])

      line((-0.65, -0.65 * sy), (0.65, 0.65 * sy), stroke: (paint: c-vel, dash: "dashed", thickness: 0.85pt))
      content((-0.48, -1.35), text(size: 7.5pt, fill: c-vel)[$y = x$])

      let pts = range(0, 161).map(i => { let x = -4.2 + i * 8.4 / 160; (x, sy * x / (1 + x * x)) })
      line(..pts, stroke: 1.5pt + c-norm)

      let r3 = calc.sqrt(3)
      let f3 = r3 / 4
      for (xv, yv, col) in ((-r3, -f3, c-forza), (-1, -0.5, c-vel), (0, 0, c-forza), (1, 0.5, c-vel), (r3, f3, c-forza)) {
        if xv != 0 {
          line((xv, 0), (xv, sy * yv), stroke: (paint: c-aux, dash: "dotted", thickness: 0.65pt))
        }
        circle((xv, sy * yv), radius: 0.06, fill: col, stroke: none)
      }

      content((1, -0.22), text(size: 7.5pt)[$1$])
      content((-1, 0.22), text(size: 7.5pt)[$-1$])
      content((r3, -0.24), text(size: 7.5pt, fill: c-forza)[$sqrt(3)$])
      content((-r3, 0.24), text(size: 7.5pt, fill: c-forza)[$-sqrt(3)$])

      content((1.25, sy * 0.5 + 0.26), text(size: 7.5pt, fill: c-vel)[$"Max" (1, 1/2)$])
      content((-1.62, -sy * 0.5 - 0.25), text(size: 7.5pt, fill: c-vel)[$"Min" (-1, -1/2)$])
      content((r3 + 0.62, sy * f3 + 0.16), text(size: 7pt, fill: c-forza)[flesso])
      content((-r3 - 0.62, -sy * f3 - 0.18), text(size: 7pt, fill: c-forza)[flesso])
    })
  ]
  #dida[Grafico completo di $f(x) = x / (1 + x^2)$: estremi assoluti in $plus.minus 1$, tre punti di flesso in $0$ e $plus.minus sqrt(3)$, tangente obliqua $y = x$ nell'origine e asintoto orizzontale $y = 0$.]
]

#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Trasformatore trifase

Un trasformatore trifase può essere realizzato collegando tre unità monofase identiche oppure riunendo i tre circuiti magnetici in un unico nucleo. A differenza del caso monofase, la presenza di tre avvolgimenti primari e tre secondari consente diverse configurazioni di collegamento, che determinano sia il legame tra rapporto di trasformazione e rapporto spire, sia lo sfasamento tra le terne di tensioni.

== Struttura magnetica e convenzioni

La soluzione più immediata consiste in un banco di tre trasformatori monofase collegati sul primario (fasi $R$, $S$, $T$) e sul secondario (fasi $r$, $s$, $t$). Se si accostano le tre colonne prive di avvolgimenti in un'unica colonna centrale di ritorno, questa è percorsa dal flusso omopolare:

$ Phi_0 = Phi_R + Phi_S + Phi_T $

Nell'ipotesi di #ipotesi[alimentazione simmetrica e carico equilibrato], i tre flussi formano una terna simmetrica la cui somma istantanea è identicamente nulla ($overline(Phi)_R + overline(Phi)_S + overline(Phi)_T = 0$). La colonna centrale non trasporta flusso e può essere eliminata. La struttura simmetrica a tre colonne disposte a $120 degree$ con gioghi a stella risulta però troppo complessa da laminare; nella pratica costruttiva si adotta quasi sempre il *nucleo a tre colonne* a laminazione planare.

#figrid(
  [
    Nel nucleo planare a tre colonne i due gioghi orizzontali collegano le tre colonne verticali, ciascuna avvolta da una bobina primaria ($N_1$) e una secondaria ($N_2$) concentriche. La bobina di bassa tensione ($N_2$, conduttore di sezione maggiore) è posta all'interno, vicino al nucleo a potenziale di terra, così da ridurre gli spessori di isolamento; quella di alta tensione ($N_1$, più spire di sezione minore) è all'esterno. La colonna centrale presenta un percorso magnetico leggermente più breve rispetto alle laterali, ma la dissimmetria è trascurabile.
  ],
  [
    #fig-safe(include "../../figs/sorgenti-c4-p1-01.typ") /* figura sorgenti-c4-p1-01, pagina 9: Sezione frontale del nucleo planare a tre colonne con giogo superiore, giogo inferiore, bo */
  ],
)

Per lo studio analitico in regime sinusoidale assumiamo, oltre ad alimentazione simmetrica e carico equilibrato, le ipotesi di #ipotesi[simmetria magnetica delle colonne, linearità del nucleo e uguaglianza elettrica delle tre fasi] primarie e secondarie. Ogni colonna si comporta allora come un'unità monofase con rapporto spire $N_1 \/ N_2$.

In un sistema trifase il centro stella può non essere accessibile o non esistere affatto (come nei collegamenti a triangolo), mentre i tre morsetti di linea sono sempre misurabili. Pertanto, se non diversamente specificato, in ambito trifase il termine *tensione* — e in particolare *tensione a primario* o *tensione a secondario* — indica sempre la *tensione concatenata* (linea-linea) in valore efficace. La tensione ai capi di un singolo avvolgimento prende il nome di *tensione di fase* (che coincide con la *tensione stellata* solo nel collegamento a stella).

== Collegamenti, rapporto di trasformazione e gruppi

Gli avvolgimenti di ciascun lato del trasformatore possono essere collegati a *stella* (simbolo Y sul lato alta tensione, y sul lato bassa tensione) oppure a *triangolo* (D / d). Esiste inoltre il collegamento a *zig-zag* (Z / z), che divide ogni fase secondaria in due semibobine su colonne diverse per ottenere uno sfasamento analogo al collegamento triangolo-stella mantenendo accessibile il centro stella.

Il *rapporto di trasformazione* $t$ è definito per convenzione normativa come il rapporto tra le tensioni nominali *concatenate* a vuoto:

$ t = V_(1 N) / V_(2 N) = V_(1 N) / V_(2 0) $

Poiché il rapporto spire $N_1 \/ N_2$ lega le forze elettromotrici sulle singole bobine ($E_1 \/ E_2 = N_1 \/ N_2$), il legame tra $t$ e $N_1 \/ N_2$ dipende dal tipo di connessione:
- *collegamenti omonimi* (stella-stella Yy, triangolo-triangolo Dd): le tensioni concatenate stanno nello stesso rapporto delle tensioni di bobina, dunque $t = N_1 \/ N_2$;
- *collegamenti eteronimi* (stella-triangolo Yd, triangolo-stella Dy): su un lato la concatenata coincide con la tensione di bobina mentre sull'altro ne differisce di un fattore $sqrt(3)$, pertanto:

$ t = sqrt(3) dot N_1 / N_2 quad ("stella-triangolo Yd"), quad t = 1 / sqrt(3) dot N_1 / N_2 quad ("triangolo-stella Dy") $

#nota-attenzione(titolo: "Attenzione — Rapporto di trasformazione e rapporto spire")[
  Il rapporto di trasformazione $t = V_(1 N) \/ V_(2 N)$ è sempre riferito alle tensioni concatenate e coincide con il rapporto spire $N_1 \/ N_2$ *solo* nei collegamenti omonimi (Yy e Dd). Nei collegamenti eteronimi (Yd e Dy) interviene il fattore $sqrt(3)$ o $1 \/ sqrt(3)$.
]

Oltre a modificare il modulo di $t$, il collegamento degli avvolgimenti introduce uno sfasamento angolare tra la terna delle tensioni concatenate secondarie e quella primaria. Si definisce *gruppo* del trasformatore un codice formato dalla sigla letterale delle connessioni (maiuscola per l'alta tensione o primario, minuscola per la bassa tensione o secondario) seguita dall'*indice orario* $n$:

$ n = beta / (30 degree) in {0, 1, dots, 11} $

dove $beta$ è l'angolo di cui la terna delle tensioni concatenate lato bassa tensione *ritarda* (rotazione in senso orario nel piano fasoriale) rispetto alla corrispondente terna lato alta tensione. Per determinarlo si confrontano due tensioni concatenate omonime, ad esempio $overline(V)'_(1 2)$ e $overline(V)''_(1 2)$, costruite a partire dalle forze elettromotrici di colonna $overline(E)'_k$ e $overline(E)''_k$, che sono in fase se gli avvolgimenti sono avvolti nello stesso senso.

#figrid(
  columns: (1.35fr, 0.65fr),
  [
    Nel gruppo *Dy11* il primario è collegato a triangolo e il secondario a stella: la concatenata primaria coincide con una tensione di bobina ($overline(V)'_(1 2) = overline(E)'_1$), mentre la concatenata secondaria è la differenza $overline(V)''_(1 2) = overline(E)''_1 - overline(E)''_2$, in anticipo di $30 degree$ rispetto a $overline(E)''_1$. Misurando il ritardo in senso orario da $overline(V)'_(1 2)$ a $overline(V)''_(1 2)$ si ottiene $beta = 330 degree$, da cui $n = 330 degree \/ 30 degree = 11$. Invertendo il senso di chiusura del triangolo primario si ottiene invece il gruppo *Dy5*, con tensioni concatenate lato bassa tensione in ritardo di $beta = 150 degree$ ($n = 5$).
  ],
  [
    #fig-safe(include "../../figs/sorgenti-c4-p1-02.typ") /* figura sorgenti-c4-p1-02, pagina 19: Diagramma fasoriale del gruppo Dy11: vettore verticale blu $overline(V)'_(1 2)$ verso l'al */
  ],
)

Nei collegamenti stella-stella con centri stella realizzati sullo stesso lato dei morsetti corrispondenti si ha $beta = 0 degree$ (gruppo *Yy0*); invertendo il lato del centro stella su uno degli avvolgimenti le tensioni si oppongono di fase ($beta = 180 degree$, gruppo *Yy6*). La tabella riassume i gruppi più frequenti.

#table(
  columns: (auto, 1fr, auto, auto),
  align: (left, left, center, center),
  table.header([*Gruppo*], [*Collegamento (AT – BT)*], [*Ritardo $beta$ (BT vs AT)*], [*Relazione $t$ vs $N_1 \/ N_2$*]),
  [Yy0], [Stella – stella (stesso senso)], [$0 degree$], [$t = N_1 \/ N_2$],
  [Yy6], [Stella – stella (senso opposto)], [$180 degree$], [$t = N_1 \/ N_2$],
  [Dy5], [Triangolo – stella], [$150 degree$], [$t = (N_1 \/ N_2) \/ sqrt(3)$],
  [Dy11], [Triangolo – stella], [$330 degree$], [$t = (N_1 \/ N_2) \/ sqrt(3)$],
)

Tenendo conto dello sfasamento $beta$, si introduce il *rapporto di trasformazione complesso*:

$ overline(t) = overline(V)'_N / overline(V)''_N = t e^(j beta) $

Nel *funzionamento in parallelo* di due trasformatori trifase A e B, oltre alle condizioni già viste per il monofase, è indispensabile l'uguaglianza del rapporto complesso $overline(t)_A = overline(t)_B$: le macchine devono avere lo stesso rapporto di trasformazione $t$ e appartenere allo *stesso gruppo*, altrimenti al secondario si instaurerebbe una differenza di potenziale tra fasi sfasate su un percorso di cortocircuito.

== Circuito monofase equivalente e prove trifase

Per i calcoli di esercizio, indipendentemente dal collegamento interno reale delle bobine, un trasformatore trifase alimentato simmetricamente con carico equilibrato può sempre essere sostituito da un trasformatore equivalente *Yy0* avente lo stesso rapporto di trasformazione $t = V_(1 N) \/ V_(2 N)$, le stesse tensioni concatenate, le stesse correnti di linea, le stesse perdite e la stessa caduta di tensione; differisce solo lo sfasamento angolare $beta$ tra primario e secondario, ininfluente sui moduli e sulle potenze.

Se il carico è collegato a triangolo con impedenza di lato $overline(Z)_Delta$, lo si trasforma preventivamente nel carico a stella equivalente di impedenza $overline(Z)_Y = overline(Z)_Delta \/ 3$. Tale trasformazione matematica non va confusa con il ricollegamento fisico di un carico da triangolo a stella: a pari tensione concatenata, ricollegare fisicamente le stesse impedenze a stella riduce la corrente assorbita di circa un fattore $3$.

Nel modello stella-stella equilibrato tutti i centri stella si trovano allo stesso potenziale e possono essere idealmente uniti, consentendo di studiare una sola fase tramite il *circuito equivalente monofase a L*.

#fig-safe(include "../../figs/sorgenti-c4-p1-03.typ", caption: [Circuito equivalente monofase a L con impedenza di cortocircuito riferita al secondario.]) /* figura sorgenti-c4-p1-03, pagina 24: Circuito equivalente monofase a L del trasformatore trifase con impedenza di cortocircuito */

Nel circuito monofase compaiono le *tensioni stellate* ($V_(1 "fase") = V_1 \/ sqrt(3)$, $V_(2 0 "fase") = V_(2 0) \/ sqrt(3)$, $V_(2 "fase") = V_2 \/ sqrt(3)$) e le *correnti di linea* ($I_1$, $I_2$), mentre la potenza attiva, reattiva o apparente di ciascuna fase è un terzo della corrispondente potenza trifase. Dalla potenza apparente nominale trifase si ricavano le correnti nominali di linea:

$ S_N = sqrt(3) V_(1 N) I_(1 N) = sqrt(3) V_(2 N) I_(2 N) $

I parametri del circuito a L si determinano dalle prove a vuoto e in cortocircuito trifase, nelle quali $P_0$, $Q_0$, $P_"cc"$, $Q_"cc"$ sono le potenze complessive delle tre fasi e le tensioni sono concatenate.

*Prova a vuoto* (riferita al primario, noti $V_(1 N)$, $I_0$, $P_0$): il fattore di potenza e la potenza reattiva valgono $cos phi_0 = P_0 \/ (sqrt(3) V_(1 N) I_0)$ e $Q_0 = P_0 tan phi_0$. Poiché alla singola fase compete la tensione $V_(1 N) \/ sqrt(3)$ e un terzo delle potenze totali, il fattore $3$ si elide e si ottiene:

$ R'_"fe" = (V_(1 N) \/ sqrt(3))^2 / (P_0 \/ 3) = V_(1 N)^2 / P_0, quad X'_m = V_(1 N)^2 / Q_0 $

*Prova in cortocircuito* (riferita al secondario, noti $V_(2 "cc")$, $I_(2 N)$, $P_"cc"$ o $P_"cc" % = 100 P_"cc" \/ S_N$ e $cos phi_"cc"$): si ha $cos phi_"cc" = P_"cc" \/ (sqrt(3) V_(2 "cc") I_(2 N))$ e $Q_"cc" = P_"cc" tan phi_"cc"$. Poiché ogni fase è percorsa dalla corrente di linea $I_(2 N)$ e dissipa $P_"cc" \/ 3$:

$ R''_"cc" = P_"cc" / (3 I_(2 N)^2), quad X''_"cc" = Q_"cc" / (3 I_(2 N)^2) = R''_"cc" tan phi_"cc", quad overline(Z)''_"cc" = R''_"cc" + j X''_"cc" $

Le tensioni concatenate di cortocircuito valgono $V_(1 "cc") = sqrt(3) Z'_"cc" I_(1 N)$ e $V_(2 "cc") = sqrt(3) Z''_"cc" I_(2 N)$, con $v_"cc" % = 100 V_"cc" \/ V_N$ uguale sui due lati.

#nota-attenzione(titolo: "Attenzione — Fattori √3 e 3 nel passaggio monofase–trifase")[
  Nelle espressioni di $R'_"fe"$ e $X'_m$ in funzione delle tensioni concatenate il fattore $3$ scompare perché $(V_(1 N) \/ sqrt(3))^2$ e $P_0 \/ 3$ si semplificano; nelle espressioni di $R''_"cc"$ e $X''_"cc"$ in funzione della corrente di linea $I_(2 N)$, invece, il denominatore $3 I_(2 N)^2$ va sempre mantenuto esplicito.
]

== Funzionamento a carico, cortocircuito e rendimento

Con il circuito monofase equivalente si calcolano la caduta di tensione, la corrente di guasto e il rendimento riportando sempre i risultati alle grandezze trifase. La *caduta di tensione industriale* (differenza tra moduli delle tensioni concatenate a vuoto e a carico) vale:

$ Delta V = V_(2 0) - V_2 approx sqrt(3) I_2 (R''_"cc" cos phi_2 + X''_"cc" sin phi_2) $

In forma percentuale, posto il fattore di carico $alpha = I_2 \/ I_(2 N)$, il fattore $sqrt(3)$ è già inglobato in $v_"cc" %$, quindi $Delta v % = v_"cc" % alpha (cos phi_"cc" cos phi_2 + sin phi_"cc" sin phi_2)$.

In caso di *guasto trifase franco* ai morsetti secondari con alimentazione a tensione nominale, la tensione di fase $V_(2 0) \/ sqrt(3)$ insiste interamente sull'impedenza $Z''_"cc"$, generando una corrente di cortocircuito molto elevata (tipicamente $15$–$30$ volte $I_(2 N)$):

$ I_(2 "cc") = V_(2 0) / (sqrt(3) Z''_"cc") = V_(2 0) / (sqrt(3) sqrt((R''_"cc")^2 + (X''_"cc")^2)) $

Il *rendimento* reale e il *rendimento convenzionale* (che approssima $V_2 approx V_(2 N)$) si scrivono con le potenze trifase complessive:

$ eta = (sqrt(3) V_2 I_2 cos phi_2) / (sqrt(3) V_2 I_2 cos phi_2 + 3 R''_"cc" I_2^2 + P_0), quad eta_"conv" = (alpha S_N cos phi_2) / (alpha S_N cos phi_2 + alpha^2 P_"cc" + P_0) $

#nota-metodo(titolo: "Procedura — Analisi del trasformatore trifase agli esercizi")[
  + Disegnare il circuito monofase equivalente a L (tensioni stellate $V_(1 N) \/ sqrt(3)$ e $V_(2 0) \/ sqrt(3)$, ramo trasversale $R'_"fe"$, $X'_m$ al primario, serie $R''_"cc"$, $X''_"cc"$ al secondario).
  + Calcolare $I_(1 N) = S_N \/ (sqrt(3) V_(1 N))$ e $I_(2 N) = S_N \/ (sqrt(3) V_(2 0))$ dai dati di targa.
  + Ricavare $R''_"cc"$, $X''_"cc"$ dividendo le potenze di cortocircuito per $3 I_(2 N)^2$, e $R'_"fe"$, $X'_m$ con $V_(1 N)^2 \/ P_0$ e $V_(1 N)^2 \/ Q_0$.
  + Valutare caduta di tensione concatenata $Delta V$ (fattore $sqrt(3)$), $V_c = V_(2 0) - Delta V$, perdite nel rame $3 R''_"cc" I_c^2$, rendimento $eta$ e $I_(2 "cc")$.
]

== Esempio d'esame

#esempio-esame[Parametri del circuito a L, funzionamento a carico e cortocircuito][
  Un trasformatore trifase alimentato a tensione nominale presenta i seguenti dati di targa: $S_N = 630 #u("kVA")$, $V_(1 N) \/ V_(2 0) = 15000 #u("V") \/ 400 #u("V")$, $P_0 = 600 #u("W")$, $I_0 % = 2.1 %$, $P_"cc" % = 4.2 %$, $cos phi_"cc" = 0.32$. Al secondario viene collegato un carico ohmico-induttivo che assorbe $I_c = 350 #u("A")$ con $cos phi_c = 0.85$. Determinare i parametri del circuito equivalente a L, $cos phi_0$, la tensione sul carico $V_c$, il rendimento $eta$ e la corrente di cortocircuito $I_(2 "cc")$.

  #lead[*a) Parametri longitudinali di cortocircuito riferiti al secondario.*]
  Calcoliamo la corrente nominale secondaria e le potenze di cortocircuito:
  $ I_(2 N) = S_N / (sqrt(3) V_(2 0)) = (630 dot 10^3) / (sqrt(3) dot 400) = 909.33 #u("A"), quad P_"cc" = (P_"cc" %) / 100 S_N = 0.042 dot 630 dot 10^3 = 26460 #u("W") $
  Da $Q_"cc" = P_"cc" tan(arccos(0.32)) = 78.31 #u("kvar")$ si ottengono resistenza e reattanza di cortocircuito:
  $ R''_"cc" = P_"cc" / (3 I_(2 N)^2) = 26460 / (3 dot 909.33^2) = 0.0107 #u("Ω") = 10.7 #u("mΩ"), quad X''_"cc" = Q_"cc" / (3 I_(2 N)^2) = 0.0316 #u("Ω") = 31.6 #u("mΩ") $

  #lead[*b) Fattore di potenza a vuoto e parametri trasversali riferiti al primario.*]
  Ricaviamo la corrente nominale e la corrente a vuoto al primario:
  $ I_(1 N) = S_N / (sqrt(3) V_(1 N)) = (630 dot 10^3) / (sqrt(3) dot 15000) = 24.25 #u("A"), quad I_(1 0) = (I_0 %) / 100 I_(1 N) = 0.021 dot 24.25 = 0.509 #u("A") $
  Il fattore di potenza e la potenza reattiva a vuoto risultano:
  $ cos phi_0 = P_0 / (sqrt(3) V_(1 N) I_(1 0)) = 600 / (sqrt(3) dot 15000 dot 0.509) = 0.0454, quad Q_0 = P_0 tan(arccos(0.0454)) = 1.3216 dot 10^4 #u("var") $
  I parametri del ramo derivato al primario valgono quindi:
  $ R'_"fe" = V_(1 N)^2 / P_0 = 15000^2 / 600 = 375 #u("kΩ"), quad X'_m = V_(1 N)^2 / Q_0 = 15000^2 / (1.3216 dot 10^4) = 17.02 #u("kΩ") $

  #lead[*c) Tensione ai morsetti del carico, rendimento e corrente di cortocircuito.*]
  Con $sin phi_c = sin(arccos(0.85)) = 0.5268$, la caduta di tensione industriale concatenata e la tensione sul carico sono:
  $ Delta V = sqrt(3) I_c (R''_"cc" cos phi_c + X''_"cc" sin phi_c) = sqrt(3) dot 350 dot (0.0107 dot 0.85 + 0.0316 dot 0.5268) = 15.58 #u("V") $
  La tensione concatenata ai morsetti del carico vale quindi $V_c = V_(2 0) - Delta V = 400 - 15.58 = 384.42 #u("V")$.
  La potenza attiva sul carico è $P_c = sqrt(3) V_c I_c cos phi_c = 198.08 #u("kW")$; aggiungendo le perdite nel rame $3 R''_"cc" I_c^2 = 3.92 #u("kW")$ e le perdite nel ferro $P_0 = 0.60 #u("kW")$, il rendimento vale:
  $ eta = P_c / (P_c + 3 R''_"cc" I_c^2 + P_0) dot 100 = 97.77 % $
  Infine, per un cortocircuito trifase franco ai morsetti secondari:
  $ I_(2 "cc") = V_(2 0) / (sqrt(3) sqrt((R''_"cc")^2 + (X''_"cc")^2)) = 400 / (sqrt(3) sqrt(0.0107^2 + 0.0316^2)) = 6928 #u("A") = 6.928 #u("kA") $
]

#nota-esame(titolo: "Quiz d'esame")[
  - *53.* Il rapporto di trasformazione $t = V_(1 N) \/ V_(2 N)$ in un trasformatore trifase è: → _uguale al rapporto spire $N_1 \/ N_2$ solo nel caso di collegamenti omonimi_;
  - *55.* Un trasformatore trifase del gruppo Dy11 prevede: → _collegamento triangolo (primario) – stella (secondario) con tensioni concatenate lato bassa tensione in ritardo di $330 degree$_.
]

#import "@preview/cetz:0.3.4": canvas, draw
#set page(margin: 1.5cm)
#set text(lang: "it", size: 11pt)
#set par(justify: true)
#let nota(body) = block(
  width: 100%,
  fill: luma(240),
  inset: 8pt,
  radius: 3pt,
  breakable: false,
  body,
)

#set heading(numbering: "1.")
= *Calettamenti e Collegamenti Mozzo-Albero*

== Calettamento Mozzo-Albero
#align(center, image("images/calettamenti/fig_calettamenti_5574.png", width: 80%))

Un'applicazione fondamentale della teoria dei *solidi assialsimmetrici* è il collegamento *albero-mozzo*, comunemente noto come *calettamento* (o *forzamento*). L'obiettivo primario è il *fissaggio solidale* di accessori su un albero rotante — quali anelli interni di cuscinetti, ruote dentate, volani o dischi di turbina — tramite una *pressione di contatto* tra superficie interna del mozzo e superficie esterna dell'albero, così da impedire qualsiasi *scorrimento relativo* e far comportare i due corpi come un'entità unica durante la rotazione.

Per realizzare il forzamento si parte da una condizione geometrica di *interferenza*: il *diametro interno del mozzo* $D_("mi")$ è strettamente inferiore al *diametro esterno dell'albero* $D_("ae")$. A seguito dell'assemblaggio, i due corpi raggiungono un equilibrio elastico assumendo un diametro comune intermedio, definito *diametro di calettamento nominale* $D_c$, scambiandosi una *pressione di forzamento* $p$ che agisce come *pressione interna* per il mozzo ($p_i = p$) e come *pressione esterna* per l'albero ($p_e = p$). Di conseguenza:
- l'*albero* subisce uno stato di *compressione* (*cerchiamento* da parte del mozzo), con distribuzione radiale/circonferenziale non lineare se _cavo_ e *costante (uniforme)* se _pieno_ (poiché $B = 0$ per assenza di foro interno);
- il *mozzo* subisce uno stato di *trazione* (*dilatazione* imposta dall'albero).

In progettazione la pressione $p$ deve soddisfare simultaneamente due requisiti opposti:
- *requisito funzionale:* garantire la trasmissione integrale del *momento torcente* $M_t$ senza *slittamento* relativo;
- *requisito strutturale (sicurezza):* mantenere le tensioni entro i limiti ammissibili contro *snervamento*, *rottura statica* e *fatica*.

Industrialmente il calettamento si esegue con *presse idrauliche* (a temperatura ambiente, vincendo l'attrito assiale) oppure sfruttando la *dilatazione termica* — raffreddando l'albero (es. in *azoto liquido*) e/o riscaldando il mozzo (es. riscaldamento a induzione) per creare un gioco temporaneo di inserimento. _(Riferimenti: Giovannozzi 1965, Decker 1982, UNI 6387, UNI 7218.)_

=== Trasmissione di un Momento Torcente 
#block(breakable: false)[
  #grid(
    columns: (1.15fr, 0.85fr),
    column-gutter: 1.2em,
    align: (left + horizon, center + horizon),
    [
      La relazione tra il *momento torcente trasmissibile* $M_t$ e la *pressione di forzamento* $p$ si ricava analizzando le azioni locali all'interfaccia cilindrica di raggio $r = D_c \/ 2$ e profondità assiale $b$ (*lunghezza dell'accoppiamento forzato*). Su un elemento infinitesimo di superficie di arco $r dif theta$ agisce una *forza normale radiale* $dif N$:
      $ dif N = p dot b dot r dot dif theta $
      In presenza di un *coefficiente di attrito* $f$ tra le superfici a contatto, tale azione normale genera una *forza elementare d'attrito tangenziale* $dif T$:
      $ dif T = f dot dif N = f dot p dot b dot r dot dif theta $
     
    ],
    [#include "figs/calettamenti/calettamenti-fig01.typ"],
  )
]
 _(Attenzione notazionale: qui $dif N$ e $dif T$ indicano rispettivamente l'azione normale radiale e quella tangenziale d'attrito sulla superficie di contatto, non lo sforzo normale e il taglio della trave.)_ \
 
Integrando il momento della forza elementare d'attrito rispetto all'asse (braccio $r = D_c \/ 2$) sull'intera circonferenza di contatto si ricava il *momento torcente trasmissibile*:
$ M_t = integral_0^(2 pi) dif T dot r = 2 pi dot r^2 dot b dot f dot p $

Esplicitando $p$ in funzione del diametro di calettamento $D_c = 2r$, si ottiene la *pressione minima di forzamento* necessaria a trasmettere il momento richiesto:
$ p = frac(2 dot M_t, pi dot D_c^2 dot b dot f) $

=== Tensioni e Spostamenti Radiali
Il calcolo tensionale applica direttamente la *teoria di Lamé* (solidi assialsimmetrici a parete spessa), considerando la fase di assemblaggio in cui l'accessorio non è ancora caricato esternamente:
- *Albero* (pressione interna nulla $p_i = 0$, pressione esterna $p_e = p$): le tensioni radiale $sigma_r$ e circonferenziale $sigma_c$ e lo spostamento radiale $u_a$ valutati a un *raggio generico* $D \/ 2$ valgono:
$ sigma_r = - p frac(1 - (D_("ai") / D)^2, 1 - (D_("ai") / D_("ae"))^2), quad sigma_c = - p frac(1 + (D_("ai") / D)^2, 1 - (D_("ai") / D_("ae"))^2) $
$ u_a = - p frac(D, 2 E) frac((1 - nu) + (D_("ai") / D)^2 (1 + nu), 1 - (D_("ai") / D_("ae"))^2) $
- *Mozzo* (pressione interna $p_i = p$, pressione esterna nulla $p_e = 0$): analogamente, al *raggio generico* $D \/ 2$ si ha:
$ sigma_r = - p frac((D_("mi") / D)^2 - (D_("mi") / D_("me"))^2, 1 - (D_("mi") / D_("me"))^2), quad sigma_c = p frac((D_("mi") / D)^2 + (D_("mi") / D_("me"))^2, 1 - (D_("mi") / D_("me"))^2) $
$ u_m = + p frac(D, 2 E) frac((1 + nu)(D_("mi") / D)^2 + (1 - nu)(D_("mi") / D_("me"))^2, 1 - (D_("mi") / D_("me"))^2) $

Valutando gli spostamenti ai *bordi in contatto* ($D = D_("mi")$ per il mozzo, $D = D_("ae")$ per l'albero) e introducendo i rapporti diametrali $beta_m = D_("mi") \/ D_("me")$ e $beta_a = D_("ai") \/ D_("ae")$, si racchiudono proprietà elastiche ($E, nu$) e geometria in due parametri detti *deformabilità* del mozzo ($delta_m$) e dell'albero ($delta_a$):

#block(breakable: false)[
  - *Deformabilità del mozzo:*
  $ delta_m = frac(1, E_m) frac((1 + nu_m) + (D_("mi") / D_("me"))^2 (1 - nu_m), 1 - (D_("mi") / D_("me"))^2) = frac(1, E_m) frac((1 + nu_m) + beta_m^2 (1 - nu_m), 1 - beta_m^2) $
  - *Deformabilità dell'albero* (*cavo* e, nel caso limite $D_("ai") = 0$, *albero pieno*):
  $ delta_a = frac(1, E_a) frac((1 - nu_a) + (D_("ai") / D_("ae"))^2 (1 + nu_a), 1 - (D_("ai") / D_("ae"))^2) = frac(1, E_a) frac((1 - nu_a) + beta_a^2 (1 + nu_a), 1 - beta_a^2) quad arrow.r.double quad delta_(a,"pieno") = frac(1 - nu_a, E_a) $
]

Con l'introduzione di $delta_m$ e $delta_a$, gli *spostamenti radiali ai bordi di contatto* assumono la forma compatta fondamentale:
$ u_("mi") = + p frac(D_("mi"), 2) delta_m, quad u_("ae") = - p frac(D_("ae"), 2) delta_a $
dove il segno negativo in $u_("ae")$ evidenzia la contrazione radiale dell'albero compresso.

=== Interferenza Diametrale e Pressione di Forzamento
Gli spostamenti radiali del bordo esterno dell'albero ($u_("ae") < 0$, compresso verso l'interno) e del bordo interno del mozzo ($u_("mi") > 0$, teso verso l'esterno) definiscono geometricamente l'*interferenza diametrale* $i$ (la "sovrapposizione" teorica iniziale dei diametri prima del forzamento, con fattore $2$ di conversione da raggio a diametro):
$ i = 2 (abs(u_("ae")) + abs(u_("mi"))) = p dot (D_("ae") dot delta_a + D_("mi") dot delta_m) quad arrow.r.double quad p = frac(i, D_("ae") dot delta_a + D_("mi") dot delta_m) $

Nei materiali metallici l'interferenza è realizzata tramite le *tolleranze di lavorazione* (dell'ordine dei micrometri), per cui in condizioni di equilibrio si assume $D_("mi") tilde.eq D_("ae") tilde.eq D_c tilde.eq D_("nominale")$. La relazione pressione–interferenza si semplifica quindi in:
$ p = frac(i, D_c (delta_a + delta_m)) quad arrow.r.double quad p = frac(i, D_c (delta_a + delta_m) dot 10^3) quad ("se " i " è in " mu"m" " e " D_c " in mm") $

#nota[
  *Indicazione d'esame — Cosa ricordare sulle deformabilità:* negli esercizi occorre *ricordare a memoria* le espressioni compatte $u_("mi") = p (D_("mi") \/ 2) delta_m$, $u_("ae") = - p (D_("ae") \/ 2) delta_a$, la relazione $i = p D_c (delta_a + delta_m)$ (col fattore $10^3$ se $i$ è in $mu"m"$) e la costruzione del *diagramma di interferenza*. Le formule estese di $delta_m$ e $delta_a$ (oppure i loro valori numerici) sono in genere fornite da traccia/manuale; si ricordi che *le deformabilità vanno sempre calcolate usando il diametro nominale*.
]

=== Diagramma di Interferenza
#grid(
  columns: 2,
  gutter: 1em,
  [L'equilibrio elastico del collegamento si visualizza tramite il *diagramma di interferenza*, analogo a quello impiegato per il precarico dei cuscinetti obliqui e per i collegamenti filettati. Riportando in ascissa lo *spostamento radiale* $u$ e in ordinata la *pressione* $p$:
- la *retta del mozzo* (caratteristica a trazione, pendenza legata a $D_("mi") delta_m \/ 2$) passa per l'origine;
- la *retta dell'albero* (caratteristica a compressione, pendenza legata a $D_("ae") delta_a \/ 2$) giace nel semipiano negativo (tratteggiata) quando non vi è interferenza;
- imporre un'interferenza diametrale $i$ equivale a *traslare rigidamente verso destra* la retta dell'albero di una quantità pari a $i \/ 2$ (distanza tra i due punti rossi sull'asse delle ascisse).

],
  [#include "figs/calettamenti/calettamenti-fig02.typ"],
)
Il *punto di intersezione* (punto verde) tra la caratteristica fissa del mozzo e quella traslata dell'albero identifica simultaneamente l'esatta *pressione di equilibrio* $p$ (ordinata) e il *raggio di calettamento esatto* $D_c \/ 2$ (ascissa), ricavabile analiticamente dall'uguaglianza delle pressioni:
$ D_c = frac(D_("ae") dot D_("mi") dot (delta_a + delta_m), delta_a dot D_("ae") + delta_m dot D_("mi")) $


=== Sistema di Tolleranze ISO e Condizioni Estreme
#block(breakable: false)[
  #grid(
    columns: (1.05fr, 0.95fr),
    column-gutter: 1.2em,
    align: (left + horizon, center + horizon),
    [
      In pratica l'interferenza è imposta tramite il *sistema di tolleranze ISO* (norme UNI 6387 e UNI 7218), specificando dopo la dimensione nominale una *lettera* (posizione dello scostamento) e un *numero IT* (qualità della lavorazione, ovvero ampiezza del campo di tolleranza). Si adotta quasi sempre il *sistema foro-base*: lettere *maiuscole* per i fori (es. H, scostamento inferiore nullo) e *minuscole* per gli alberi, con l'albero più preciso di un grado rispetto al foro ($"IT"_"albero" = "IT"_"foro" - 1$, es. 16 H8/f7). A seconda della posizione relativa dei campi si ottengono accoppiamenti *mobili*, *incerti* o *stabili* (con interferenza).
    ],
    [#include "figs/calettamenti/calettamenti-fig03.typ"],
  )
]

Poiché le quote effettive possono variare entro i rispettivi campi di tolleranza, in fase di progetto occorre verificare entrambe le *condizioni estreme* dell'accoppiamento:
1. *Interferenza massima ($i_"max"$):* differenza tra *diametro massimo dell'albero* e *diametro minimo del foro*. Genera la *pressione massima* $p_"max"$ e governa la *verifica strutturale* (contro plasticizzazione, rottura statica e fatica).
2. *Interferenza minima ($i_"min"$):* differenza tra *diametro minimo dell'albero* e *diametro massimo del foro*. Genera la *pressione minima* $p_"min"$ e governa la *verifica funzionale* (garantire attrito sufficiente a trasmettere $M_t$ senza slittamenti).

#nota[
  *Esempio d'esame — Accoppiamento 40 H7/r6 (diametro nominale $40 "mm"$):* dalle tabelle ISO il foro H7 ha scostamenti $0 \/ +25 mu"m"$ e l'albero r6 ha scostamenti $+34 \/ +50 mu"m"$. Le due condizioni estreme risultano:
  - *Interferenza massima:* $i_"max" = 50 - 0 = 50 mu"m"$ *(usata per il calcolo delle tensioni)*;
  - *Interferenza minima:* $i_"min" = 34 - 25 = 9 mu"m"$ *(usata per la verifica del momento trasmissibile)*.
]

#pagebreak(weak: true)
== Variazioni dell'Interferenza in Esercizio
L'interferenza geometrica realizzata in officina ($i$) non coincide con quella effettivamente presente durante il funzionamento. Intervengono infatti tre *fenomeni parassiti* che alterano l'interferenza utile:
$ i_"effettiva" = i - Delta i^R - Delta i^T - Delta i^omega $

- *Effetto della rugosità superficiale ($Delta i^R$):* durante l'inserimento si verifica uno *schiacciamento plastico locale delle creste* del profilo di rugosità — circa il *40%* dell'altezza media $R_a$ — con *perdita permanente* di interferenza ($R_a$ prescritta sempre *compatibile con la qualità IT*):
  $ Delta i^R = 2 dot 0.4 dot (R_a^"albero" + R_a^"mozzo") quad [mu"m"] $

- *Effetto delle variazioni di temperatura ($Delta i^T$):* se la temperatura operativa differisce da quella di montaggio (convenzionalmente $20 degree"C"$, es. per riscaldamento da _smorzamento strutturale interno_ o attriti), un salto termico $Delta T$ genera una *dilatazione differenziale* tra materiali con diversi coefficienti lineari ($alpha_m$ mozzo, $alpha_a$ albero):
  $ i_"effettiva" = (D_("ae") + D_("ae") alpha_a Delta T) - (D_("mi") + D_("mi") alpha_m Delta T) tilde.eq (D_("ae") - D_("mi")) + D_c (alpha_a - alpha_m) Delta T = i - Delta i^T $
  $ Delta i^T = D_c (alpha_m - alpha_a) Delta T dot 10^3 quad [mu"m"] quad ("con " D_c " in mm") $
  Con *materiali identici* ($alpha_m = alpha_a$) risulta sempre $Delta i^T = 0$; con materiali diversi, $Delta i^T$ può risultare *positivo* (perdita di interferenza) oppure *negativo* (aumento di interferenza).

- *Effetto della centrifugazione ($Delta i^omega$):* la rotazione alla velocità angolare $omega$ sottopone le masse a *forza centrifuga*. La dilatazione dell'albero ($u_("ae")^omega$, massa vicina all'asse) è modesta rispetto a quella del mozzo (corone dentate o volani di grande diametro esterno $D_e$); trascurando $u_("ae")^omega approx 0$ a favore di sicurezza e modellando il mozzo come *anello sottile rotante* (v. _Solidi Assialsimmetrici_), si ricava la perdita centrifuga responsabile del possibile *scalettamento*:
  $ Delta i^omega = 2 dot (u_("mi")^omega - u_("ae")^omega) tilde.eq 2 dot u_("mi")^omega = 2 dot frac(D_i rho omega^2 D_e^2, 8 E) = frac(D_i rho omega^2 D_e^2, 4 E) $

#nota[
  *Attenzione alle unità di misura e ai segni dei $Delta i$:* nella formula di $Delta i^omega$ è facilissimo commettere errori di scala: inserendo $D_i, D_e$ in $"m"$, $rho$ in $"kg/m"^3$, $omega$ in $"rad/s"$ ed $E$ in $"Pa"$, si ottiene $Delta i^omega$ in *metri* (da moltiplicare per $10^6$ per portarlo in $mu"m"$!). Inoltre $Delta i^R$ e $Delta i^omega$ sono *sempre positivi* (perdite), mentre $Delta i^T$ può cambiare segno: nelle verifiche finali i contributi negativi aggravano $p_"max"$ (sicurezza), mentre quelli positivi riducono $p_"min"$ (trasmissione coppia).
]

=== Modalità di Montaggio ed Effetto d'Intaglio
L'assemblaggio del mozzo sull'albero può avvenire per via *termica* o *meccanica*:
#block(breakable: false)[
  - *Montaggio a caldo / a freddo:* si riscalda il mozzo (per dilatarne il foro) e/o si raffredda l'albero (per restringerlo) fino a creare un gioco temporaneo. Per i materiali metallici il riscaldamento non supera in genere $350 degree"C"$ — e scende sensibilmente in presenza di *cuscinetti o lubrificanti*, le cui proprietà chimico-fisiche si degradano a temperature ben inferiori. Per il raffreddamento si impiegano *ghiaccio secco* ($-72 degree"C"$) o *aria / azoto liquido* ($-190 degree"C"$). Il *salto termico* $Delta T$ necessario ad assorbire $i_"max"$ più un *gioco di manovra* $s$ ($30 div 100 mu"m"$) vale:
    $ Delta T = frac(i_"max" + s, alpha dot D_c dot 10^3) $
]
- *Montaggio alla pressa:* l'albero viene forzato meccanicamente nel mozzo a temperatura ambiente. Per prevenire grippaggi o danni al bordo si prevede sull'albero uno *smusso d'invito di* $5 degree$ *lungo almeno* 2–5 mm e si può applicare olio o grasso (in gran parte raschiato durante lo scorrimento, senza compromettere il forzamento finale). La *forza assiale* richiesta dalla pressa è:
  $ F = p dot A_"laterale" dot f_e = p dot (pi D_c b) dot f_e $
  dove $f_e$ è il *coefficiente di attrito assiale* di forzamento/estrazione (diverso dal coefficiente torsionale $f$).

*Effetto d'intaglio dovuto al forzamento:* la brusca variazione di sezione ai bordi del mozzo (tipica degli spallamenti per cuscinetti e ruote dentate), sommata alle pressioni locali di contatto, perturba le linee di flusso tensionale e penalizza la *resistenza a fatica* dell'albero con un intaglio difficilmente calcolabile per via analitica. Per annullare il decadimento a fatica, la pratica costruttiva adotta una *mazzetta* (risalto locale nella sola sede del mozzo) di diametro maggiorato del *30%*:
$ D_"nominale" tilde.eq 1.3 dot d_"albero" $
La compressione radiale esercitata dal mozzo sulla mazzetta ne riduce il diametro avvicinandolo a quello nominale del fusto, rendendo più regolare il flusso delle tensioni flessionali.

#nota[
  *Nota operativa e di sicurezza in officina:* sia il montaggio alla pressa (forze di diverse tonnellate, rischio proiezione di schegge) sia il montaggio termico (forni, induttori, azoto liquido) richiedono rigorosa prescrizione di *DPI* (occhiali protettivi e guanti), *pulizia accurata* delle superfici (rimozione di bave e contaminanti prima del forzamento) e *perfetto allineamento coassiale* durante la spinta.
]

=== Procedura di Calcolo (Materiali Metallici)
La progettazione di un calettamento metallico segue una sequenza in *9 passi*, con due possibili percorsi iniziali alternativi per i passi 1–3:

1. *Percorso A — Approccio dimensionale (geometria fissata):*
   - *(1)* Si fissano il diametro $D_c$, la lunghezza assiale $b$ e i materiali (da cui $delta_a, delta_m, f$).
   - *(2)* Si calcola la pressione necessaria a trasmettere il momento $M_t$: $p = (2 dot M_t) \/ (pi dot D_c^2 dot b dot f)$.
   - *(3)* Si esegue una prima verifica delle tensioni ($sigma_r, sigma_c$); se non superata, si torna al passo (1) modificando geometria o materiali.
2. *Percorso B — Approccio strutturale (resistenza fissata):*
   - *(1)* Si fissa la *pressione massima ammissibile* dal materiale del mozzo (da Von Mises al bordo interno): $p_"amm" = sigma_"amm" (1 - beta_m^2) \/ sqrt(3 + beta_m^4)$.
   - *(2)* Si ricava la lunghezza assiale minima necessaria: $b = (2 dot M_t) \/ (pi dot D_c^2 dot p_"amm" dot f)$.
   - *(3)* Se $b$ è incompatibile con gli ingombri assiali della macchina (es. interferenza con la cassa ingranaggi), si modifica geometria/materiale e si ritorna al passo (1).

Definite pressione $p$ e geometria coerenti, si completa il dimensionamento delle tolleranze e delle verifiche finali:
- *(4)* *Interferenza necessaria in esercizio:* $i_"nec" = p dot D_c (delta_a + delta_m) dot 10^3 quad [mu"m"]$.
- *(5)* *Interferenza minima richiesta al montaggio* (compensando preventivamente i disturbi): $i_0 = i_"nec" + Delta i^R + Delta i^T + Delta i^omega$.
- *(6)* *Scelta dell'accoppiamento ISO* da manuale con $i_"min" gt.eq i_0$, ricavando il corrispondente $i_"max"$.
- *(7)* *Verifica finale delle sollecitazioni:* si calcola $p_"max"$ in funzione di $i_"max" + sum abs(Delta i_"negativi")$ (includendo tutti i $Delta i < 0$ che _aumentano_ l'interferenza) e si verificano le tensioni in mozzo e albero, combinandole con eventuali altre sollecitazioni di esercizio (flessione, torsione).
- *(8)* *Verifica finale del momento trasmissibile:* si calcola $p_"min"$ in funzione di $i_"min" - sum abs(Delta i_"positivi")$ (sottraendo tutti i $Delta i > 0$ che _riducono_ l'interferenza) e si verifica che il momento trasmissibile sia maggiore o uguale al momento di progetto $M_t$.
- *(9)* *Prescrizioni d'officina:* calcolo del salto termico $Delta T$ (montaggio a caldo/freddo) oppure della forza assiale $F$ (montaggio alla pressa).

#block(width: 100%, breakable: false)[
  === Valori di Riferimento: Dilatazione Termica e Coefficienti di Attrito
  Per il calcolo di $Delta i^T$, $Delta T$, coppia e forza alla pressa valgono i seguenti ordini di grandezza. La *dilatazione termica* $alpha$ è circa $10 div 14 dot 10^(-6) "K"^(-1)$ per *acciai/ghise*, $16 div 18$ per *rame/ottone* e $22 div 26$ per *leghe di Al/Mg* (da cui la perdita di interferenza di un mozzo in alluminio su albero in acciaio a caldo), mentre nei *polimeri* sale a $45 div 200 dot 10^(-6) "K"^(-1)$ (variabile soprattutto nelle _resine rinforzate_). Per l'*attrito* su alberi in acciaio, $f$ è circa $0.05 div 0.19$ per mozzi in *acciaio* (più elevato a caldo che alla pressa), $0.07 div 0.12$ per *ghisa* e $0.02 div 0.06$ per *Al/Mg*; alla pressa l'attrito assiale $f_e$ supera leggermente $f$ (fino a $0.22$), mentre a caldo $f_"assiale" lt.eq f_"torsione"$.
]

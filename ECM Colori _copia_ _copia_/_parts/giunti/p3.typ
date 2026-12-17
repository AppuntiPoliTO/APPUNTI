#import "../../figs/comuni/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, mappa-decisionale, circ, varphi, varepsilon, fit-box

== Giunti elastici

I *giunti elastici* collegano due alberi tramite un *elemento elastico deformabile* interposto, consentendo *piccoli disallineamenti assiali, radiali e angolari* dovuti a montaggio o deformazioni in esercizio; _non_ possono tuttavia essere impiegati per lavorare con disposizioni stabilmente angolate o non allineate (per le quali occorrono giunti articolati).

Si distinguono in base al materiale (*metallici* o *ad elastomeri*) e al comportamento torsionale:
- *Torsionalmente elastici:* sfruttano la cedevolezza a torsione per attenuare urti e vibrazioni torsionali lungo la linea.
- *Torsionalmente rigidi:* mantengono elevata rigidezza a torsione, concentrando l'elasticità sui gradi di libertà flessionali o assiali.

Rispetto agli elastomeri, i *metallici* sopportano *temperature maggiori*, ma richiedono *lubrificazione* e offrono uno *smorzamento interno minore*.

#v(0.2em)

#nota[
  *Problematiche dinamiche dei giunti elastici:*
  + *Sovraccarichi nei transitori:* la cedevolezza torsionale può innescare oscillazioni torsionali con picchi di coppia in avviamento, arresto o funzionamento intermittente.
  + *Instabilità dinamica da smorzamento rotante:* la dissipazione interna a un elemento rotante può innescare, oltre una *velocità angolare limite*, un moto di precessione a *spirale divergente* del baricentro dell'albero, con ampiezze rapidamente crescenti e carichi catastrofici sui cuscinetti. Tale velocità limite _non deve mai essere superata_ (oppure va compensata con smorzamento statorico).
]

#v(0.4em)

*Giunti elastici metallici*

=== Giunto elastico metallico Bibby

Il giunto *Bibby* (o a nastro a serpentina) collega due mozzi flangiati dentati affacciati mediante un *nastro in acciaio per molle* avvolto a serpentina nelle cave radiali dei denti (in più segmenti sulle taglie grandi). Un coperchio in due semigusci imbullonati con guarnizioni e _O-ring_ racchiude la zona dentata per trattenere *grasso o lubrificante ad alta viscosità* (scelto in base alla velocità di rotazione).

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1.2em,
  align: (center + horizon, center + horizon),
  [
    #fig-safe(include "../../figs/giunti/ecm-c12-p3-02.typ", max-h: 5.5cm)
  ],
  [
    #image("../../images/giunti/fig__parts_giunti_p3_4239.png", width: 85%)
  ],
)

#v(0.2em)

#nota-attenzione(titolo: [Funzione del coperchio (errore d'esame frequente)])[
  i due semigusci esterni (rosa e verde), il bullone superiore e le guarnizioni servono _solo_ a contenere il grasso e _non_ trasmettono coppia. Il collegamento meccanico tra i due alberi è affidato unicamente ai *due mozzi dentati* (arancione e azzurro) e al *nastro a serpentina*.
]

#v(0.4em)

#grid(
  columns: (0.95fr, 1.05fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    *Trasmissione e comportamento progressivo.* La coppia si trasmette per *flessione e torsione* del nastro con rigidezza non lineare progressiva (_hardening_): a carico normale il nastro flette sull'intera luce libera della cava; a coppie elevate o sotto urto si appoggia progressivamente sui fianchi sagomati dei denti, riducendo la luce libera fino al solo breve tratto tra i due semigiunti e aumentando così la rigidezza.
  ],
  [
    #fig-safe(include "../../figs/giunti/ecm-c12-p3-03.typ", max-h: 5.5cm)
  ],
)

Lo smorzamento delle vibrazioni (fino a circa il 30% dei carichi impulsivi) deriva sia dalla deformazione elastica sia dall'*attrito radente* tra nastro e sedi (motivo per cui la lubrificazione a grasso è indispensabile). Il giunto consente correzioni di piccoli spostamenti *assiali* (3–5 mm, per scorrimento nelle cave), *radiali* (0.5–1.5 mm) e *angolari* (1°–2° in esercizio; i manuali di installazione commerciali come _Lovejoy_ prescrivono tuttavia un allineamento a freddo entro 0.25°). Per *responsabilità di prodotto* e sicurezza manutentiva (procedure _lockout-tagout_), il montaggio richiede una precisa metrologia: serraggio dei fissaggi con *chiave dinamometrica* calibrata e verifica del _gap_ assiale e del parallelismo in quattro posizioni (ore 3, 6, 9 e 12) con spessimetro/calibro o comparatore (_dial indicator_).

=== Giunto elastico metallico Arpex

#grid(
  columns: (0.95fr, 1.05fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Il giunto *Arpex* (a biellette) collega le flange dei due alberi tramite pacchi di *lamine flessibili (biellette)* disposte lungo un poligono chiuso e fissate alternativamente con bulloni; è realizzato in configurazione singola oppure *doppia* con distanziale centrale (giallo in sezione). Le lamine flettono _fuori dal piano_ (lungo l'asse del rotore) per compensare disallineamenti *angolari*, *radiali* e lievi scorrimenti assiali, mentre nel piano delle flange reagiscono rigidamente a taglio e compressione, rendendo il giunto *torsionalmente rigido*.
  ],
  [
    #fig-safe(include "../../figs/giunti/ecm-c12-p3-04.typ", max-h: 5.5cm)
  ],
)

#v(0.4em)

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    *Aumento della flessibilità e confronto costruttivo:* a differenza del *Bibby* (nastro inflesso nel piano), nell'*Arpex* le biellette si inflettono _fuori dal piano_; in sovraccarico estremo cedono prima dei bulloni di fissaggio. Interponendo un *elemento intermedio tubolare* (schema a fianco) si trasmette la coppia con bassa rigidezza flessionale, aumentando la compensazione di disallineamenti su rotori lunghi; adottando biellette o mantelli con sezione ad *U* deformabile in pianta si può moderare anche la rigidezza torsionale. Gli elementi propri del giunto sono le flange, l'eventuale distanziale tubolare, le biellette, i bulloni di fissaggio e le chiavette/linguette sugli alberi.
  ],
  [
    #fig-safe(include "../../figs/giunti/giunti-fig01.typ", max-h: 5.8cm)
  ],
)

#v(0.4em)

*Giunti elastici ad elastomeri*

I giunti ad elastomeri collegano due flange calettate mediante elementi interposti in *materiale polimerico o elastomerico*, in configurazioni sia *torsionalmente rigide* (*Norton*, *Steckflex*) sia *torsionalmente elastiche* (*Periflex*). Offrono uno *smorzamento interno molto maggiore* rispetto ai giunti metallici e _non_ richiedono lubrificazione, ma sopportano temperature inferiori. Le loro proprietà meccaniche (rigidezza e smorzamento) _non_ sono determinabili analiticamente, ma vanno ricavate *sperimentalmente* in funzione di geometria, spessori e durezza _Shore_.

=== Giunto elastico Norton (a pioli)

#grid(
  columns: (0.95fr, 1.05fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Il giunto *Norton* deriva idealmente dal giunto rigido a flange, sostituendo i bulloni rigidi con *pioli cilindrici* rivestiti di *manicotti elastomerici bombati*, sporgenti da un disco e impegnati nei fori del disco opposto. Per garantire *equilibratura dinamica* e simmetria, pioli e fori liberi sono alternati sulle due flange. Compensa efficacemente *errori assiali* (scorrimento nei fori) e *piccoli errori angolari* (grazie alla *bombatura* dell'elastomero). Pur ricordando un bullone in sezione, il gambo del piolo sotto il manicotto _non è filettato_; appartengono al giunto le due flange, i pioli con i manicotti e le chiavette/linguette.
  ],
  [
    #fig-safe(include "../../figs/giunti/ecm-c12-p3-05.typ", max-h: 5.5cm)
  ],
)

#v(0.3em)

=== Giunto elastico Steckflex

#grid(
  columns: (0.95fr, 1.05fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Nel giunto *Steckflex* le due flange sagomate (rosa e arancione in sezione) sono collegate da un *elemento polimerico lobato* interposto (a stella/fiore, in giallo). Nelle versioni compatte moderne (es. tipo _N-EUPEX_), il nucleo centrale unico è sostituito da singoli blocchetti elastomerici inseriti in cavità periferiche delle flange per ridurre massa rotante e ingombro.
  ],
  [
    #fig-safe(include "../../figs/giunti/ecm-c12-p3-08.typ", max-h: 5.4cm)
  ],
)

#v(0.4em)

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    La coppia si trasmette per *compressione (pressione)* esercitata dai fianchi dei denti metallici sui lobi polimerici. L'elastomero svolge un'efficace azione di *smorzamento delle oscillazioni torsionali* (scegliendo la durezza _Shore_ si allontana la frequenza naturale da risonanze critiche, verificando però la velocità limite di instabilità da smorzamento rotante) e consente piccoli spostamenti assiali e modesti *errori angolari*.
  ],
  [
    #image("../../images/giunti/fig__parts_giunti_p3_8890.png", width: 75%)
  ],
)

=== Giunto elastico Periflex

#grid(
  columns: (0.98fr, 1.02fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Nel giunto *Periflex* l'elemento elastico diventa un vero *componente strutturale intermedio* analogo a un *copertone (pneumatico)*: un *collare in gomma telata con sezione ad* $Omega$, *tagliato radialmente* in un punto. Il taglio svolge un doppio ruolo: consente montaggio e sostituzione _senza_ spostare assialmente gli alberi e conferisce ampia deformabilità flessionale lungo l'asse del rotore pur mantenendo adeguata resistenza torsionale circonferenziale. Il collare è pinzato sui due *mozzi flangiati* (rosa e arancione) tramite *controflange anulari* (azzurro e verde) serrate da *6 viti mordenti per lato*; tutti questi organi, oltre alle chiavette, costituiscono gli elementi propri del giunto.
  ],
  [
    #fig-safe(include "../../figs/giunti/ecm-c12-p3-10.typ", max-h: 6.0cm)
  ],
)

#v(0.2em)

#nota-attenzione(titolo: [Ruolo delle viti (errore d'esame frequente)])[
  le viti mordenti fissano i bordi del collare elastomerico tra flange e controflange sui rispettivi mozzi; _non_ collegano tra loro i due alberi né chiudono un coperchio di lubrificazione.
]

#v(0.4em)

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    La coppia si trasmette *per taglio* (tensioni circonferenziali nel collare), con una *deformazione torsionale molto elevata* (rotazione relativa fino a circa $15 degree$). La sezione aperta ad $Omega$ garantisce *correzioni di grande entità*:
    - *assiali fino a 8 mm* (ideale per dilatazioni termiche degli alberi);
    - *radiali fino a 4 mm*;
    - *angolari tra 5° e 12°*.
  ],
  [
    #image("../../images/giunti/fig__parts_giunti_p3_2162.png", width: 75%)
  ],
)

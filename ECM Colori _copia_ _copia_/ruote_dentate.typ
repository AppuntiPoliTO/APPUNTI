#import "template.typ": conf, c-neutro

#show: conf
#set page(
  header: context {
    let pg = counter(page).get().first()
    let here-pg = here().page()
    let starts-ch = query(heading.where(level: 1)).any(h => h.location().page() == here-pg)
    if pg <= 1 or starts-ch { return }
    let prev = query(selector(heading.where(level: 1)).before(here()))
    if prev.len() == 0 { return }
    let cur = prev.last()
    set text(size: 8.5pt, fill: c-neutro)
    stack(
      spacing: 3pt,
      grid(
        columns: (1fr, 1fr),
        align(left)[_Elementi Costruttivi delle Macchine_],
        align(right)[#cur.body],
      ),
      line(length: 100%, stroke: 0.4pt + luma(205)),
    )
  },
)

#counter(heading).update(2)

#include "_parts/capitolo 3/p1.typ"
#include "_parts/capitolo 3/p2.typ"

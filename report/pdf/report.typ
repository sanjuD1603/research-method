// The report's layout: front cover, table of contents, then the sections build.sh assembles.
// Build it with build.sh rather than compiling this file directly.

#let details = yaml("report.yaml")

#set document(title: details.title, author: details.members.map(member => member.name))
#set page(
  paper: "a4",
  margin: (x: 2.4cm, y: 2.5cm),
  header: {
    set text(size: 9pt, style: "italic")
    grid(columns: (1fr, auto), details.module, details.university)
    v(-6pt)
    line(length: 100%, stroke: 0.4pt + luma(150))
  },
)
#set text(font: "Libertinus Serif", size: 11pt, lang: "en")
#set par(justify: true, leading: 0.62em, spacing: 1.1em)
#show raw: set text(font: "DejaVu Sans Mono", size: 8.5pt)
#show raw.where(block: true): block.with(fill: luma(246), inset: 8pt, radius: 2pt, width: 100%)
#show link: it => if type(it.dest) == str { underline(it) } else { it }
#show figure.caption: set text(size: 9.5pt)
#set table(stroke: 0.5pt + luma(170), inset: 5pt)
#show table: set text(size: 9pt)
#show table: set par(justify: false)
#show figure.where(kind: table): set block(breakable: true)
#show figure.where(kind: table): set figure.caption(position: top)
#show figure.where(kind: table, caption: none): it => {
  counter(figure.where(kind: table)).update(count => count - 1)
  align(center, it.body)
}

#let horizontalrule = line(length: 100%, stroke: 0.5pt + luma(170))

// Front cover
#page(numbering: none, header: none)[
  #set align(center)
  #set par(justify: false)
  #v(1.5cm)
  // #image("your-logo.svg", width: 4.2cm)   // uncomment and add your logo
  #v(1.2cm)
  #text(size: 13pt, details.module) \
  #text(size: 13pt, details.assignment)
  #v(1.6cm)
  #text(size: 26pt, weight: "bold", hyphenate: false, details.title)
  #v(1.6cm)
  #table(
    columns: (auto, auto),
    align: (left, left),
    stroke: none,
    inset: (x: 10pt, y: 6pt),
    table.header([*Name*], [*Student ID*]),
    ..details.members.map(member => (member.name, member.id)).flatten(),
  )
  #v(1fr)
  #details.group · Lecturer: #details.lecturer \
  #details.university · #details.semester \
  #link(details.repository)
  #v(1cm)
]

#set page(numbering: "i")
#counter(page).update(1)
#outline(title: [Contents], depth: 2, indent: auto)

#set heading(numbering: "1.1")
#show heading: set text(font: "Libertinus Serif")
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  context [#metadata((number: counter(heading).get().first(), page: here().page())) <section>]
  set text(size: 18pt)
  block(above: 0pt, below: 1.2em, it)
}
#show heading.where(level: 2): set text(size: 13.5pt)
#show heading.where(level: 3): set text(size: 11.5pt)

#set page(numbering: "1")
#counter(page).update(1)

#include "out/body.typ"

#context [#metadata((page: here().page())) <end>]

// ============================================================
// Worksheet Template — Typst
// ============================================================
// Usage:
//   #import "templates/typst/worksheet-template.typ": worksheet
//   #show: worksheet.with(
//     title: "Linear Equations - Practice Worksheet",
//     grade: 8, subject: "Algebra",
//     difficulty: "medium"
//   )
//
//   = Section A: One-Step Equations
//   ... content ...
//   #answer-key[ ... answers ... ]
// ============================================================

#import "math-package.typ": *

#let worksheet(
  body,
  title: "Practice Worksheet",
  grade: "",
  subject: "Mathematics",
  difficulty: "medium",
  date: "",
) = {
  math-page-setup(paper: "a4", font-size: 11pt)
  set heading(numbering: none)
  set par(justify: false)

  // --- Worksheet Header ---
  block(
    inset: 12pt,
    below: 12pt,
    stroke: (bottom: 2pt + teal),
  )[
    #align(center)[
      #text(size: 16pt, weight: "bold")[#title]
    ]
    #v(6pt)
    #table(
      columns: (1fr, 1fr, 1fr),
      [*Grade:* #grade],
      [*Difficulty:* #difficulty],
      [*Date:* #text(fill: gray, style: "italic")["fill in"]],
    )
  ]

  // Name field
  block(inset: 4pt)[
    #strong("Name:") #h(1fr) #line(length: 8cm, stroke: 1pt + black)
  ]
  v(8pt)

  // --- Document body ---
  body

  set page(footer: context align(center) + [
    #counter(page).display("1 / 1", both: true)
  ])
}

// --- Problem helper ---
#let problem(number: 1, body) = {
  v(4pt)
  block(
    inset: 6pt,
    stroke: (paint: gray, thickness: 1pt, dash: "dashed"),
    radius: 4pt,
  )[
    #strong("#number.") #body
  ]
  v(2pt)
}

// --- Difficulty badge ---
#let difficulty-badge(level: "medium") = {
  let col = if level == "easy" { green }
    else if level == "medium" { orange }
    else { red }
  block(
    fill: col.lighten(80%), radius: 4pt,
    inset: (x: 6pt, y: 2pt),
  )[#text(size: 8pt, weight: "bold", fill: col)[#level]]
}

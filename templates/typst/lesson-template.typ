// ============================================================
// Lesson Template — Typst
// ============================================================
// Usage:
//   #import "templates/typst/lesson-template.typ": lesson
//   #show: lesson.with(
//     title: "Quadratic Equations",
//     grade: 10, subject: "Algebra",
//     prerequisites: "Linear equations, factoring",
//     objectives: (
//       "Solve quadratic equations using factoring",
//       "Apply the quadratic formula",
//       "Complete the square",
//     ),
//     keywords: ("quadratic", "discriminant", "parabola")
//   )
// ============================================================

#import "math-package.typ": *

#let lesson(
  body,
  title: "Lesson",
  grade: "",
  subject: "Mathematics",
  level: "high",
  prerequisites: "",
  objectives: (),
  keywords: (),
  date: "",
) = {
  math-page-setup(paper: "a4", font-size: 11pt)
  set heading(numbering: "1.1")

  // --- Lesson Header ---
  block(inset: 16pt, below: 12pt, stroke: (bottom: 2pt + purple))[
    #align(center)[
      #text(size: 18pt, weight: "bold")[#title]
    ]
    #if grade != "" [
      #v(4pt)
      #table(
        columns: (1fr, 1fr),
        [*Grade Level:* #grade], [*Subject:* #subject],
      )
    ]
  ]

  // --- Learning Objectives ---
  if objectives.len() > 0 [
    #block(inset: 12pt, fill: rgb("f0f5ff"), radius: 4pt, stroke: (left: 3pt + blue))[
      #strong("Learning Objectives")
      #v(4pt)
      #list(
        ..objectives.map(o => [#o]),
      )
    ]
    #v(8pt)
  ]

  // --- Prerequisites ---
  if prerequisites != "" [
    #callout-note[Before starting, make sure you can: #prerequisites]
    #v(8pt)
  ]

  // --- Keywords ---
  if keywords.len() > 0 [
    #text(size: 9pt, fill: gray)[
      *Keywords:* #keywords.join(", ")
    ]
    #v(8pt)
  ]

  // --- Document body ---
  body

  set page(footer: context align(center)[
    #counter(page).display("1 / 1", both: true)
  ])
}

// --- Practice problems section ---
#let practice-problems(body) = {
  pagebreak()
  heading(level: 1)[Practice Problems]
  body
}

// --- Summary box (end of lesson) ---
#let lesson-summary(body) = {
  pagebreak()
  block(
    inset: 12pt, above: 12pt, below: 12pt,
    stroke: 2pt + black, radius: 4pt,
    fill: rgb("fafafa"),
  )[
    #heading(level: 1, numbering: none)[Summary]
    body
  ]
}

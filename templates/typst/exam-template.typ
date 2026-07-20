// ============================================================
// Exam Template — Typst
// ============================================================
// Usage:
//   #import "templates/typst/exam-template.typ": exam
//   #show: exam.with(
//     title: "Chapter 2 Test: Linear Equations",
//     grade: 8, subject: "Algebra",
//     duration: "45 minutes", total-points: 50,
//     calculator: "Not permitted"
//   )
//
//   = Section A: Multiple Choice
//   ... content ...
//   #answer-key[ ... answers ... ]
// ============================================================

#import "math-package.typ": *

#let exam(
  body,
  title: "Exam",
  subtitle: "",
  grade: "",
  subject: "Mathematics",
  level: "middle",
  duration: "45 minutes",
  total-points: 50,
  calculator: "Not permitted",
  date: "",
) = {
  // Page setup
  math-page-setup(paper: "a4", font-size: 11pt)
  set heading(numbering: none)

  // --- Exam Header ---
  block(
    inset: 16pt,
    below: 16pt,
    stroke: (bottom: 2pt + navy),
  )[
    #align(center)[
      #text(size: 18pt, weight: "bold")[#title]
      #if subtitle != "" [ #text(size: 12pt)[#subtitle] ]
    ]
    #v(8pt)
    #table(
      columns: (1fr, 1fr),
      [*Grade Level:* #grade], [*Duration:* #duration],
      [*Subject:* #subject],    [*Total Points:* #total-points],
      [*Calculator:* #calculator], [],
    )
  ]

  // Instructions
  block(inset: 8pt, fill: rgb("f8f9fa"), radius: 4pt)[
    *Instructions:* Answer all questions. Show your work for full credit.
  ]

  v(8pt)

  // --- Document body ---
  body

  // --- Footer on every page ---
  set page(footer: context align(center) + [
    #counter(page).display("1 / 1", both: true)
  ])
}

// --- Exam question helper ---
#let question(number: 1, points: 4, body) = {
  v(4pt)
  block(
    inset: 8pt,
    stroke: (left: 3pt + blue),
    fill: rgb("f8f9fa"),
    radius: 4pt,
  )[
    #strong("Question #number") #text(size: 9pt, fill: gray)[(#points points)]
    #body
  ]
  v(2pt)
}

// --- Multiple choice options ---
#let mc-options(..options) = {
  let items = options.pos()
  set enum(indent: 8pt, body-indent: 4pt)
  [+ #items.at(0)]
  [+ #items.at(1)]
  [+ #items.at(2)]
  [+ #items.at(3)]
}

// --- Answer space ---
#let exam-answer-space(height: 3cm) = answer-space(height: height)

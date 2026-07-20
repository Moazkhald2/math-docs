// ============================================================
// Math Documentation System — Shared Math Package
// ============================================================
// Include in any document with:
//   #import "templates/typst/math-package.typ": *
// ============================================================

// --- Global page setup (call at document start) ---
#let math-page-setup(
  paper: "a4",
  font-size: 11pt,
  margin: (top: 2.5cm, bottom: 2.5cm, left: 2.5cm, right: 2.5cm),
) = {
  set page(
    paper: paper,
    margin: margin,
    header: context [
      #smallcaps[Math Documentation System]
      #h(1fr)
      #counter(page).display()
    ],
    footer: context align(center)[
      #counter(page).display("1 / 1", both: true)
    ],
    number-align: center,
  )
  set text(font: ("Libertinus Serif", "Times New Roman"), size: font-size)
  set par(justify: true, leading: 0.65em)
  set heading(numbering: "1.1")
}

// --- Theorem environments ---
#let theorem-block(title: "Theorem", body) = {
  block(
    inset: 12pt,
    above: 12pt,
    below: 12pt,
    stroke: (left: 3pt + blue),
    fill: rgb("f0f5ff"),
    radius: 4pt,
  )[#{strong(title)} #body]
}

#let definition-block(title: "Definition", body) = {
  block(
    inset: 12pt,
    above: 12pt,
    below: 12pt,
    stroke: (left: 3pt + green),
    fill: rgb("f0fff4"),
    radius: 4pt,
  )[#{strong(title)} #body]
}

#let proof-block(title: "Proof", body) = {
  block(
    inset: 12pt,
    above: 12pt,
    below: 12pt,
    stroke: (left: 3pt + gray),
    fill: rgb("f8f8f8"),
    radius: 4pt,
  )[#{emph(title)} #body]
}

#let example-block(title: "Example", body) = {
  block(
    inset: 12pt,
    above: 12pt,
    below: 12pt,
    stroke: (left: 3pt + purple),
    fill: rgb("faf5ff"),
    radius: 4pt,
  )[#{strong(title)} #body]
}

#let note-block(title: "Note", body) = {
  block(
    inset: 12pt,
    above: 12pt,
    below: 12pt,
    stroke: (left: 3pt + yellow),
    fill: rgb("fffff0"),
    radius: 4pt,
  )[#{strong(title)} #body]
}

// --- Callout boxes (matching Quarto styles) ---
#let callout-note(body) = note-block(title: "Note", body)
#let callout-tip(body) = block(
  inset: 12pt, above: 12pt, below: 12pt,
  stroke: (left: 3pt + teal), fill: rgb("f0fff4"), radius: 4pt,
)[#strong("Tip")  #body]
#let callout-warning(body) = block(
  inset: 12pt, above: 12pt, below: 12pt,
  stroke: (left: 3pt + orange), fill: rgb("fffbf0"), radius: 4pt,
)[#strong("Warning")  #body]
#let callout-caution(body) = block(
  inset: 12pt, above: 12pt, below: 12pt,
  stroke: (left: 3pt + red), fill: rgb("fff0f0"), radius: 4pt,
)[#strong("Caution")  #body]

// --- Useful math shortcuts ---
#let R = $RR$            // Real numbers
#let N = $NN$            // Natural numbers
#let Z = $ZZ$            // Integers
#let Q = $QQ$            // Rational numbers
#let C = $CC$            // Complex numbers

// --- Answer space (for worksheets/exams) ---
#let answer-space(height: 3cm) = {
  block(
    height: height,
    width: 100%,
    stroke: (paint: gray, thickness: 1pt, dash: "dashed"),
    radius: 4pt,
    fill: rgb("fafafa"),
  )
}

// --- Boxed equation (highlight formula) ---
#let boxed-equation(body) = align(center, block(
  inset: 8pt, stroke: 1pt + black, radius: 4pt,
  fill: rgb("fafafa"),
)[#body])

// --- Grade level header ---
#let grade-header(level: "", grade: "", subject: "") = {
  block(
    inset: 12pt,
    below: 12pt,
    stroke: (bottom: 2pt + navy),
  )[#align(left, text(size: 9pt, weight: "regular")[
    Grade Level: #grade  |  Subject: #subject
  ])]
}

// --- Answer key section (hidden/separate page) ---
#let answer-key(body) = {
  pagebreak()
  block(stroke: 2pt + black, inset: 4pt, width: 100%)[]
  v(8pt)
  heading(level: 1, numbering: none)[Answer Key (For Instructor Use Only)]
  text(size: 9pt, fill: red)[#body]
}

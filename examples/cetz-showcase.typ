// CeTZ Showcase â€” all diagram types you can draw natively in Typst
#import "@preview/cetz:0.5.2"
#let label = cetz.draw.content

= CeTZ Diagram Showcase

This document demonstrates 8 types of math diagrams drawn with CeTZ 0.5.2,
a native Typst drawing library (no LaTeX, no external tools).

All diagrams are generated at compile time and embedded directly in the PDF.

== 1. Function Plots

Plot trigonometric functions $f(x) = sin(x)$ and $g(x) = cos(x)$:

#cetz.canvas({
  import cetz.draw: *

  // Axes
  stroke(gray + 0.5pt)
  line((-3.5, 0), (3.5, 0))
  line((0, -1.5), (0, 1.5))

  // Tick marks
  for x in range(-3, 4) {
    line((x, -0.1), (x, 0.1))
    label((x, -0.35), text(size: 6pt)[$x$])
  }
  for y in range(-1, 2) {
    line((-0.1, y), (0.1, y))
    label((-0.45, y), text(size: 6pt)[$y$])
  }

  // sin(x) â€” sampled points every 5 degrees
  stroke(blue + 2pt)
  let pts = ()
  for x in range(0, 360, step: 5) {
    let rad = x * 3.14159 / 180
    pts.push((x / 60 - 3, calc.sin(rad)))
  }
  line(..pts)

  // cos(x)
  stroke(red + 2pt)
  let pts2 = ()
  for x in range(0, 360, step: 5) {
    let rad = x * 3.14159 / 180
    pts2.push((x / 60 - 3, calc.cos(rad)))
  }
  line(..pts2)

  // Legends
  label((2.5, 1.2), text(size: 8pt, fill: blue)[$sin(x)$])
  label((2.5, 0.5), text(size: 8pt, fill: red)[$cos(x)$])
})

== 2. Right Triangle with Labels

A fully labeled right triangle showing the Pythagorean theorem:

#cetz.canvas({
  import cetz.draw: *

  let A = (0, 0)
  let B = (4, 0)
  let C = (0, 3)

  // Triangle outline
  stroke(black + 2pt)
  line(A, B, C, A)

  // Right angle indicator (small square)
  let s = 0.4
  stroke(black + 1pt)
  line(A, (s, 0))
  line((s, 0), (s, s))
  line((s, s), (0, s))

  // Vertex labels
  label((-0.4, -0.4), text(size: 10pt)[$A$])
  label((4.3, -0.4), text(size: 10pt)[$B$])
  label((-0.4, 3.1), text(size: 10pt)[$C$])

  // Side length labels
  label((2, -0.5), text(size: 8pt)[$c = 4$])
  label((-0.8, 1.5), text(size: 8pt)[$b = 3$])
  label((2.3, 1.7), text(size: 8pt)[$a = 5$])

  // Angle arcs at B (37°) and C (53°); right angle at A shown by square
  stroke(black + 0.8pt)
  arc(B, start: 143deg, stop: 180deg, radius: 0.6)
  label((3.2, 0.5), text(size: 7pt)[37$degree$])

  arc(C, start: -90deg, stop: -37deg, radius: 0.6)
  label((0.5, 2.2), text(size: 7pt)[53$degree$])
})

$5^2 = 3^2 + 4^2$ satisfies the Pythagorean theorem.

== 3. Unit Circle

Trigonometric relationships on the unit circle:

#cetz.canvas({
  import cetz.draw: *

  // Circle
  stroke(blue + 2pt)
  circle((0, 0), radius: 3)

  // Axes
  stroke(gray + 0.5pt)
  line((-3.5, 0), (3.5, 0))
  line((0, -3.5), (0, 3.5))
  label((3.6, 0), text(size: 8pt)[$x$])
  label((0, 3.6), text(size: 8pt)[$y$])

  // Angle at 50 degrees
  let angle = 50deg
  let p = (3 * calc.cos(angle), 3 * calc.sin(angle))

  // Radius line
  stroke(blue + 2pt)
  line((0, 0), p)

  // Angle arc
  stroke(black + 0.8pt)
  arc((0, 0), start: 0deg, stop: angle, radius: 0.8)
  label((1, 0.5), text(size: 9pt)[$theta$])

  // Sine = vertical line to x-axis
  stroke(red + 1.5pt)
  line((p.at(0), 0), p)

  // Cosine = horizontal line on x-axis
  stroke(green + 1.5pt)
  line((0, 0), (p.at(0), 0))

  // Point on circle
  circle(p, radius: 0.08, fill: blue)

  // Labels
  label((p.at(0), -0.4), text(size: 7pt, fill: green)[$cos theta$])
  label((p.at(0) + 0.3, p.at(1) / 2), text(size: 7pt, fill: red)[$sin theta$])
  label((p.at(0) + 0.35, p.at(1) + 0.2), text(size: 7pt)[$(cos theta, sin theta)$])
})

$sin^2 theta + cos^2 theta = 1$

== 4. Venn Diagram (Set Notation)

Set operations visualized with overlapping circles:

#cetz.canvas({
  import cetz.draw: *

  // Fill with transparency
  fill(rgb("e3f2fd").transparentize(40%))
  circle((-1, 0), radius: 2, stroke: 0.8pt)
  fill(rgb("fce4ec").transparentize(40%))
  circle((1, 0), radius: 2, stroke: 0.8pt)
  fill(rgb("e8f5e9").transparentize(40%))
  circle((0, 1.5), radius: 2, stroke: 0.8pt)

  // Outlines on top
  stroke(blue + 0.8pt)
  circle((-1, 0), radius: 2, fill: none)
  stroke(red + 0.8pt)
  circle((1, 0), radius: 2, fill: none)
  stroke(green + 0.8pt)
  circle((0, 1.5), radius: 2, fill: none)

  // Labels
  label((-1.8, -2.7), text(size: 10pt, fill: blue)[$A$])
  label((1.3, -2.7), text(size: 10pt, fill: red)[$B$])
  label((0, 3.2), text(size: 10pt, fill: green)[$C$])
  label((-0.6, 0), text(size: 7pt)[$A inter B$])
  label((0.6, 1.5), text(size: 7pt)[$B inter C$])
  label((-0.6, 1.5), text(size: 7pt)[$A inter C$])
  label((0, 0.5), text(size: 6pt)[$A inter B inter C$])
})

== 5. Number Line with Inequalities

Representing the inequality $-2 < x <= 3$ on a number line:

#cetz.canvas({
  import cetz.draw: *

  stroke(black + 1.5pt)
  line((-4, 0), (4, 0))

  for x in range(-3, 4) {
    stroke(black + 1pt)
    line((x, -0.15), (x, 0.15))
    label((x, -0.4), text(size: 6pt)[$x$])
  }

  // Shaded region
  fill(blue.transparentize(60%))
  rect((-2, -0.08), (3, 0.08), stroke: none)

  // Open circle (excluded)
  fill(white)
  stroke(blue + 2pt)
  circle((-2, 0), radius: 0.15)

  // Closed circle (included)
  fill(blue)
  stroke(blue + 2pt)
  circle((3, 0), radius: 0.15)

  label((0.5, 0.6), text(size: 9pt, fill: blue)[$-2 < x <= 3$])
})

== 6. Circle Theorem: Thales

Thales theorem: an angle inscribed in a semicircle is always $90 degree$:

#cetz.canvas({
  import cetz.draw: *

  stroke(black + 1.5pt)
  circle((0, 0), radius: 3)
  label((-0.3, 0.3), text(size: 8pt)[$O$])

  // Diameter
  set-style(stroke: (paint: gray, thickness: 0.8pt, dash: "dashed"))
  line((-3, 0), (3, 0))

  // Point P on the circle
  let p = (1.5, 2.6)

  // Lines from diameter endpoints to P
  stroke(blue + 2pt)
  line((-3, 0), p)
  stroke(red + 2pt)
  line((3, 0), p)

  // Right angle arc
  stroke(black + 0.8pt)
  arc(p, start: -150deg, stop: -210deg, radius: 0.5)
  label((-0.5, 0.3), text(size: 7pt)[90$degree$])

  // Center connector
  set-style(stroke: (paint: gray, thickness: 0.5pt, dash: "dotted"))
  line((0, 0), p)

  // Labels
  label((-3.4, -0.3), text(size: 9pt)[$A$])
  label((3.2, -0.3), text(size: 9pt)[$B$])
  label((1.8, 3.0), text(size: 9pt)[$P$])
  label((0, -3.5), text(size: 8pt, style: "italic")[Thales: $angle A P B = 90 degree$])
})

== 7. Coordinate Grid (Early Grades)

Plotting points on a coordinate plane:

#cetz.canvas({
  import cetz.draw: *

  // Grid lines
  set-style(stroke: (paint: gray.transparentize(70%), dash: "dashed"))
  for x in range(-4, 5) { line((x, -4), (x, 4)) }
  for y in range(-4, 5) { line((-4, y), (4, y)) }

  // Axes
  stroke(black + 1.5pt)
  line((-4.5, 0), (4.5, 0))
  line((0, -4.5), (0, 4.5))
  label((4.6, -0.3), text(size: 8pt)[$x$])
  label((-0.3, 4.6), text(size: 8pt)[$y$])

  // Sample points
  let points = (
    ((2, 1), "P(2, 1)"),
    ((-3, 2), "Q(-3, 2)"),
    ((1, -2), "R(1, -2)"),
    ((-2, -2), "S(-2, -2)")
  )

  for (coord, lbl) in points {
    fill(blue)
    circle(coord, radius: 0.12)
    label((coord.at(0) + 0.3, coord.at(1) + 0.2),
          text(size: 6pt)[#lbl])
  }
})

== 8. Fraction Visualization (Area Models)

Visual fractions using shaded rectangles:

#cetz.canvas({
  import cetz.draw: *

  // 3/4: four equal parts, three shaded
  stroke(black + 1.5pt)
  rect((0, 0), (4, 1.5))
  for i in range(1, 4) { line(((i, 0)), ((i, 1.5))) }
  for i in range(0, 3) {
    fill(blue.transparentize(50%))
    rect(((i, 0)), ((i + 1, 1.5)), stroke: none)
  }
  label((2, 1.8), text(size: 8pt, style: "italic")[3/4 of the whole])

  // 2/3: three equal parts, two shaded
  let y2 = -2.5
  stroke(black + 1.5pt)
  rect((0, y2), (4, y2 + 1.5))
  line(((4 / 3, y2)), ((4 / 3, y2 + 1.5)))
  line(((8 / 3, y2)), ((8 / 3, y2 + 1.5)))
  for i in range(0, 2) {
    fill(red.transparentize(50%))
    rect(((i * 4 / 3, y2)), (((i + 1) * 4 / 3, y2 + 1.5)), stroke: none)
  }
  label((2, y2 - 0.5), text(size: 8pt, style: "italic")[2/3 of the whole])
})

// ============================================================
// Example: CeTZ Diagrams — Math Documentation System
// ============================================================
// CeTZ is a Typst drawing package with TikZ-like API.
// Compile: typst compile examples/example-cetz-diagrams.typ --root .
// ============================================================
// Requires Typst 0.13+ and internet access (to fetch CeTZ package).
// ============================================================

#import "@preview/cetz:0.5.2"

#align(center, text(size: 16pt, weight: "bold")[CeTZ Diagram Examples])
#align(center, text(size: 10pt)[Math Documentation System — Typst-native diagrams])

#v(12pt)

// CeTZ uses `content()` for placing labels, not `text()`.
// Alias for convenience:
#let label = cetz.draw.content

// ============================================================
// 1. Coordinate Grid
// ============================================================
= 1. Coordinate Grid

#cetz.canvas({
  import cetz.draw: *

  // Grid dots
  for x in range(-3, 4) {
    for y in range(-3, 4) {
      circle((x, y), radius: 0.04, fill: gray)
    }
  }
  circle((0, 0), radius: 0.08, fill: black)

  // Axes
  stroke(blue + 0.8pt)
  line((-3.5, 0), (3.5, 0))
  line((0, -3.5), (0, 3.5))

  // Tick labels
  for i in range(-3, 4) {
    if i != 0 {
      label((-0.35 + i, -0.4), text(size: 7pt)[$#i$])
    }
  }
  for i in range(-3, 4) {
    if i != 0 {
      label((-0.35, i - 0.35), text(size: 7pt)[$#i$])
    }
  }

  // Axis labels
  label((3.6, 0.2), text(size: 9pt)[$x$])
  label((0.2, 3.6), text(size: 9pt)[$y$])
})

// ============================================================
// 2. Parabola: y = x² - 2x - 3
// ============================================================
= 2. Parabola: $y = x^2 - 2x - 3$

#cetz.canvas({
  import cetz.draw: *

  // Grid — tighter x-range to avoid stretching
  stroke(gray + 0.3pt)
  for x in range(-2, 5) { line((x, -5), (x, 5)) }
  for y in range(-5, 6) { line((-2, y), (4, y)) }

  // Axes
  stroke(black + 0.8pt)
  line((-2.5, 0), (4.5, 0))
  line((0, -5.5), (0, 5.5))

  // Plot polyline — recompute for tighter range
  stroke(red + 1.2pt)
  let pts = ()
  for x in range(-20, 40) {
    let xf = x / 10
    pts.push((xf, xf*xf - 2*xf - 3))
  }
  for i in range(0, pts.len() - 1) {
    line(pts.at(i), pts.at(i+1))
  }

  // Labels
  label((1.5, -4.5), text(size: 7pt, fill: red)[Vertex: $(1, -4)$])
  label((2.5, 3), text(size: 8pt, fill: red)[$y = x^2 - 2x - 3$])
})

// ============================================================
// 3. Right Triangle
// ============================================================
= 3. Right Triangle

#cetz.canvas({
  import cetz.draw: *

  let A = (0, 0); let B = (4, 0); let C = (0, 3)

  fill(rgb("e8f5e9"))
  line(A, B); line(B, C); line(C, A)
  stroke(black + 0.8pt)
  line(A, B); line(B, C); line(C, A)

  // Right angle mark at A (90°)
  stroke(black + 0.5pt)
  line((0.4, 0), (0.4, 0.4), (0, 0.4))

  // Angle arc at C (53° = θ)
  stroke(black + 0.6pt)
  arc(C, start: -90deg, stop: -37deg, radius: 0.6)
  label((0.5, 2.2), text(size: 8pt)[$theta$])

  // Angle arc at B (37°)
  arc(B, start: 143deg, stop: 180deg, radius: 0.6)
  label((3.2, 0.6), text(size: 8pt)[$phi$])

  // Labels
  label((-0.3, -0.3), text(weight: "bold")[$A$])
  label((4.2, -0.3), text(weight: "bold")[$B$])
  label((-0.4, 3.2), text(weight: "bold")[$C$])
  label((2, -0.4), [$c$])
  label((-0.4, 1.5), [$b$])
  label((2.2, 1.5), [$a$])
})

// ============================================================
// 4. Unit Circle
// ============================================================
= 4. Unit Circle

#cetz.canvas({
  import cetz.draw: *

  // Grid
  stroke(gray + 0.3pt)
  for x in range(-2, 3) { line((x, -2), (x, 2)) }
  for y in range(-2, 3) { line((-2, y), (2, y)) }

  // Axes with tick marks
  stroke(black + 0.6pt)
  line((-2.5, 0), (2.5, 0))
  line((0, -2.5), (0, 2.5))
  stroke(black + 0.4pt)
  for i in range(-2, 3) {
    if i != 0 { line((i, -0.1), (i, 0.1)) }
    if i != 0 { line((-0.1, i), (0.1, i)) }
  }

  // Circle
  stroke(blue + 1pt)
  circle((0, 0), radius: 1)

  // Angle line (30°)
  let ang = 30deg
  let px = calc.cos(ang)
  let py = calc.sin(ang)
  stroke(red + 0.8pt)
  line((0, 0), (px, py))
  fill(red)
  circle((px, py), radius: 0.05)
  stroke(red + 0.4pt)
  arc((0, 0), start: 0deg, stop: ang, radius: 0.3)

  // Labels with generous spacing
  label((0.45, 0.4), text(size: 7pt, fill: red)[$30°$])
  label((px + 0.25, py + 0.15), text(size: 6pt)[$(frac{sqrt{3}}{2}, frac{1}{2})$])
  label((0.5, 0.9), text(size: 7pt)[$(cos theta, sin theta)$])
  label((2.6, 0), text(size: 8pt)[$x$])
  label((0.1, 2.6), text(size: 8pt)[$y$])
  label((1.15, -0.3), text(size: 7pt)[$1$])
  label((-1.35, -0.3), text(size: 7pt)[$-1$])
  label((-0.2, 1.2), text(size: 7pt)[$1$])
  label((-0.3, -1.3), text(size: 7pt)[$-1$])
})

// ============================================================
// 5. Venn Diagram
// ============================================================
= 5. Venn Diagram (Set Theory)

#cetz.canvas({
  import cetz.draw: *
  // Fill with opacity via transparentize
  fill(rgb("e3f2fd").transparentize(40%))
  circle((-0.6, 0), radius: 1.3)
  fill(rgb("fce4ec").transparentize(40%))
  circle((0.6, 0), radius: 1.3)

  stroke(blue + 0.8pt)
  circle((-0.6, 0), radius: 1.3)
  stroke(red + 0.8pt)
  circle((0.6, 0), radius: 1.3)

  label((-1.5, 1.1), text(size: 10pt, fill: blue, weight: "bold")[$A$])
  label((1.5, 1.1), text(size: 10pt, fill: red, weight: "bold")[$B$])
  label((-0.8, 0), text(size: 8pt)["A only"])
  label((0, 0), text(size: 8pt)[$A inter B$])
  label((0.8, 0), text(size: 8pt)["B only"])
})

// ============================================================
// 6. Number Line
// ============================================================
= 6. Number Line with Inequality

#cetz.canvas({
  import cetz.draw: *

  stroke(black + 0.8pt)
  line((-4, 0), (4, 0))

  for i in range(-3, 4) {
    stroke(black + 0.5pt)
    line((i, -0.15), (i, 0.15))
    label((i - 0.15, -0.5), text(size: 7pt)[$#i$])
  }

  // Highlight x < 1
  fill(blue.transparentize(85%))
  rect((-4, -0.2), (1, 0.4))
  stroke(blue + 2pt)
  line((-4, 0), (1, 0))

  fill(white)
  stroke(blue + 1.2pt)
  circle((1, 0), radius: 0.12)

  label((0, 0.6), text(size: 9pt, fill: blue, weight: "bold")[$x < 1$])
})

// Hyperbolic Geometry - 4-Page Visual Revision
#set page("a4", margin: (top: 1cm, bottom: 1cm, left: 1.4cm, right: 1.4cm))
#set heading(numbering: "1.")
#set par(justify: true, leading: 0.25em)

// Use cetz-specific content() alias to avoid naming conflicts
#import "@preview/cetz:0.5.2"
#let canvas = cetz.canvas

// Colors
#let c1 = rgb("1a237e"); #let c2 = rgb("00695c")
#let cfb = rgb("e3f2fd"); #let cft = rgb("1565c0")
#let ctb = rgb("e8f5e9"); #let ctbb = rgb("1b5e20")
#let ceb = rgb("fff3e0"); #let cebb = rgb("e65100")
#let fb = rgb("1565c0"); #let fr = rgb("c62828")
#let fg = rgb("2e7d32"); #let fo = rgb("ef6c00")

#let frml(body) = rect(fill: cfb, stroke: none, inset: 3pt, radius: 2pt, width: 100%, text(fill: cft, weight: "bold", size: 9pt, body))
#let tip(body) = rect(fill: ctb, stroke: ctbb + 0.6pt, inset: 3pt, radius: 2pt, width: 100%, text(size: 8.5pt, body))
#let ex(body) = rect(fill: ceb, stroke: cebb + 0.5pt, inset: 3pt, radius: 2pt, width: 100%, text(size: 8pt, body))

#show heading: it => { set text(fill: if it.depth == 1 { c1 } else { c2 }); it }

// ======== PAGE 1 ========
= 1. Foundations

#align(center, canvas({
  import cetz.draw: *
  let (cx, cy) = (5.5, -1.5)
  stroke(black + 1.2pt)
  circle((cx, cy), radius: 2.2)
  let pA = (cx + 2.2*calc.cos(100deg), cy + 2.2*calc.sin(100deg))
  let pB = (cx + 2.2*calc.cos(-10deg), cy + 2.2*calc.sin(-10deg))
  let pC = (cx + 2.2*calc.cos(225deg), cy + 2.2*calc.sin(225deg))
  stroke(fb + 2pt)
  line(pA, pB); line(pB, pC); line(pC, pA)
  stroke(fr + 1.2pt)
  arc(pA, start: -60deg, stop: 30deg, radius: 0.5)
  arc(pB, start: 170deg, stop: 260deg, radius: 0.5)
  arc(pC, start: -120deg, stop: -20deg, radius: 0.5)
  content((pA.at(0)-0.3, pA.at(1)-0.5), text(size: 7pt, fill: fr)[$A$])
  content((pB.at(0)+0.5, pB.at(1)+0.3), text(size: 7pt, fill: fr)[$B$])
  content((pC.at(0)-0.5, pC.at(1)+0.3), text(size: 7pt, fill: fr)[$C$])
  let mid = ((pA.at(0)+pB.at(0)+pC.at(0))/3, (pA.at(1)+pB.at(1)+pC.at(1))/3)
  content((mid.at(0), mid.at(1)+0.2), text(size: 8pt, fill: fo, weight: "bold")[$delta$])
  content((cx, cy+3.5), text(size: 6.5pt, fill: gray)[$A+B+C < pi$,  $delta = pi - (A+B+C)$])
}))

In hyperbolic geometry, the Euclidean parallel postulate is replaced: *Given a line $L$ and a point $P$ not on $L$, there are infinitely many lines through $P$ that do not intersect $L$.*

The *angular defect* of a triangle equals its area:
#frml[$delta = pi - (A + B + C) = "Area"(triangle)$]

Key facts:
- Angle sum $< pi$ (approaches $pi$ as triangle shrinks). Area = defect (curvature $K=-1$).
- *No similar triangles* — angles uniquely determine the shape. Max area $= pi$ (ideal triangle).

#tip[*Visual tip:* The red arcs' sum is less than $pi$. The gap $delta$ is the angular defect.]

#pagebreak()
// ======== PAGE 2 ========
= 2. The Three Models

#let m1 = canvas({
  import cetz.draw: *
  let (xx, yy) = (0.8, -0.8)
  stroke(black + 1pt); circle((xx, yy), radius: 0.8)
  stroke(fb + 1pt); arc((xx, yy), start: 60deg, stop: 300deg, radius: 0.8)
  stroke(fr + 1pt); arc((xx, yy), start: 170deg, stop: 190deg, radius: 0.8)
  stroke(fg + 1pt); arc((xx, yy), start: 20deg, stop: 160deg, radius: 0.8)
  content((xx, yy + 1.2), text(size: 5pt, fill: fb, weight: "bold")[Poincare])
})
#let m2 = canvas({
  import cetz.draw: *
  let (xx, yy) = (0.8, -0.8)
  let xa = xx - 1; let xb = xx + 1
  let xc = xx - 0.5; let xd = xx + 0.3
  fill(gray.transparentize(85%)); rect((xa, yy - 1), (xb, yy), stroke: none)
  stroke(black + 1pt); line((xa, yy), (xb, yy))
  stroke(fb + 1pt); line((xc, yy), (xc, yy - 0.8)); line((xd, yy), (xd, yy - 0.8))
  stroke(fr + 1pt); arc((xx, yy), start: 0deg, stop: 180deg, radius: 0.7)
  content((xx, yy + 1.2), text(size: 5pt, fill: fb, weight: "bold")[Upper Half])
})
#let m3 = canvas({
  import cetz.draw: *
  let (xx, yy) = (0.8, -0.8)
  let xa = xx - 0.8; let xb = xx + 0.8
  let xc = xx - 0.5; let xd = xx + 0.5
  stroke(black + 1pt); circle((xx, yy), radius: 0.8)
  stroke(fb + 1pt); line((xa, yy), (xb, yy))
  stroke(fr + 1pt); line((xc, yy - 0.6), (xd, yy + 0.6))
  stroke(fg + 1pt); line((xc, yy + 0.5), (xd, yy - 0.5))
  content((xx, yy + 1.2), text(size: 5pt, fill: fb, weight: "bold")[Klein])
})

#align(center, [#m1#h(0.3em)#m2#h(0.3em)#m3])

#table(columns: (3cm, 1.8cm, 2.5cm), stroke: 0.4pt,
  [*Model*], [*Conformal?*], [*Geodesics*],
  [Poincare Disk], [Yes], [Circular arcs],
  [Upper Half-Plane], [Yes], [Lines + semicircles],
  [Klein Disk], [No], [Straight lines],
)
#frml[Poincare: $d s^2 = 4(d r^2 + r^2 d theta^2)/(1-r^2)^2$, Half-Plane: $d s^2 = (d x^2 + d y^2)/y^2$]
#tip[*Pick the model for the job:* Poincare for angles, Klein for collinearity, Half-Plane for calculations.]

#pagebreak()
// ======== PAGE 3 ========
= 3. Isometries & Right Triangles

== Isometry Classification
All orientation-preserving isometries of $HH$: \
#frml[$f(z) = (a z + b) / (c z + d)$, $a d - b c = 1$, $a,b,c,d in RR$]

#table(columns: (2.5cm, 2cm, 3cm), stroke: 0.4pt,
  [*Type*], [*$|"tr"|$*], [*Fixed points*],
  [Elliptic], [$< 2$], [One interior point],
  [Parabolic], [$= 2$], [One boundary point],
  [Hyperbolic], [$> 2$], [Two boundary points],
)

== Right Triangles ($C = 90 degree$)

Pythagorean: #frml[$cosh(c) = cosh(a) cosh(b)$]
Law of Cosines: #frml[$cosh(c) = cosh(a) cosh(b) - sinh(a) sinh(b) cos(C)$]
#frml[$cos(C) = -cos(A) cos(B) + sin(A) sin(B) cosh(c)$]

Ex 1 — Distance: $d(i, 2i) = "arccosh"(1.25) = ln(2) approx 0.693$ \
Ex 2 — Defect: $30 degree + 45 degree + 60 degree = 3pi/4$, $delta = pi/4$, $"Area" = pi/4$

#pagebreak()
// ======== PAGE 4 ========
= 4. Exam Strategy

== Exam Tips

#tip[
  1. *Radians or degrees?* Always use radians. Angle sum $< pi$, area = defect. \
  2. *Model choice:* Poincare for angles, Klein for lines, Half-Plane for calculations. \
  3. *Hyperbolic trig:* $"cosh", "sinh", "arccosh"$ everywhere. \
  4. *Mobius normalization:* $a d - b c = 1$.
]

=== Quick Reference #table(columns: (2.5cm, 1.8cm, 2.5cm), stroke: 0.4pt,
  [*Quantity*], [*Euclidean*], [*Hyperbolic*],
  [Parallel lines], [1], [$oo$],
  [Triangle sum], [$pi$], [$< pi$],
  [Circumference], [$2 pi R$], [$2 pi sinh(R)$],
  [Pythagorean], [$c^2 = a^2 + b^2$], [$cosh(c) = cosh(a) cosh(b)$],
)

=== Key Formulas
#frml[$cosh(x) = (e^x + e^{-x})/2$, $sinh(x) = (e^x - e^{-x})/2$, $"arccosh"(x) = ln(x + sqrt(x^2 - 1))$]

=== Worked Problems
#ex[
  *Hypotenuse ($C = 90 degree$, $a=b=1$):* $cosh(c)=cosh(1)^2$, $c="arccosh"(2.381)=1.514$. \
  Euclidean: $c = sqrt(2) approx 1.414$ — hyperbolic hypotenuse is *longer*.
]
#ex[
  *Classify $f(z)=(3z+1)/(z+2)$:* $det=5$, $a=3/sqrt(5)$, $d=2/sqrt(5)$, $|"tr"| = sqrt(5) approx 2.236 > 2$ => hyperbolic translation.
]

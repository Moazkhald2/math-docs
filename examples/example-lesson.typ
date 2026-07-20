// ============================================================
// Example: Quadratic Equations Lesson (Grade 10)
// ============================================================
// Compile: typst compile examples/example-lesson.typ --root .
// ============================================================

#import "../templates/typst/lesson-template.typ": lesson, practice-problems, lesson-summary
#import "../templates/typst/math-package.typ": *

#show: lesson.with(
  title: "Quadratic Equations",
  grade: 10,
  subject: "Algebra",
  prerequisites: "Solving linear equations, factoring simple expressions, working with square roots.",
  objectives: (
    "Solve quadratic equations using factoring",
    "Apply the quadratic formula accurately",
    "Complete the square to solve equations",
    "Determine the nature of roots using the discriminant",
  ),
  keywords: ("quadratic", "discriminant", "parabola", "vertex", "completing square"),
)

// ============================================================
// 1. Standard Form
// ============================================================
= Standard Form

A quadratic equation in standard form is:

$ a x^2 + b x + c = 0  quad (a != 0) $

#callout-note[
  *Example Identification:* \
  $-2x^2 + 3x - 5 = 0$: $a = 2, b = 3, c = -5$ \
  $-x^2 - 9 = 0$: $a = 1, b = 0, c = -9$ \
  $-x^2 + 4x = 0$: $a = -1, b = 4, c = 0$
]

// ============================================================
// 2. Solving by Factoring
// ============================================================
= Solving by Factoring

When $a x^2 + b x + c$ factors easily, follow these steps:

1. Set equation to $0$
2. Factor the quadratic expression
3. Set each factor to $0$
4. Solve each linear equation

#example-block(title: "Example 1")[
  Solve $x^2 - 5x + 6 = 0$

  $ 
  x^2 - 5x + 6 = 0 \
  (x - 2)(x - 3) = 0 \
  x - 2 = 0  quad "or"  quad x - 3 = 0 \
  x = 2  quad "or"  quad x = 3
  $
]

#example-block(title: "Example 2")[
  Solve $2x^2 + 7x + 3 = 0$

  $
  2x^2 + 7x + 3 = 0 \
  (2x + 1)(x + 3) = 0 \
  2x + 1 = 0  quad "or"  quad x + 3 = 0 \
  x = -1/2  quad "or"  quad x = -3
  $
]

// ============================================================
// 3. The Quadratic Formula
// ============================================================
= The Quadratic Formula

When factoring is difficult or impossible, use the quadratic formula:

$ x = (-b +- sqrt(b^2 - 4 a c)) / (2 a) $

#example-block(title: "Example 3")[
  Solve $2x^2 + 3x - 2 = 0$

  $
  a = 2,  b = 3,  c = -2 \
  x = (-3 +- sqrt(3^2 - 4(2)(-2))) / (2(2)) \
  x = (-3 +- sqrt(9 + 16)) / 4 \
  x = (-3 +- sqrt(25)) / 4 \
  x = (-3 +- 5) / 4 \
  x = 1 / 2  quad "or"  quad x = -2
  $
]

// ============================================================
// 4. The Discriminant
// ============================================================
= The Discriminant

The discriminant $Delta$ tells us about the nature of roots:

$ Delta = b^2 - 4 a c $

#table(
  columns: (auto, auto, auto),
  [*Discriminant*], [*Nature of Roots*], [*Graph*],
  [$Delta > 0$], [Two distinct real roots], [Parabola crosses x-axis twice],
  [$Delta = 0$], [One repeated real root], [Parabola touches x-axis],
  [$Delta < 0$], [Two complex roots], [Parabola does not cross x-axis],
)

#example-block(title: "Example 4")[
  Find the nature of roots of $x^2 + 2x + 5 = 0$

  $
  Delta = 2^2 - 4(1)(5) \
  Delta = 4 - 20 = -16 \
  Delta < 0  =>  "Two complex roots"
  $
]

// ============================================================
// 5. Completing the Square
// ============================================================
= Completing the Square

*Method:*
1. Move $c$ to RHS: $a x^2 + b x = -c$
2. Divide by $a$ (if $a != 1$)
3. Add $((b) / (2a))^2$ to both sides
4. Factor left as perfect square
5. Solve using square roots

#example-block(title: "Example 5")[
  Solve $x^2 + 6x - 7 = 0$

  $
  x^2 + 6x = 7 \
  x^2 + 6x + 9 = 7 + 9 \
  (x + 3)^2 = 16 \
  x + 3 = +- 4 \
  x = 1  quad "or"  quad x = -7
  $
]

// ============================================================
// Practice Problems
// ============================================================
#practice-problems[
  Solve each equation:

  1. $x^2 - 7x + 12 = 0$
  2. $3x^2 + 5x - 2 = 0$
  3. $x^2 - 4x - 21 = 0$
  4. $2x^2 - 3x - 5 = 0$
  5. $x^2 - 6x + 10 = 0$ (What does the discriminant tell you?)

  #callout-tip[
    For problem 5, check the discriminant first before attempting to solve.
  ]
]

// ============================================================
// Summary
// ============================================================
#lesson-summary[
  #boxed-equation[$a x^2 + b x + c = 0$]

  #table(
    columns: (auto, auto),
    [*Method*], [*Best When*],
    [Factoring], [$a = 1$ and $c$ has few factors],
    [Quadratic Formula], [Any quadratic (always works)],
    [Completing Square], [Vertex form needed],
  )

  *Key formula:* $ x = (-b +- sqrt(b^2 - 4 a c)) / (2 a) $
]

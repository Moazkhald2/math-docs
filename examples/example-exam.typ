// ============================================================
// Example: Chapter 2 Test - Linear Equations (Grade 8)
// ============================================================
// Compile: typst compile examples/example-exam.typ --root .
// ============================================================

#import "../templates/typst/exam-template.typ": exam, question, mc-options, exam-answer-space
#import "../templates/typst/math-package.typ": answer-key, callout-warning

#show: exam.with(
  title: "Chapter 2 Test: Linear Equations",
  grade: 8,
  subject: "Algebra",
  duration: "45 minutes",
  total-points: 50,
  calculator: "Not permitted",
)

// ============================================================
// Section A: Multiple Choice (20 points)
// ============================================================
= Section A: Multiple Choice (20 points)

#question(number: 1, points: 4)[
  Solve for $x$: $3x + 7 = 22$
  #mc-options(
    $x = 3$,
    $x = 5$,
    $x = 7$,
    $x = 15$,
  )
]

#question(number: 2, points: 4)[
  What is the slope of the line $y = -2x + 5$?
  #mc-options(
    $m = 2$,
    $m = -2$,
    $m = 5$,
    $m = 1/2$,
  )
]

#question(number: 3, points: 4)[
  Which is the solution to $2(x - 3) = 10$?
  #mc-options(
    $x = 2$,
    $x = 5$,
    $x = 8$,
    $x = 13$,
  )
]

#question(number: 4, points: 4)[
  The equation of a line passing through $(0, 4)$ with slope $3$ is:
  #mc-options(
    $y = 3x + 4$,
    $y = 4x + 3$,
    $y = 3x - 4$,
    $y = -3x + 4$,
  )
]

#question(number: 5, points: 4)[
  Solve the system:
  $ cases(
    x + y = 7,
    x - y = 1,
  ) $
  #mc-options(
    $(3, 4)$,
    $(4, 3)$,
    $(5, 2)$,
    $(2, 5)$,
  )
]

// ============================================================
// Section B: Free Response (20 points)
// ============================================================
= Section B: Free Response (20 points)

#question(number: 6, points: 6)[
  Solve and graph the inequality on a number line:
  $ 2x - 5 <= 7 $
  #exam-answer-space(height: 3cm)
]

#question(number: 7, points: 7)[
  Find the equation of a line passing through $(2, 5)$ and $(4, 9)$.
  Write your answer in slope-intercept form $y = m x + b$.
  #exam-answer-space(height: 3cm)
]

#question(number: 8, points: 7)[
  The perimeter of a rectangle is $40$ cm. The length is $4$ cm more than
  twice the width. Find the dimensions.
  #exam-answer-space(height: 3cm)
]

// ============================================================
// Section C: Challenge (10 points)
// ============================================================
= Section C: Challenge (10 points)

#question(number: 9, points: 10)[
  Solve for $x$:
  $ (3x - 2) / 4 - (x + 1) / 3 = 2 $
  #exam-answer-space(height: 4cm)
]

// ============================================================
// Answer Key (hidden on separate page)
// ============================================================
#answer-key[
  1. B) $x = 5$ \
  2. B) $m = -2$ \
  3. C) $x = 8$ \
  4. A) $y = 3x + 4$ \
  5. B) $(4, 3)$ \
  6. $x <= 6$ \
  7. $y = 2x + 1$ \
  8. $w = 16/3$ cm, $l = 44/3$ cm \
  9. $x = 10$
]

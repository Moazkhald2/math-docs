// ============================================================
// Example: Linear Equations - Practice Worksheet (Grade 8)
// ============================================================
// Compile: typst compile examples/example-worksheet.typ --root .
// ============================================================

#import "../templates/typst/worksheet-template.typ": worksheet, problem, difficulty-badge
#import "../templates/typst/math-package.typ": answer-key, callout-tip

#show: worksheet.with(
  title: "Linear Equations - Practice Worksheet",
  grade: 8,
  subject: "Algebra",
  difficulty: "medium",
)

// ============================================================
// Section A: One-Step Equations
// ============================================================
= Section A: One-Step Equations #difficulty-badge(level: "easy")

#problem(number: 1)[$x + 8 = 15$]
#problem(number: 2)[$y - 7 = 11$]
#problem(number: 3)[$3m = 18$]
#problem(number: 4)[$n / 5 = 8$]

// ============================================================
// Section B: Two-Step Equations
// ============================================================
= Section B: Two-Step Equations #difficulty-badge(level: "medium")

#problem(number: 5)[$2x + 5 = 13$]
#problem(number: 6)[$3y - 7 = 14$]

#callout-tip[
  Undo addition/subtraction first, then multiplication/division.
]

#problem(number: 7)[$x / 4 + 3 = 7$]
#problem(number: 8)[$-2m + 9 = 1$]

// ============================================================
// Section C: Variables on Both Sides
// ============================================================
= Section C: Variables on Both Sides #difficulty-badge(level: "hard")

#problem(number: 9)[$5x - 3 = 2x + 9$]
#problem(number: 10)[$4y + 7 = 3y - 2$]

#callout-tip[
  Distribute first, then collect variable terms on one side.
]

#problem(number: 11)[$3(2x - 1) = 5x + 4$]
#problem(number: 12)[$7m - 2(3m + 1) = 8$]

// ============================================================
// Section D: Word Problems
// ============================================================
= Section D: Word Problems #difficulty-badge(level: "hard")

#problem(number: 13)[
  The sum of a number and twice the number is $24$. Find the number.
]

#problem(number: 14)[
  A rectangle has perimeter $36$ cm. The length is $3$ cm more than the width.
  Find the dimensions.
]

#problem(number: 15)[
  Three consecutive integers sum to $42$. Find the integers.
]

// ============================================================
// Answer Key
// ============================================================
#answer-key[
  1. $x = 7$ \
  2. $y = 18$ \
  3. $m = 6$ \
  4. $n = 40$ \
  5. $x = 4$ \
  6. $y = 7$ \
  7. $x = 16$ \
  8. $m = 4$ \
  9. $x = 4$ \
  10. $y = -9$ \
  11. $x = 7$ \
  12. $m = 2$ \
  13. The number is $8$ \
  14. $w = 7.5$ cm, $l = 10.5$ cm \
  15. $13, 14, 15$
]

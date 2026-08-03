# Math-Docs Style Preferences

This file codifies how content should be written, ordered, and styled across all lessons.

## Content Order (Every Lesson)

Every lesson MUST follow this exact section order:

1. **Learning Objectives** — numbered list from frontmatter
2. **Concept Sections** — each topic gets its own `##` heading
3. **Practice Problems** — 4-5 problems with collapsible answer key
4. **Glossary** — table with Term + Definition columns

### Within Each Concept Section

```
## Topic Name

::: {.definition}
Clear definition of the concept.
:::

::: {.property}
Key properties, formulas, or rules in a table.
:::

::: {.example}
Worked example showing the concept in action.
:::
```

**Rule:** Definition comes FIRST, then properties/formulas, then examples. Never put an example before the definition.

## Pacing Rules

| Level | Difficulty | Estimated Time | Problems | Examples per Concept |
|-------|-----------|----------------|----------|---------------------|
| Primary (Gr 3-6) | 1-2 | 20-25 min | 4 | 1-2 |
| Middle (Gr 7-9) | 2-3 | 25-35 min | 5 | 2-3 |
| High (Gr 10-12) | 3-4 | 35-40 min | 5 | 2-3 |
| College (12+) | 4-5 | 40-45 min | 5 | 3-4 |

## Question Ordering

- **Easy → Hard**: Start with straightforward application, end with proofs or multi-step problems
- **Mixed difficulty is OK** for review/revision sheets
- **Spiral**: Each problem should test a DIFFERENT concept from the lesson

## Styling Rules

### Callout Types

| Callout | When to Use | Color |
|---------|-------------|-------|
| `::: {.definition}` | New terms, core concepts | Green |
| `::: {.theorem}` | Theorems, laws, formulas that prove something | Blue |
| `::: {.property}` | Properties, rules, reference tables | Gray |
| `::: {.example}` | Worked examples with solutions | Purple |
| `::: {.formula}` | Single important formula to highlight | Orange |
| `::: {.callout-tip}` | Tips, hints, reminders | Green |
| `::: {.callout-warning}` | Common mistakes, cautions | Orange |

### Answer Keys

- Use `::: {.callout-tip collapse="true"}` for collapsible answer keys
- Include full working for proofs
- For numerical answers, show the final answer with brief reasoning
- Place answer key IMMEDIATELY after the last practice problem

### Math Formatting

- Display math: `$$...$$` on separate lines
- Inline math: `$...$` within sentences
- Use `\text{}` for words inside math mode
- Use `\implies` for logical implications
- Use `\quad` for spacing within math

## Frontmatter Schema

Every `.qmd` file MUST have these fields:

```yaml
---
title: "Topic Name"
type: lesson
level: primary | middle | high | college
grade: "5" | "8" | "11" | "12+"  # quoted string
difficulty: 1  # integer 1-5
estimated_time: 20min
tags: [topic1, topic2, grade-X]
learning_objectives:
  - Objective 1
  - Objective 2
concepts: [concept1, concept2]
related_topics:
  - content/level/topic/index.qmd
---
```

## Directory Structure

```
content/
├── primary/      # Grade 3-6, difficulty 1-2
├── middle/       # Grade 7-9, difficulty 2-3
├── high/         # Grade 10-12, difficulty 3-4
└── college/      # Grade 12+, difficulty 4-5
```

**Rule:** Files MUST be in the correct level directory based on their grade/difficulty. If a topic spans multiple levels, create separate files for each level.

## Cross-References

- Use `related_topics` in frontmatter for related lessons
- Don't link to topics 2+ levels away (e.g., primary → college)
- Primary can link to: primary, middle
- Middle can link to: primary, middle, high
- High can link to: middle, high, college
- College can link to: high, college

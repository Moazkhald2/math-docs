# Math Documentation System

Comprehensive math resources from **Grade 3 to College Level**, built with Quarto + KaTeX + TikZJax + markmap.

## Quick Start

### Prerequisites

- [Quarto](https://quarto.org/docs/get-started/) 1.4+ (for HTML output)
- LaTeX distribution (for Quarto PDF output):
  - Windows: `quarto install tinytex`
  - macOS: `brew install --cask mactex`
  - Linux: `sudo apt install texlive-full`
- [Typst](https://github.com/typst/typst) (for standalone Typst PDF output)

### Build

```bash
# Build HTML
.\build.ps1 -Html

# Build Quarto PDF
.\build.ps1 -Pdf

# Build Typst PDFs (from examples/)
.\build.ps1 -Typst

# Build all formats
.\build.ps1 -All

# Clean output
.\build.ps1 -Clean
```

Or use Quarto directly:

```bash
quarto preview    # Live preview
quarto render     # Build HTML
```

## Project Structure

```
math-docs/
├── content/
│   ├── primary/        # Grade 3-6
│   ├── middle/         # Grade 7-9
│   ├── high/           # Grade 10-12
│   ├── college/        # Undergraduate
│   └── interactive-exams.qmd  # Exam player guide
├── templates/
│   ├── exam-template.qmd       # Quarto exam template
│   ├── lesson-template.qmd     # Quarto lesson template
│   ├── revision-template.qmd   # Quarto revision template
│   ├── summary-template.qmd    # Quarto summary template
│   ├── worksheet-template.qmd  # Quarto worksheet template
│   └── typst/
│       ├── math-package.typ     # Shared math formatting
│       ├── exam-template.typ    # Typst exam template
│       ├── worksheet-template.typ  # Typst worksheet template
│       └── lesson-template.typ  # Typst lesson template
├── examples/
│   ├── example-exam.typ              # Sample exam (Typst)
│   ├── example-worksheet.typ         # Sample worksheet (Typst)
│   ├── example-lesson.typ            # Sample lesson (Typst)
│   └── example-cetz-diagrams.typ     # CeTZ diagram examples (6 types)
├── exams/
│   ├── index.html                    # Open-Exam-Application player
│   ├── sample-exam.json              # Sample question bank
│   ├── convert-to-exam-canvas.mjs    # Converter script → Exam-Canvas format
│   ├── data.json                     # Exam-Canvas format (generated)
│   └── README.md                     # Exam creation guide
├── diagrams/
│   ├── README.md                     # Diagram workflow guide
│   └── penrose/
│       ├── README.md                 # Penrose setup guide
│       ├── venn.dsl                  # Domain: set theory
│       ├── venn.sub                  # Substance: A, B, C sets
│       ├── venn.sty                  # Style: circles, overlap
│       └── compile.mjs              # Compile script
├── assets/
│   ├── css/custom.css          # Adaptive themes
│   └── js/
│       ├── mindmap-setup.js    # markmap integration
│       └── tikz-setup.js       # TikZJax integration
├── _quarto.yml                 # Main config
├── build.ps1                   # Build script
└── index.qmd                   # Home page
```

## Tech Stack

| Component | Tool | Purpose |
|-----------|------|---------|
| Build System | Quarto | HTML + PDF generation |
| Math Rendering | KaTeX | Fast LaTeX math in browser |
| Geometry | TikZJax / ExcaliMath | TikZ diagrams via WASM / Interactive diagrams |
| Native Diagrams | CeTZ (Typst) | TikZ-like diagrams rendered natively in Typst |
| Notation→Diagram | Penrose | Mathematical notation → constraint-based SVG |
| Mindmaps | markmap | Markdown → interactive mindmaps |
| PDF Generation | Typst | Fast standalone PDF (alternative to LaTeX) |
| Interactive Exams | Open-Exam-Application / Exam-Canvas | Self-grading browser-based tests |
| Future | @xiangfa/mindmap | React-based mindmap upgrade path |
| Styling | Custom CSS | Adaptive themes by grade level |

## Document Types

| Type | Filename Suffix | Description |
|------|----------------|-------------|
| Lesson | `index.qmd` | Full lesson with examples |
| Exam | `*-exam.qmd` | Timed test with answer key |
| Revision | `*-revision.qmd` | Formula grid, key concepts |
| Summary | `*-summary.qmd` | One-page condensed overview |
| Worksheet | `*-worksheet.qmd` | Practice problems |

## Content Creation Workflows

### Option 1: Quarto (HTML + PDF via LaTeX)

Best for: Book-style content that appears in the navigation.

1. Create a `.qmd` file in the appropriate `content/<level>/<topic>/` directory
2. Use KaTeX math delimiters: `$...$` for inline, `$$...$$` for display
3. Use Quarto callout boxes: `::: {.callout-note}`
4. Rebuild: `.\build.ps1`

### Option 2: Typst (Standalone PDF)

Best for: Quick PDF generation without LaTeX overhead.

1. Create a `.typ` file in the `examples/` directory
2. Import a template from `templates/typst/`
3. Compile: `typst compile examples/my-file.typ --root .`
4. Or batch build: `.\build.ps1 -Typst`

```typst
#import "templates/typst/exam-template.typ": exam, question
#show: exam.with(title: "My Test", grade: 8, duration: "30 min")

= Section A
#question(number: 1)[Solve: $2x + 3 = 7$]
```

### Option 3: Interactive Exams (Browser)

Best for: Self-grading online practice tests.

Two options:

**Open-Exam-Application** (current):
1. Create a JSON question bank in `exams/` (see `sample-exam.json`)
2. Open `exams/index.html` in a browser
3. Load the JSON file and start the exam

**Exam-Canvas** (upgrade path — ✅ CLONED AND READY):
- More feature-rich (whiteboard, instructor mode, multi-subject)
- JSON format converter: `node exams/convert-to-exam-canvas.mjs`
- Clone: `git clone https://github.com/simplearyan/exam-canvas exams/exam-canvas`
- Copy data: place `exams/data.json` into `exams/exam-canvas/public/`
- Dev: `cd exams/exam-canvas; npm install --legacy-peer-deps; npm run dev`
- Build: `cd exams/exam-canvas; npm run build` → output in `exams/exam-canvas/dist/`

### Option 4: Native Diagrams (CeTZ)

Best for: Diagrams embedded in Typst PDF output.

CeTZ is a TikZ-inspired drawing library for Typst. Example:

```typst
#import "@preview/cetz:0.5.2"
#cetz.canvas({
  import cetz.draw: *
  line((0,0), (2,1))
  circle((1,1), radius: 0.5)
  content((1, -0.5), [$x^2$])
})
```

See `examples/example-cetz-diagrams.typ` for 6 complete diagram types (coordinate grid, parabola, right triangle, unit circle, Venn, number line).

Compile: `.\build.ps1 -Typst` (auto-detects all .typ files)

### Option 5: Notation-to-Diagram (Penrose)

Best for: Automatically generating diagrams from mathematical descriptions.

Penrose translates **domain** (`.dsl`) + **substance** (`.sub`) + **style** (`.sty`) trios into SVGs. See `diagrams/penrose/` for a Venn diagram example trio.

Local compilation (no native dependencies required):
```bash
cd diagrams/penrose
node compile.mjs     # → produces venn.svg
```

The `compile.mjs` script uses `@penrose/core` with jsdom (DOM only, no canvas).
If you use the `roger` CLI (`npx roger trio file.dsl file.sub file.sty --render`),
it requires native `canvas` (node-canvas with build tools).

Online alternative: [Penrose Editor](https://penrose.cs.cmu.edu/try/)

### Option 6: Diagrams (ExcaliMath / TikZJax)

Best for: Geometry figures and function graphs in Quarto HTML output.

- **Quick diagrams**: Use ExcaliMath desktop app, export as SVG
- **Publication-quality**: Use TikZ code blocks in .qmd files

## Templates

### From templates directory

Copy and modify templates from the `templates/` directory as starting points.

### From examples directory

Typst example files show complete documents with real content:

```bash
# Compile and view any example
typst compile examples/example-lesson.typ --root .
```

## License

MIT

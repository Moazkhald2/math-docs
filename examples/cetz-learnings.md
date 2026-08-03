# CeTZ + Typst Learnings (July 2026)

## Key Issue: Thin Strokes = Invisible Diagrams

CeTZ 0.5.2 works with Typst 0.15.1, but diagrams with stroke widths below 1pt
are nearly invisible at normal PDF zoom levels.

**Fix:** Use stroke widths >= 1pt for all diagram elements:
- `stroke(black + 1pt)` for outlines (not 0.5pt)
- `stroke(color + 2pt)` for emphasized lines
- `stroke(color + 1.2pt)` for secondary lines/arcs

## Import Pattern

```typst
#import "@preview/cetz:0.5.2"
#let canvas = cetz.canvas

// Inside canvas blocks:
#canvas({
  import cetz.draw: *
  // drawing code
})
```

Using `#let canvas = cetz.canvas` is fine, but you MUST keep `cetz` namespace
for `import cetz.draw: *` inside canvas blocks.

## Canvas Sizing

- Default: 1 coordinate unit = 1cm
- Auto-sized canvas means origin (0,0) starts at top-left of content area
- "Up is positive" — y increases upward (math coordinate system)

## Syntax Gotchas (Typst 0.15.1)

- `degree` not `circ` for degree symbol
- `oo` not `infty` for infinity
- `approx` needs space before number: `approx 1.414`
- `sqrt()` needs parentheses: `sqrt(5)` (not `sqrt5`)
- Multi-letter math functions: `"arccosh"(x)` (quoted)
- Arithmetic needs spaces: `cx - 1.5` (not `cx-1.5`)
- Table cells need commas: `[cell1], [cell2],`

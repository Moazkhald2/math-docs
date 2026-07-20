# Penrose Diagrams

[Penrose](https://penrose.cs.cmu.edu) translates mathematical notation into
beautiful, constraint-based diagrams. You write a **domain** (math concepts),
a **substance** (concrete objects/relations), and a **style** (visual rules);
Penrose solves constraints to generate the diagram.

## Files

| File | Purpose |
|------|---------|
| `venn.dsl` | Domain: set theory concepts |
| `venn.sub` | Substance: three sets A, B, C with relations |
| `venn.sty` | Style: circles, containment, overlap |
| `venn.svg` | Output (generated) |
| `compile.mjs` | Node.js compile script |

## Usage

```bash
# Compile trio to SVG:
node compile.mjs

# Or using the CLI (if @penrose/roger is configured):
npx roger trio venn.dsl venn.sub venn.sty --render
```

## How It Works

Penrose uses constraint-based optimization:
1. **Domain** (`.dsl`): defines mathematical types and relations
2. **Substance** (`.sub`): declares concrete objects and relations
3. **Style** (`.sty`): specifies visual representation rules
4. The engine solves constraints to produce a layout, then renders SVG

## Customization

Edit the trio files to change the diagram. Each compile run produces a
different layout (constraint solver starts from random initial positions).
Run multiple times and pick the best output.

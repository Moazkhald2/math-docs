# Diagrams & Geometry Figures

This directory stores diagram source files for math illustrations.

## ExcaliMath (Recommended)

[ExcaliMath](https://github.com/tamerUAE/excalimath) is an open-source companion plugin for Excalidraw that adds:
- **LaTeX equations** — KaTeX rendering with live preview
- **Function graphs** — Plotly.js with multi-function support
- **80+ STEM shapes** — Geometry, algebra, statistics, physics, chemistry, biology

### Workflow

1. **Install** — Download the ExcaliMath desktop app from [releases](https://github.com/tamerUAE/excalimath/releases)
2. **Create** — Draw diagrams using the Excalidraw canvas + ExcaliMath tools
3. **Export** — Export as SVG (recommended) or PNG
4. **Include** — Place exported files in `assets/diagrams/` and reference in `.qmd` files:

```markdown
![Triangle diagram](assets/diagrams/triangle-inequality.svg)
```

### ExcaliMath vs TikZJax

| Tool | When to Use |
|------|-------------|
| **ExcaliMath** | Quick interactive diagrams, hand-drawn style, complex layouts |
| **TikZJax** | Publication-quality LaTeX TikZ diagrams, precise geometry |

Both are supported — use whichever fits your workflow.

## Alternative: GeoGebra

[GeoGebra](https://www.geogebra.org/) is another excellent option for dynamic geometry and graphing. Export as SVG or PNG for inclusion in docs.

## File Naming

```
topic-description.ext
```

Examples:
- `triangle-inequality.svg`
- `quadratic-parabola.svg`
- `unit-circle.png`

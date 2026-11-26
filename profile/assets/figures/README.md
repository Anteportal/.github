# Figures

Vector figures used by the organization profile [README](../README.md).

| File | Use |
| --- | --- |
| `fig1-system-architecture` | Hero: two closed force loops and the locating-only XY stage |
| `fig2-workflow-gates` | Intent/Gerber -> Process IR -> five deterministic gates -> 30-minute cycle |
| `fig3-v1-v2-roadmap` | V1 physical baseline -> ground-truth dataset -> V2 algorithmic cost-down |
| `fig4-error-budget` | Normalized 3σ error budget and RSS margin |

Each figure is published as:

- `.svg` — preferred; text is converted to paths so it renders identically on GitHub and in dark mode;
- `.png` — fallback for environments that do not render SVG.

Editable TikZ sources live in [`src/`](src/). The palette follows the engineering baseline: `#102A43` (navy), `#C85A28` (orange), `#26788C` (teal), `#F4F6F8` (mist), `#D9DEE3` (line gray), `#4A5560` (text gray).

To rebuild all four figures:

```bash
./src/build.sh
```

The script compiles each TikZ source with XeLaTeX, exports SVG with PyMuPDF, flattens glyph references into plain `<path>` elements, and renders the PNG fallback with Ghostscript. Requirements: XeLaTeX, Python 3 with PyMuPDF, and Ghostscript.

The sources use XeLaTeX with Helvetica. On a machine without Helvetica, replace `\setsansfont{Helvetica}` with an available sans-serif font before rebuilding.

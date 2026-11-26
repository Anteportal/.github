#!/usr/bin/env bash
# Rebuild the four README figures from their TikZ sources.
# Requires: XeLaTeX, Python 3 with PyMuPDF, Ghostscript.
set -euo pipefail
cd "$(dirname "$0")"

for tex in fig*.tex; do
  base="${tex%.tex}"
  echo "==> ${base}"
  xelatex -interaction=nonstopmode -halt-on-error "${tex}" >/dev/null

  # PDF -> SVG, then flatten glyph <use> references into plain <path> elements
  # so the SVG renders identically in every viewer and sanitizer.
  python3 -I - "${base}" <<'PY'
import re, sys
import pymupdf

base = sys.argv[1]
doc = pymupdf.open(base + ".pdf")
svg = doc[0].get_svg_image(text_as_path=True)

defs = dict(re.findall(r'<path id="([^"]+)" d="([^"]+)"\s*/>', svg))

def flatten(match):
    tag = match.group(0)
    attrs = dict(re.findall(r'([\w:-]+)="([^"]*)"', tag))
    href = attrs.get("xlink:href", "")
    d = defs.get(href[1:]) if href.startswith("#") else None
    if d is None:
        return tag
    return '<path d="{}" transform="{}" fill="{}"/>'.format(
        d, attrs.get("transform", ""), attrs.get("fill", "")
    )

svg = re.sub(r"<use\b[^>]*/>", flatten, svg)
svg = re.sub(r'<path id="font_[^"]+"[^>]*/>', "", svg)
svg = re.sub(r"<defs>\s*</defs>", "", svg)
open("../" + base + ".svg", "w").write(svg)
PY

  gs -dSAFER -dBATCH -dNOPAUSE -sDEVICE=pngalpha -r220 \
     -dGraphicsAlphaBits=4 -dTextAlphaBits=4 \
     -sOutputFile="../${base}.png" "${base}.pdf" >/dev/null

  rm -f "${base}.aux" "${base}.log" "${base}.pdf"
done

echo "done: ../*.svg and ../*.png"

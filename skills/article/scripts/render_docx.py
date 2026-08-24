#!/usr/bin/env python3
"""
render_docx.py — render an article content-spec (JSON) to a formatted .docx.

Usage:
    python3 render_docx.py <spec.json> <output.docx>

Schema: see skills/article/references/article-craft.md ("Content spec schema").
Requires: python-docx (pip install python-docx)
"""
import json
import sys

try:
    from docx import Document
    from docx.shared import Pt, RGBColor, Inches
    from docx.enum.text import WD_ALIGN_PARAGRAPH
    from docx.oxml.ns import qn
    from docx.oxml import OxmlElement
except ImportError:
    print("Missing dependency: python-docx. Install with: pip install python-docx", file=sys.stderr)
    sys.exit(1)

CALLOUT_STYLE = {
    "tldr":     {"emoji": "📌", "default_label": "TL;DR", "bg": "DCEEFB"},
    "insight":  {"emoji": "💡", "default_label": None,    "bg": "DFF5EA"},
    "warning":  {"emoji": "⚠️", "default_label": None,    "bg": "FDEFD3"},
    "link":     {"emoji": "🔗", "default_label": None,    "bg": "E9ECF5"},
    "nextread": {"emoji": "🗺️", "default_label": "What to read next", "bg": "F0E9F7"},
}
IMAGE_BG = "F2F2F2"
CODE_BG = "F2F2F2"
MUTED_GRAY = "6B7A99"


def set_cell_bg(cell, hex_color):
    shd = OxmlElement("w:shd")
    shd.set(qn("w:val"), "clear")
    shd.set(qn("w:color"), "auto")
    shd.set(qn("w:fill"), hex_color)
    cell._tc.get_or_add_tcPr().append(shd)


def boxed_table(doc, bg):
    table = doc.add_table(rows=1, cols=1)
    table.autofit = True
    cell = table.cell(0, 0)
    set_cell_bg(cell, bg)
    # clear the default empty paragraph so callers control paragraphs explicitly
    cell.paragraphs[0].text = ""
    return cell


def add_run(paragraph, text, bold=False, italic=False, color=None, size=None, mono=False):
    run = paragraph.add_run(text)
    run.bold = bold
    run.italic = italic
    if color:
        run.font.color.rgb = RGBColor.from_string(color)
    if size:
        run.font.size = Pt(size)
    if mono:
        run.font.name = "Consolas"
    return run


def render_kicker(doc, text):
    p = doc.add_paragraph()
    add_run(p, text.upper(), bold=True, color=MUTED_GRAY, size=10)


def render_byline(doc, text):
    p = doc.add_paragraph()
    add_run(p, text, italic=True, color=MUTED_GRAY, size=11)


def render_heading(doc, text, level):
    doc.add_heading(text, level=level)


def render_paragraph(doc, text):
    doc.add_paragraph(text)


def render_rule_item(doc, block):
    p = doc.add_paragraph()
    add_run(p, f"{block['number']}. {block['title']}", bold=True)
    for line in block.get("lines", []):
        lp = doc.add_paragraph(line, style="List Paragraph")
        lp.paragraph_format.left_indent = Inches(0.25)


def render_callout(doc, block):
    style = block["style"]
    if style == "quote":
        p = doc.add_paragraph()
        p.alignment = WD_ALIGN_PARAGRAPH.CENTER
        add_run(p, block["text"], italic=True, size=13)
        return

    spec = CALLOUT_STYLE[style]
    cell = boxed_table(doc, spec["bg"])
    label = block.get("label") or spec["default_label"]
    header = cell.paragraphs[0]
    header.text = ""
    prefix = f"{spec['emoji']}  " if spec["emoji"] else ""
    add_run(header, f"{prefix}{label}" if label else spec["emoji"], bold=True)
    body = cell.add_paragraph()
    add_run(body, block["text"])
    doc.add_paragraph()  # spacing after the box


def render_code(doc, block):
    cell = boxed_table(doc, CODE_BG)
    lines = block["code"].split("\n")
    first = cell.paragraphs[0]
    add_run(first, lines[0], mono=True, size=10)
    for line in lines[1:]:
        p = cell.add_paragraph()
        add_run(p, line, mono=True, size=10)
    doc.add_paragraph()


def render_table(doc, block):
    header = block["header"]
    rows = block["rows"]
    table = doc.add_table(rows=1 + len(rows), cols=len(header))
    table.style = "Light Grid Accent 1"
    for i, h in enumerate(header):
        cell = table.cell(0, i)
        cell.text = ""
        add_run(cell.paragraphs[0], h, bold=True)
    for r, row in enumerate(rows, start=1):
        for c, val in enumerate(row):
            table.cell(r, c).text = str(val)
    doc.add_paragraph()


def render_image_box(doc, block, index=None):
    cell = boxed_table(doc, IMAGE_BG)
    header = cell.paragraphs[0]
    name = block["name"]
    label = f"{index} — {name}" if index is not None else name
    add_run(header, f"🖼️  IMAGE: {label}", bold=True)
    used_at = cell.add_paragraph()
    add_run(used_at, f"Used at: {block['used_at']}", italic=True, color=MUTED_GRAY)
    if block.get("search"):
        search_p = cell.add_paragraph()
        add_run(search_p, f"Search: {block['search']}", italic=True, color=MUTED_GRAY)
    if block.get("prompt"):
        prompt_p = cell.add_paragraph()
        add_run(prompt_p, block["prompt"])
    doc.add_paragraph()


def render_signoff(doc, block):
    p = doc.add_paragraph()
    add_run(p, block["text"])
    if block.get("byline"):
        bp = doc.add_paragraph()
        add_run(bp, block["byline"], italic=True)


def render(spec, doc):
    if spec.get("kicker"):
        render_kicker(doc, spec["kicker"])

    doc.add_heading(spec["title"], level=0)  # 'Title' style
    if spec.get("subtitle"):
        sub = doc.add_paragraph(spec["subtitle"])
        sub.style = doc.styles["Subtitle"] if "Subtitle" in [s.name for s in doc.styles] else sub.style
    if spec.get("byline"):
        render_byline(doc, spec["byline"])

    doc.add_paragraph()  # breathing room before body

    images = []
    for block in spec["blocks"]:
        t = block["type"]
        if t == "heading1":
            render_heading(doc, block["text"], 1)
        elif t == "heading2":
            render_heading(doc, block["text"], 2)
        elif t == "paragraph":
            render_paragraph(doc, block["text"])
        elif t == "rule_item":
            render_rule_item(doc, block)
        elif t == "callout":
            render_callout(doc, block)
        elif t == "code":
            render_code(doc, block)
        elif t == "table":
            render_table(doc, block)
        elif t == "image":
            render_image_box(doc, block)
            images.append(block)
        elif t == "signoff":
            render_signoff(doc, block)
        else:
            raise ValueError(f"Unknown block type: {t!r}")

    if images:
        doc.add_page_break()
        doc.add_heading("Image Appendix", level=1)
        doc.add_paragraph("AI Image Prompts and Search Notes")
        note = doc.add_paragraph()
        add_run(
            note,
            "All images below are AI-generation prompts unless marked SEARCH, in which case "
            "the note points to what to look for online, ideally an official diagram or your "
            "own terminal screenshot.",
            italic=True, color=MUTED_GRAY,
        )
        doc.add_paragraph()
        for i, block in enumerate(images, start=1):
            render_image_box(doc, block, index=i)


def main():
    if len(sys.argv) != 3:
        print("Usage: render_docx.py <spec.json> <output.docx>", file=sys.stderr)
        sys.exit(1)

    spec_path, out_path = sys.argv[1], sys.argv[2]
    with open(spec_path, encoding="utf-8") as f:
        spec = json.load(f)

    doc = Document()
    style = doc.styles["Normal"]
    style.font.name = "Calibri"
    style.font.size = Pt(11)

    render(spec, doc)
    doc.save(out_path)
    print(f"✓ {out_path}")


if __name__ == "__main__":
    main()

"""Creates kdp-reference.docx: the style sheet pandoc uses for the KDP eBook upload file.
Usage: python3 make-kdp-reference.py <pandoc-default-reference.docx> <out.docx>
"""
import sys
from docx import Document
from docx.enum.style import WD_STYLE_TYPE
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.shared import Pt, Inches, RGBColor
from docx.oxml.ns import qn

src, dst = sys.argv[1], sys.argv[2]
d = Document(src)
S = d.styles
BLACK = RGBColor(0, 0, 0)
SERIF = 'Georgia'


def find(name):
    # python-docx's S[name] lookup misses pandoc's capitalised built-ins, so match by name
    for st in S:
        if st.name == name:
            return st
    return None


def para_style(name, base='Normal'):
    st = find(name)
    if st is not None:
        return st
    else:
        st = S.add_style(name, WD_STYLE_TYPE.PARAGRAPH)
        st.base_style = find(base)
        return st


def fmt(st, size=None, bold=None, italic=None, align=None, before=0, after=0,
        indent=None, line=1.15, caps=False, keep_next=False):
    f = st.font
    f.name = SERIF
    rfonts = st.element.rPr.find(qn('w:rFonts'))
    for attr in ('w:asciiTheme', 'w:hAnsiTheme', 'w:eastAsiaTheme', 'w:cstheme'):
        rfonts.attrib.pop(qn(attr), None)   # theme fonts would override Georgia
    f.color.rgb = BLACK
    if size: f.size = Pt(size)
    if bold is not None: f.bold = bold
    if italic is not None: f.italic = italic
    f.all_caps = caps
    p = st.paragraph_format
    if align is not None: p.alignment = align
    p.space_before = Pt(before)
    p.space_after = Pt(after)
    p.line_spacing = line
    p.first_line_indent = indent
    p.keep_with_next = keep_next


C = WD_ALIGN_PARAGRAPH.CENTER
fmt(find('Normal'), size=12)
fmt(para_style('Body Text'), size=12, after=8, indent=Inches(0))     # nonfiction: block paragraphs
fmt(para_style('First Paragraph', 'Body Text'), size=12, after=8, indent=Inches(0))  # after a heading
fmt(para_style('Compact'), size=12, after=4, indent=Inches(0))       # list items
fmt(find('Heading 2'), size=15, bold=True, italic=False, before=20, after=8, keep_next=True)
fmt(find('Heading 3'), size=13, bold=True, italic=True, before=14, after=6, keep_next=True)
ck = para_style('Checklist')
fmt(ck, size=12, after=6, indent=Inches(-0.3))
ck.paragraph_format.left_indent = Inches(0.3)
bt = para_style('Block Text')
fmt(bt, size=11, before=4, after=6, indent=Inches(0))
bt.paragraph_format.left_indent = Inches(0.4)
bt.paragraph_format.right_indent = Inches(0.2)
fmt(find('Heading 1'), size=20, bold=True, italic=False, align=C, before=36, after=30, keep_next=True)
fmt(para_style('Book Title'), size=30, bold=True, align=C, before=120, after=24)
fmt(para_style('Centered'), size=12, align=C, before=6, after=6, indent=Inches(0))
fmt(para_style('Front Heading'), size=18, bold=True, align=C, before=36, after=24, keep_next=True)
fmt(para_style('Copyright Text'), size=10, align=C, after=8, indent=Inches(0))
fmt(para_style('Dedication'), size=13, italic=True, align=C, before=8, after=8, indent=Inches(0))
fmt(para_style('Contents Entry'), size=12, align=C, after=6, indent=Inches(0))
fmt(para_style('Scene Break'), size=12, align=C, before=12, after=12, indent=Inches(0))

# Word's built-in "toc 1" style for the Table of Contents entries (centered, no indent).
if find('toc 1') is None:
    from docx.oxml import parse_xml
    d.styles.element.append(parse_xml(
        '<w:style xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main" '
        'w:type="paragraph" w:styleId="TOC1"><w:name w:val="toc 1"/><w:basedOn w:val="Normal"/>'
        '<w:next w:val="Normal"/><w:uiPriority w:val="39"/><w:unhideWhenUsed/>'
        '<w:pPr><w:spacing w:before="0" w:after="120"/><w:jc w:val="center"/></w:pPr>'
        '<w:rPr><w:rFonts w:ascii="Georgia" w:hAnsi="Georgia"/><w:sz w:val="24"/></w:rPr></w:style>'))

# Kindle reflows text: no headers, footers or page numbers anywhere.
for sec in d.sections:
    for hf in (sec.header, sec.footer, sec.first_page_header, sec.first_page_footer,
               sec.even_page_header, sec.even_page_footer):
        hf.is_linked_to_previous = True

d.save(dst)

#!/usr/bin/env python3
"""Генерира Nauchi-Haskell-za-tvoe-dobro-A4.pdf от HTML главите в lyah-bg-q8x3/.

Пуска се от корена на хранилището (GitHub Actions workflow build-lyah-pdf.yml).
Корицата се изважда от съществуващия PDF преди той да бъде презаписан.
"""
import re, pathlib, tempfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
SRC = ROOT / "lyah-bg-q8x3"
PDF = ROOT / "Nauchi-Haskell-za-tvoe-dobro-A4.pdf"
ORDER = ["introduction","starting-out","types-and-typeclasses","syntax-in-functions","recursion",
"higher-order-functions","modules","making-our-own-types-and-typeclasses","input-and-output",
"functionally-solving-problems","functors-applicative-functors-and-monoids","a-fistful-of-monads",
"for-a-few-monads-more","zippers","faq"]

def extract_cover(tmpdir):
    """Първата картинка от първа страница на съществуващия PDF; резервен вариант — asset."""
    try:
        import fitz  # PyMuPDF
        doc = fitz.open(PDF)
        # Корицата е цялата първа страница — рендерираме я като картинка.
        pix = doc[0].get_pixmap(dpi=150)
        cover = pathlib.Path(tmpdir) / "cover.jpg"
        pix.save(cover)
        print("cover rendered from existing PDF first page:", pix.w, "x", pix.h)
        return cover
    except Exception as e:
        print("WARNING: cover extraction failed:", e)
    fallback = ROOT / "assets" / "lyah-book-blue.jpg"
    print("WARNING: using fallback cover asset:", fallback)
    return fallback

def content_of(name):
    s = (SRC/f"{name}.html").read_text(encoding="utf-8")
    m = re.search(r'<div id="content">(.*)</div>\s*</div>\s*(?:<script|</body)', s, re.S)
    body = m.group(1) if m else re.search(r'<body[^>]*>(.*)</body>', s, re.S).group(1)
    body = re.sub(r'<script.*?</script>', '', body, flags=re.S)
    body = re.sub(r'<button.*?</button>', '', body, flags=re.S)
    body = re.sub(r'<div class="footdiv".*?</div>', '', body, flags=re.S)
    # internal links -> anchors to chapters
    body = re.sub(r'href="([a-z\-]+)\.html(#[^"]*)?"', r'href="#ch-\1"', body)
    return body.strip()

def main():
    chapters, toc = [], []
    for i, name in enumerate(ORDER, 1):
        body = content_of(name)
        m = re.search(r'<h1[^>]*>(.*?)</h1>', body, re.S)
        title = re.sub(r'<[^>]+>', '', m.group(1)).strip()
        body = body[:m.start()] + f'<h1 id="ch-{name}">{i}. {title}</h1>' + body[m.end():]
        chapters.append(f'<section class="chapter">{body}</section>')
        toc.append(f'<li><a href="#ch-{name}">{i}. {title}</a></li>')

    html = f"""<!DOCTYPE html><html lang="bg"><head><meta charset="utf-8">
<title>Научи Haskell за твое добро!</title><style>
@page {{ size: A4; margin: 2cm 2cm 2.2cm 2cm;
  @bottom-center {{ content: counter(page); font-family:'Liberation Serif',serif; font-size:11pt; color:#333; }} }}
@page cover {{ margin:0; @bottom-center {{ content:none; }} }}
body {{ font-family:'Liberation Serif',serif; font-size:13.5pt; line-height:1.6; color:#111; }}
.cover {{ page:cover; }} .cover img {{ width:210mm; height:297mm; object-fit:cover; display:block; }}
.toc {{ page-break-after:always; }}
.toc h1 {{ font-size:22pt; margin-bottom:1.2em; }}
.toc ul {{ list-style:none; padding:0; }}
.toc li {{ margin:.45em 0; font-size:12pt; }}
.toc a {{ color:#111; text-decoration:none; }}
.toc a::after {{ content: leader('.') ' ' target-counter(attr(href), page); }}
.attrib {{ margin-top:3em; font-size:11pt; line-height:1.5; }}
.chapter {{ page-break-before:always; }}
h1 {{ font-size:22pt; line-height:1.2; margin:0 0 .8em; }}
h2 {{ font-size:16pt; margin:1.4em 0 .5em; page-break-after:avoid; }}
h3 {{ font-size:13pt; margin:1.2em 0 .4em; page-break-after:avoid; }}
p {{ margin:.55em 0; text-align:justify; }}
pre, code {{ font-family:'Liberation Mono',monospace; }}
pre {{ font-size:10.5pt; line-height:1.35; background:#f5f5f5; border:1px solid #ddd;
  padding:.7em .9em; white-space:pre-wrap; word-wrap:break-word; page-break-inside:avoid; }}
code {{ font-size:11.5pt; }}
.hintbox {{ border:1px solid #bbb; background:#fafafa; padding:.6em 1em; margin:1em 0; page-break-inside:avoid; }}
.label {{ font-weight:bold; }}
img {{ max-width:100%; }}
a {{ color:#111; }}
table {{ border-collapse:collapse; }} td, th {{ padding:.2em .6em; }}
</style></head><body>
<div class="cover"><img src="cover.jpg"></div>
<div class="toc"><h1>Съдържание</h1><ul>{''.join(toc)}</ul>
<div class="attrib">
<p>Български превод на Learn You a Haskell for Great Good! от Miran Lipovača.<br>
Превод: Евгени Екимов<br>
Оригинал: learnyouahaskell.github.io. Това произведение е лицензирано под Creative Commons Attribution-Noncommercial-Share Alike 3.0 Unported License - преводът се разпространява под същия лиценз, само за некомерсиална употреба.</p>
</div></div>
{''.join(chapters)}
</body></html>"""

    with tempfile.TemporaryDirectory() as tmp:
        cover = extract_cover(tmp)
        html = html.replace('src="cover.jpg"', f'src="{cover.as_uri()}"')
        book = pathlib.Path(tmp) / "book.html"
        book.write_text(html, encoding="utf-8")
        print("book.html", len(html)//1024, "KB,", len(chapters), "chapters")
        from weasyprint import HTML
        HTML(filename=str(book), base_url=tmp).write_pdf(str(PDF))
    print("pdf done:", PDF, PDF.stat().st_size, "bytes")

if __name__ == "__main__":
    main()

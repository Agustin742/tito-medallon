"""Inlines the fonts and photos into one file that opens anywhere: index.html."""
import base64, pathlib
here = pathlib.Path(__file__).parent
page = (here / "source.html").read_text(encoding="utf-8")
for font in ("gloock.woff2", "belleza.woff2"):
    data = base64.b64encode((here / font).read_bytes()).decode()
    page = page.replace(f'url("{font}")', f'url("data:font/woff2;base64,{data}")')
for photo in ("tito", "double", "garden", "sleepy"):
    data = base64.b64encode((here / f"{photo}.webp").read_bytes()).decode()
    page = page.replace(f'src="{photo}.webp"', f'src="data:image/webp;base64,{data}"')
(here / "index.html").write_text(page, encoding="utf-8")

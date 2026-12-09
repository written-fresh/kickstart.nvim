"""Convert the reading area of a Crafting Interpreters chapter to Markdown."""

import html
import re
import sys
from urllib.error import URLError
from urllib.request import urlopen

import html2text


def convert(page, url):
    article = re.search(r"<article\b[^>]*>(.*?)</article>", page, re.S)
    if article is None:
        raise ValueError("Could not find the chapter in the downloaded page")
    content = article[1].replace("&#8202;", "").replace("</small>", "</small> ")
    content = re.sub(r'<div class="number">\d+</div>', "", content, count=1)
    examples = []

    def extract_example(match):
        block = match[1]
        code_parts = re.findall(r"<pre\b[^>]*>(.*?)</pre>", block, re.S)
        code = html.unescape(re.sub(r"<[^>]+>", "", "".join(code_parts))).strip("\n")
        caption = re.search(r'<div class="source-file">(.*?)</div>', block, re.S)
        caption_html = caption[1] if caption else ""
        language = "c" if re.search(r"\.[ch]</em>", caption_html) else ""
        fence = "`" * max(3, max((len(run) for run in re.findall(r"`+", code)), default=0) + 1)
        examples.append(f"{fence}{language}\n{code}\n{fence}")
        return f"<p>{caption_html}</p><p>CLOXBOOKEXAMPLE{len(examples) - 1}END</p>"

    content = re.sub(
        r'<div class="codehilite">(.*?</pre>)\s*</div>'
        r'(?:\s*<div class="source-file-narrow">.*?</div>)?',
        extract_example,
        content,
        flags=re.S,
    )
    converter = html2text.HTML2Text(baseurl=url, bodywidth=0)
    converter.unicode_snob = True
    markdown = converter.handle(content)
    return re.sub(r"CLOXBOOKEXAMPLE(\d+)END", lambda match: examples[int(match[1])], markdown).strip()


if __name__ == "__main__":
    address = sys.argv[1]
    try:
        with urlopen(address, timeout=15) as response:
            page = response.read().decode("utf-8")
        print(convert(page, address))
    except (ValueError, URLError) as error:
        sys.exit(str(error))

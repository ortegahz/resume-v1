#!/usr/bin/env python3
"""把简历类二进制产物（docx / pptx / pdf）抽成纯文本，方便写成 md 入 git。

用法：
    python3 scripts/extract_resume_text.py <文件> [--md] [-o 输出文件]

支持：
    .docx / .pptx  纯标准库（zipfile + XML），docx 按段落、pptx 按幻灯片
    .pdf           调用 `pdftotext -layout`（poppler）；缺失则报错退出

输出：
    默认纯文本；加 --md 时 pptx 每页给一个 `## Slide N` 小节，docx/pdf 原样输出。

纪律（见 memory/rules.md §八）：
    只抽**文字事实**；图片 / 版式 / 配色一律丢弃（用户已确认可丢）。
    抽完必须人工归一断词、核对数字，再写成 memory/resume_source_*.md 入库；
    **源文件本身永不进 git**；联系方式在入库文件里写成 {{占位符}}。
"""

from __future__ import annotations

import argparse
import re
import shutil
import subprocess
import sys
import zipfile
from pathlib import Path
from xml.etree import ElementTree as ET

W = "{http://schemas.openxmlformats.org/wordprocessingml/2006/main}"
A = "{http://schemas.openxmlformats.org/drawingml/2006/main}"


def _docx_paragraphs(path: Path) -> list[str]:
    with zipfile.ZipFile(path) as zf:
        xml = zf.read("word/document.xml")
    root = ET.fromstring(xml)
    out: list[str] = []
    for p in root.iter(W + "p"):
        buf: list[str] = []
        for el in p.iter():
            if el.tag == W + "t":
                buf.append(el.text or "")
            elif el.tag == W + "tab":
                buf.append("\t")
            elif el.tag in (W + "br", W + "cr"):
                buf.append("\n")
        text = "".join(buf).strip()
        if text:
            out.append(text)
    return out


def _pptx_slides(path: Path) -> list[list[str]]:
    with zipfile.ZipFile(path) as zf:
        names = [n for n in zf.namelist() if re.fullmatch(r"ppt/slides/slide\d+\.xml", n)]
        names.sort(key=lambda n: int(re.search(r"(\d+)", Path(n).stem).group(1)))
        slides: list[list[str]] = []
        for name in names:
            root = ET.fromstring(zf.read(name))
            paras: list[str] = []
            for p in root.iter(A + "p"):
                text = "".join(t.text or "" for t in p.iter(A + "t")).strip()
                if text:
                    paras.append(text)
            slides.append(paras)
    return slides


def _pdf_text(path: Path) -> str:
    if not shutil.which("pdftotext"):
        sys.exit("🔴 需要 pdftotext（poppler-utils）才能抽 pdf：%s" % path)
    res = subprocess.run(
        ["pdftotext", "-layout", str(path), "-"],
        capture_output=True,
        text=True,
        check=False,
    )
    if res.returncode != 0:
        sys.exit("🔴 pdftotext 失败：%s" % res.stderr.strip())
    return res.stdout


def main() -> int:
    ap = argparse.ArgumentParser(description="把 docx/pptx/pdf 抽成纯文本（只抽文字）")
    ap.add_argument("path", type=Path)
    ap.add_argument("--md", action="store_true", help="pptx 按幻灯片给 ## Slide N 小节")
    ap.add_argument("-o", "--out", type=Path, default=None, help="输出文件（默认 stdout）")
    args = ap.parse_args()

    path: Path = args.path
    if not path.is_file():
        sys.exit("🔴 文件不存在：%s" % path)
    suffix = path.suffix.lower()

    if suffix == ".docx":
        chunks = _docx_paragraphs(path)
        text = "\n\n".join(chunks) + "\n"
    elif suffix == ".pptx":
        slides = _pptx_slides(path)
        blocks: list[str] = []
        for i, paras in enumerate(slides, start=1):
            head = "## Slide %d" % i if args.md else "=== Slide %d ===" % i
            body = "\n".join(paras) if paras else "(无文字)"
            blocks.append("%s\n\n%s" % (head, body))
        text = "\n\n".join(blocks) + "\n"
    elif suffix == ".pdf":
        text = _pdf_text(path)
    else:
        sys.exit("🔴 不支持的类型：%s（只支持 .docx / .pptx / .pdf）" % suffix)

    if args.out:
        args.out.write_text(text, encoding="utf-8")
        print("✅ 已写出 %s（%d 字符）" % (args.out, len(text)))
    else:
        sys.stdout.write(text)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

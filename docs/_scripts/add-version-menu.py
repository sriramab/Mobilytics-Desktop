#!/usr/bin/env python3
"""Add the version menu to release folders built before it existed (v2.21.0, v2.21.1).

Inserts docs/_version-menu.html just before </head> in every HTML page of every
v* folder on gh-pages that does not have it yet. The page text is not changed.
Pages that already have the menu are skipped, so running it on every publish
is safe and does nothing once the old folders are done.

Usage: add-version-menu.py <pages-folder> <_version-menu.html>
"""
import re
import sys
from pathlib import Path

VERSION = re.compile(r"^v\d+(?:\.\d+)*$")
MARKER = "mx-ver-btn"   # a class name that only the menu uses


def main():
    pages, menu_file = Path(sys.argv[1]), Path(sys.argv[2])
    menu = menu_file.read_text(encoding="utf-8")
    changed = 0
    for folder in sorted(pages.iterdir()):
        if not (folder.is_dir() and VERSION.match(folder.name)):
            continue
        for page in folder.rglob("*.html"):
            text = page.read_text(encoding="utf-8")
            if MARKER in text or "</head>" not in text:
                continue
            page.write_text(text.replace("</head>", menu + "\n</head>", 1), encoding="utf-8")
            changed += 1
    print(f"added the version menu to {changed} older page(s)")


if __name__ == "__main__":
    main()

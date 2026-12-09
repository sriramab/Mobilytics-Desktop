#!/usr/bin/env python3
"""Write versions.json at the root of the docs website (the gh-pages folder).

It lists every frozen release folder (v2.21.0, v2.21.1, ...), newest first, with
the date it was first published. The version menu on the website reads it.

Usage: write-versions.py <pages-folder>
Run it inside a full clone of gh-pages, so Git knows when each folder appeared.
"""
import json
import re
import subprocess
import sys
from datetime import datetime, timezone
from pathlib import Path

VERSION = re.compile(r"^v(\d+(?:\.\d+)*)$")


def first_published(pages, folder):
    """Date (YYYY-MM-DD) of the gh-pages commit that first added this folder, or ""."""
    try:
        out = subprocess.run(
            ["git", "log", "--diff-filter=A", "--format=%cs", "--", folder],
            cwd=pages, capture_output=True, text=True, check=True,
        ).stdout.split()
    except (OSError, subprocess.CalledProcessError):
        return ""
    return out[-1] if out else ""


def main():
    pages = Path(sys.argv[1])
    today = datetime.now(timezone.utc).strftime("%Y-%m-%d")
    found = []
    for d in pages.iterdir():
        m = VERSION.match(d.name)
        if d.is_dir() and m:
            key = tuple(int(n) for n in m.group(1).split("."))
            # a folder not committed yet (the one being published now) gets today
            date = first_published(pages, d.name) or today
            found.append((key, {"name": d.name, "date": date}))
    found.sort(key=lambda x: x[0], reverse=True)
    out = pages / "versions.json"
    out.write_text(json.dumps({"versions": [v for _, v in found]}, indent=2) + "\n", encoding="utf-8")
    print(f"wrote {out} with {len(found)} version(s)")


if __name__ == "__main__":
    main()

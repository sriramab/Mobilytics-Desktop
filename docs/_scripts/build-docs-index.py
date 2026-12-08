#!/usr/bin/env python3
"""Write docs-index.json: which tools have a docs page, and which tool version each page was written for.

The app reads this file to decide which tiles get a "?" button, and whether to show
"this tool has changed since these docs were written".

Usage: build-docs-index.py <docs-folder> <output-json> <docs-version>
"""
import json
import re
import sys
from datetime import datetime, timezone
from pathlib import Path

FRONT_MATTER = re.compile(r"^---\s*\n(.*?)\n---\s*\n", re.S)


def read_front_matter(path):
    match = FRONT_MATTER.match(path.read_text(encoding="utf-8"))
    if not match:
        return {}
    values = {}
    for line in match.group(1).splitlines():
        line = line.split("#", 1)[0].rstrip()
        key, sep, value = line.partition(":")
        if sep and key and not key.startswith(" "):
            values[key.strip()] = value.strip().strip('"').strip("'")
    return values


def main():
    docs_dir, out_file, version = Path(sys.argv[1]), Path(sys.argv[2]), sys.argv[3]
    tools = []
    for page in sorted((docs_dir / "tools").glob("*.qmd")):
        if page.name.startswith("_"):
            continue
        meta = read_front_matter(page)
        if not meta.get("tool_id"):
            print(f"skipped {page.name}: no tool_id", file=sys.stderr)
            continue
        tools.append({
            "id": meta["tool_id"],
            "title": meta.get("title", page.stem),
            "tool_version": meta.get("tool_version", ""),
            "page": f"tools/{page.stem}.html",
        })
    out_file.write_text(json.dumps({
        "docs_version": version,
        "generated": datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
        "tools": tools,
    }, indent=2) + "\n", encoding="utf-8")
    print(f"wrote {out_file} with {len(tools)} tool(s)")


if __name__ == "__main__":
    main()

[![Build Mobilytics Tools](https://github.com/sriramab/mobilytics-vmrdh/actions/workflows/build-mobilytics.yml/badge.svg)](https://github.com/sriramab/mobilytics-vmrdh/actions/workflows/build-mobilytics.yml)

# How to Contribute?

If you have contributed a tool to **Mobilytics Desktop**. You must add a documentation for the tool. The step-by-step procedure to add a help page is detailed here.  

## Adding help for a tool in Mobilytics Desktop

Help lives in two places:

| Where | Repo | What you change |
|---|---|---|
| **Docs** (the help text) | public `sriramab/Mobilytics-Desktop`, folder `docs/` | one `.qmd` page per tool, plus the chapter list |
| **App** (the Help button) | private app repo | `docs: true` on the tool in `renderer-data/tools.js` |

Docs and app are linked by the **tool id**: `tool_id` in the page must be exactly the tool's `id` in `tools.js`.

**Order matters: push the docs first, then release the app.** Each app release freezes a copy of the docs as they are at that moment (`/v<version>/` on the website, and the bundled PDF).

---

## 1. Help for an existing tool

### In the docs (public repo)

1. Copy `docs/tools/_template.qmd` to `docs/tools/<tool-id>.qmd`.
   Files starting with `_` are never published, so the template itself stays hidden.
2. Fill in the front matter:
   ```yaml
   title: "OD Stitch"
   tool_id: od-stitch        # exactly the id in renderer-data/tools.js
   tool_version: 2.12.6      # the tool version you're writing for (shown on its tile)
   ```
3. Optional: who wrote the page. Edit the line under the front matter, or delete it:
   ```markdown
   [Written by Jane Doe]{.chapter-author}
   ```
   It shows on the website and in the PDF. Don't use `author:` in the front matter: the PDF ignores it.
4. Write the page. Keep the template's headings (What you need, Loading your data, Reading the results, …) unless the tool needs something else.
5. Put screenshots in `docs/tools/images/` and refer to them as `images/<file>.png`.
6. Add the page to the chapter list in `docs/_quarto.yml`, under the **Tools** part:
   ```yaml
   - part: "Tools"
     chapters:
       - tools/od-stitch.qmd
   ```
7. Optional: preview locally with `quarto preview docs` (Quarto 1.9 or newer).
8. Commit and push. Within a few minutes the page is live in **Latest** on the website and in the PDF there.

### In the app (private repo)

9. In `renderer-data/tools.js`, add `docs: true` to that tool's entry. Without it the tile has no Help button (the default is `false`).
10. Release the app as usual. The release:
   - freezes the docs into `/v<new version>/` on the website,
   - builds the PDF user manual and puts it in the installer.

After the release, the tool's tile shows **Help**.

---

## 2. A new tool with help

Same as section 1, with these differences:

- Build and add the tool in the app as usual, with `docs: true` in its `tools.js` entry.
- `tool_version` in the page is the tool's first version.
- Push the docs page **before** you release the app that contains the tool, so the page is in that release's frozen copy.

If the docs page isn't pushed in time, nothing breaks: Help opens the newest page online with the yellow note "This help page was added after your installed version of Mobilytics Desktop." The next release then includes it.

---

## 3. Updating help that already exists

Docs only; no app release needed.

1. Edit `docs/tools/<tool-id>.qmd` and push. The change goes live in **Latest**.
2. If the edit covers a newer version of the tool, also update `tool_version` to that version.
   That removes the blue note "This tool was updated in v… This documentation is for v…".

What users see afterwards:

- Users on an older app version still open the frozen copy for their version.
  Their Help window shows **"A newer version of this help page is available. Open newest version"**, which opens your new text in a second window.
- The next app release freezes the new text into its copy and PDF.

Frozen copies (`/v2.21.0/`, `/v2.21.1/`, …) never change. Don't edit the `gh-pages` branch by hand.

---

## What the Help window shows

| Situation | Chip | Note |
|---|---|---|
| Page exists in the user's version | Docs for v2.22.0 | none |
| …and the tool changed after the page was written (`tool_version` older than the tile's version) | Docs for v2.22.0 | blue: "This tool was updated in v… This documentation is for v… Some details may have changed." |
| …and the page was updated online since that release | Docs for v2.22.0 | grey: "A newer version of this help page is available. Open newest version" |
| Page doesn't exist in the user's version, but exists online | Newest docs | yellow: "This help page was added after your installed version of Mobilytics Desktop." |
| No page anywhere | — | "No help page for this tool yet" |
| No internet / site blocked | — | "The online help could not be reached"; **User manual** (bundled PDF) still works |

**Online help** (next to the search box) works the same way for the whole site, with "A newer version of the online help is available" when anything changed since the user's release.

---

## Checklist

**Docs (public repo)**
- [ ] `docs/tools/<tool-id>.qmd` made from `_template.qmd`
- [ ] `tool_id` matches the `id` in `tools.js` exactly
- [ ] `tool_version` set to the tool version the page describes
- [ ] screenshots in `docs/tools/images/`
- [ ] page added to `chapters` in `docs/_quarto.yml`
- [ ] pushed, and checked in **Latest** on the website

**App (private repo)**
- [ ] `docs: true` on the tool in `renderer-data/tools.js`
- [ ] released **after** the docs push

---

## If something looks wrong

| Problem | Likely cause |
|---|---|
| No Help button on the tile | `docs: true` missing, or the installed app is older than the release that added it |
| Help says there's no page | `tool_id` doesn't match the tool's `id`, or the page isn't in the chapter list |
| Page missing from the PDF | page not in the chapter list in `_quarto.yml` |
| Blue note won't go away | `tool_version` in the page is older than the tool's version |
| Release has no PDF | the docs build failed during the release; the app still ships (by design). Check the `build-docs` job log |
| Website not updated | check the **Docs** workflow under the public repo's Actions tab |

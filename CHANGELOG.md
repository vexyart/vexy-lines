---
this_file: CHANGELOG.md
---

# Changelog

## Unreleased

- The manual loads its theme assets from the CDN with fly-january 0.4.0 or later (remote theme assets).
- The manual now builds with fly-january 0.3.0 or later.
- Site now uses the fly-january 0.2.1 theme (chrome: vexy)
- Drafted all 75 planned articles. Each numbered manuscript has a navigation entry and a tracked HTML page (`03fffd3`, verified against the article list).
- Line-edited the manual in the house style and rebuilt it with `python -m mkdocs build --strict` (`3313b2f`).

## 2026-10-18: documentation plugins

- Use MaterialX search, inherited metadata and a topic index; keep ordered navigation in awesome-nav.
- The documentation wrapper installs the plugins required by this site.
- Strict documentation build and rendered output checks passed.

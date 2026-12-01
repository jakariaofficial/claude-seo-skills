---
name: search-intent-extraction
description: >
  Work out what searchers really want for a keyword by studying the current
  page-one results: format, angle, depth, and must-cover topics. Use before
  writing or rewriting a page for a target keyword.
user-invocable: true
argument-hint: "[keyword] [country]"
license: MIT
metadata:
  author: Mohammad Jakaria
  version: "1.0.0"
  category: content-and-intent
---

# Search Intent Extraction

Google already shows you what it thinks the searcher wants. This skill reads that signal.

## Required inputs

| Input | Required? |
|---|---|
| Target keyword | Yes |
| Country / language | Yes (default: ask) |
| Top 10 organic result URLs (pasted, or from an SEO tool connected to Claude) | Yes |
| The user's own page URL (if one exists) | Optional |

If you cannot access live SERPs, ask the user to paste the top 10 URLs and any SERP features they see. Do not guess the SERP.

## Workflow

1. **Dominant intent.** Classify: informational, commercial investigation, transactional, local, navigational. If results are mixed, report the split.
2. **Format.** Count result types: guide, listicle, product/category page, service page, tool/calculator, video, forum.
3. **Angle.** Note recurring angles: "for beginners", "2026", "cost", "near me", "step by step".
4. **Must-cover topics.** Read the top 5 pages; list subtopics that appear in 3 or more of them.
5. **SERP features.** AI Overview, featured snippet, People Also Ask, local pack, video, shopping.
6. **Compare** with the user's page if given.

## Decision rules

- ≥ 6 of top 10 share one format → that format is required; don't fight it.
- Local pack present → page needs location signals and a Google Business Profile.
- AI Overview present → put a direct 40–60 word answer near the top.
- User's page format ≠ dominant format → recommend a format change before any content edits.

## Output format

```
## Search Intent: "<keyword>" (<country>)
- Dominant intent: ...
- Required format: ...
- Common angle: ...
- SERP features: ...
### Must-cover subtopics (with how many top pages cover each)
### Brief for the page (H1, outline, answer box)
### Gaps on the user's page
```

## Guardrails

- Do not copy competitor text; summarise topics only.
- Say clearly when the SERP data came from the user vs a tool.

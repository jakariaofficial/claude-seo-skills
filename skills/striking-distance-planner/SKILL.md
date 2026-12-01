---
name: striking-distance-planner
description: >
  Find keywords ranking in positions 8–20 that are close to page one or the
  top 3, and build a page-by-page plan to push them up. Use when someone wants
  quick SEO wins from existing pages.
user-invocable: true
argument-hint: "[gsc query+page export]"
license: MIT
metadata:
  author: Mohammad Jakaria
  version: "1.0.0"
  category: search-and-demand
---

# Striking Distance Planner

Quick wins come from pages Google already almost trusts. This skill finds them and says exactly what to change.

## Required inputs

| Input | Required? |
|---|---|
| GSC Performance export with **query + page** dimensions, last 3 months | Yes |
| Live URL of each candidate page (to read current title, H1, content) | Yes (fetched by you) |
| Brand terms list | Optional — used to exclude branded queries |

## Workflow

1. Filter to non-brand queries with **average position 8.0–20.0** and **impressions ≥ 100** (lower the threshold for small sites and say so).
2. Group queries by the page that ranks for them.
3. For each page, compute an **opportunity score** = impressions × (expected CTR at position 3 − current CTR). Use a simple CTR curve: pos1 28%, pos2 15%, pos3 10%, pos5 6%, pos10 2.5%, pos15 1%.
4. Take the top 10 pages by score. For each, read the live page and check:
   - Is the main query (and close variants) in the title, H1, and first 100 words?
   - Does the page answer the sub-questions the query implies?
   - Does it have internal links from relevant, strong pages?
   - Is the content older than 12 months?
5. Write 3–5 specific changes per page.

## Decision rules

- Query not in title → rewrite title first (highest-leverage change).
- Several queries with different intents ranking on one page → check `cannibalization` before editing.
- Page has < 3 internal inlinks → add links from 2–3 topically related pages; name them.
- Position 8–12 with low CTR → focus on title/meta. Position 13–20 → focus on content depth and links.

## Output format

```
## Striking Distance Plan — <site>
| Page | Main query | Pos | Impr | Opp. score |
### Page 1: <url>
- Current title: ...
- Suggested title: ...
- Changes: 1) ... 2) ... 3) ...
- Internal links to add from: ...
```

## Guardrails

- Recommendations only; never publish edits.
- Show the filters used so the user can reproduce the list.
- Opportunity score is an estimate — label it as such.

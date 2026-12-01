---
name: cannibalization
description: >
  Detect keyword cannibalization — two or more pages on the same site
  competing for the same query — and decide which page should win and what
  to do with the others. Use when rankings swap between URLs or a topic
  never breaks into the top results.
user-invocable: true
argument-hint: "[gsc query+page export]"
license: MIT
metadata:
  author: Mohammad Jakaria
  version: "1.0.0"
  category: crawl-and-indexing
---

# Pages Fighting Each Other

## Required inputs

| Input | Required? |
|---|---|
| GSC Performance export with **query + page** dimensions (3 months) | Yes |
| List of money pages | Optional — helps decide winners |

## Workflow

1. For each non-brand query with ≥ 50 impressions, list every URL that received impressions.
2. Flag queries where **2+ URLs each have ≥ 10% of impressions**.
3. Check whether the competing URLs actually serve the same intent (read titles and H1s). Different intents (e.g. "price" page vs "how-to" guide) are not true cannibalization.
4. For true cases, pick a **winner** using: intent match → conversions/money page → more clicks → more backlinks (if known) → more internal links.
5. Decide the action for each loser.

## Decision rules

| Situation | Action |
|---|---|
| Loser is thin / old, same intent | Merge content into winner, 301 loser → winner |
| Loser has its own valuable sub-intent | Re-focus loser on that sub-intent; change its title/H1; link to winner |
| Both are strong but overlapping | Differentiate titles/H1s and add cross-links with clear anchors |
| Ranking URL swaps but both on page 1 | Often fine — monitor, don't force a change |
| Different intents | Not cannibalization — no action |

## Output format

```
## Cannibalization Report — <site>
| Query | URLs competing | Impr share | Same intent? | Winner | Action for others |
### Top 10 cases explained
### Internal linking changes
```

## Guardrails

- Never set up redirects or edit pages; recommend only.
- Mark merges/redirects as "needs user approval" — they are hard to undo.

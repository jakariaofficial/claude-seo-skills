---
name: query-breakdown-review
description: >
  Break a site's search queries into themes, intent types, brand vs non-brand,
  and question queries to show where demand comes from and where it is missing.
  Use when someone asks "what are people searching to find us?"
user-invocable: true
argument-hint: "[gsc query export]"
license: MIT
metadata:
  author: Mohammad Jakaria
  version: "1.0.0"
  category: search-and-demand
---

# Query Breakdown Review

Turn thousands of raw queries into a short picture of demand.

## Required inputs

| Input | Required? |
|---|---|
| GSC queries export (query, clicks, impressions, CTR, position), last 3–12 months | Yes |
| Brand name + common misspellings | Yes — ask the user |
| Product / service list | Optional — improves theme grouping |

## Workflow

1. **Clean.** Lowercase, trim, merge exact duplicates.
2. **Brand split.** Tag each query brand / non-brand.
3. **Intent tag.** Informational (how, what, why, guide), commercial (best, vs, review, cost), transactional (buy, near me, hire, price, quote), navigational (brand, login).
4. **Theme cluster.** Group queries by shared core term (e.g. "roof repair", "roof replacement cost"). Aim for 8–20 themes.
5. **Questions.** Pull every query starting with or containing who/what/when/where/why/how/can/does/is.
6. **Summarise** each theme: clicks, impressions, avg position, CTR.

## Decision rules

- Theme with high impressions but avg position > 15 → content gap; suggest a dedicated page or `page-one-gap`.
- Theme with good position (< 5) but CTR below 3% → title/snippet problem.
- Non-brand share of clicks < 30% → site depends on brand; flag it and suggest `brand-vs-nonbrand`.
- Many question queries in one theme → suggest an FAQ or guide (feed into `question-objection-mining`).

## Output format

```
## Query Breakdown — <site> — <date range>
- Brand vs non-brand clicks: X% / Y%
- Intent mix (table)
### Themes (table: theme | queries | clicks | impr | pos | CTR | note)
### Top 25 question queries
### What this means (3–5 bullet points)
```

## Guardrails

- Use only the exported queries; GSC hides some anonymised queries — mention that totals may not match.
- Classification is rule-based; flag ambiguous queries rather than forcing a label.

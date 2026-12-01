---
name: profit-by-page
description: >
  Rank organic landing pages by the revenue, leads, or profit they bring, not
  by traffic, and show which pages deserve SEO investment. Use when deciding
  which pages to improve first.
user-invocable: true
argument-hint: "[analytics landing page export] [gsc page export]"
license: MIT
metadata:
  author: Mohammad Jakaria
  version: "1.0.0"
  category: real-money-and-reports
---

# Which Pages Actually Make Money

## Required inputs

| Input | Required? |
|---|---|
| Analytics export filtered to organic search: landing page, sessions, conversions, revenue | Yes |
| GSC page export: clicks, impressions, position | Yes |
| Value per lead (if lead-gen) or average margin % (if e-commerce) | Yes — ask the user |
| CRM closed-revenue by landing page | Optional, best if available |

## Workflow

1. Join analytics and GSC on normalised URL (strip parameters, trailing slash, protocol).
2. Per page compute: organic sessions, conversions, conversion rate, revenue (or leads × lead value), profit (revenue × margin), value per session.
3. Sort by profit (or value).
4. Put each page in one quadrant using medians:
   - **Stars** — high traffic, high value → protect.
   - **Hidden gems** — low traffic, high value per session → grow traffic (feed into `striking-distance-planner`).
   - **Traffic traps** — high traffic, low value → add conversion paths, or deprioritise.
   - **Dead weight** — low traffic, low value → leave, merge, or prune (user decides).
5. Concentration: what % of organic profit comes from the top 10% of pages.

## Decision rules

- Hidden gems first: more traffic to a high-converting page is the cheapest win.
- Stars losing position (check GSC trend) → urgent refresh.
- Do not judge a page with < 100 sessions in the period on conversion rate alone.

## Output format

```
## Profit by Page — <site> — <period>
- Top 10% of pages = X% of organic value
| Page | Sessions | Conv | Conv rate | Value | Value/session | Quadrant |
### Hidden gems (grow these)
### Stars at risk
### Traffic traps (fix conversion)
### Assumptions (lead value, margin)
```

## Guardrails

- State every assumption (lead value, margin, attribution model).
- Never invent revenue; if missing, rank by conversions and say so.

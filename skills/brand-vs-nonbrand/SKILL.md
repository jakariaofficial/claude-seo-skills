---
name: brand-vs-nonbrand
description: >
  Separate branded from non-branded search traffic and conversions to show how
  much SEO growth is real versus people who already knew the brand. Use when
  reporting SEO results or when "SEO traffic is up" seems too good to be true.
user-invocable: true
argument-hint: "[gsc query export] [brand terms]"
license: MIT
metadata:
  author: Mohammad Jakaria
  version: "1.0.0"
  category: real-money-and-reports
---

# Is Brand Search Taking the Credit?

## Required inputs

| Input | Required? |
|---|---|
| GSC query export by month (12–16 months) | Yes |
| Brand terms: brand name, misspellings, product names, founder name, domain | Yes — confirm with user |
| Analytics/CRM organic conversions by landing page | Optional |

## Workflow

1. Build a brand regex from the terms (case-insensitive, include spaced and joined forms, e.g. `acme|ac me|acmeco|acme\.com`). Show it to the user.
2. Tag each query brand / non-brand.
3. Monthly series: clicks and impressions for each.
4. Report the share of total clicks that is brand.
5. Growth split: how much of the change vs last year came from brand vs non-brand.
6. If conversion data is given, approximate: landing pages mostly reached by brand queries (homepage, login, pricing) vs pages reached by non-brand queries.
7. Remember GSC hides anonymised queries — report the "unattributed" gap between query totals and page totals.

## Decision rules

- Brand share > 60% → SEO is mainly capturing existing demand; non-brand is the real SEO KPI.
- Total clicks up but non-brand flat/down → brand marketing (ads, PR, social) is driving the growth, not SEO.
- Non-brand growing faster than brand → SEO is creating new demand — highlight it.

## Output format

```
## Brand vs Non-Brand — <site> — <period>
- Brand share of clicks: X%
| Month | Brand clicks | Non-brand clicks | Non-brand share |
### Year-over-year change explained
### Recommended KPI to report from now on
### Brand regex used
```

## Guardrails

- Show the regex and anonymised-query gap so numbers can be checked.
- Conversion attribution is approximate — say so.

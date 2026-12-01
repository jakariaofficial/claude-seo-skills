---
name: weekly-seo-readout
description: >
  Produce a short weekly SEO report for a site or client: what changed, why,
  what was done, and what's next — in plain language a business owner can read
  in two minutes. Use every week or before a client update.
user-invocable: true
argument-hint: "[gsc export] [analytics export] [work log]"
license: MIT
metadata:
  author: Mohammad Jakaria
  version: "1.0.0"
  category: real-money-and-reports
---

# Weekly SEO Readout

## Required inputs

| Input | Required? |
|---|---|
| GSC performance, last 7 days vs previous 7 days (and same week last year if available) | Yes |
| GSC query + page export for the last 7 days | Yes |
| Organic conversions from analytics, same periods | Optional |
| Work done this week (list from the user) | Yes — ask |
| Anything notable: launches, outages, Google updates | Optional |

## Workflow

1. **Headline numbers.** Clicks, impressions, CTR, avg position, organic conversions — week over week and year over year.
2. **Movers.** Top 5 pages and top 5 queries by click gain and by click loss.
3. **Explain.** For each big mover, give the most likely reason using evidence (new page, ranking change, seasonality, update, CTR change). If unknown, say "unknown — monitoring".
4. **Work done.** Summarise the user's work log in outcome language.
5. **Next week.** 3 priorities, each tied to a finding.
6. **Alerts.** Any red flags: sudden indexing drop, manual action, big loss on a money page.

## Decision rules

- Week-over-week changes under ±5% are noise — don't explain them as wins or losses.
- Always compare year-over-year when the business is seasonal.
- If a money page lost > 20% clicks, put it at the top as an alert.
- Keep the whole report under ~300 words plus tables.

## Output format

```
# SEO Readout — week of <date>
**In one line:** ...
| Metric | This week | Last week | Change | Same week last year |
### What moved (and why)
### What we did
### Next week
### Alerts
```

## Guardrails

- Plain language, no jargon without a short explanation.
- Never round numbers in a misleading way or hide losses.
- Only report work the user listed.

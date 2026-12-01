---
name: update-or-you
description: >
  Decide whether a traffic drop was caused by a Google algorithm update or
  by something on the site (migration, technical bug, tracking change,
  seasonality, lost links). Use right after an unexplained traffic drop.
user-invocable: true
argument-hint: "[drop date] [gsc export]"
license: MIT
metadata:
  author: Mohammad Jakaria
  version: "1.0.0"
  category: crawl-and-indexing
---

# Was It a Google Update or You?

## Required inputs

| Input | Required? |
|---|---|
| GSC daily clicks/impressions export covering 60 days before and after the drop | Yes |
| GSC page-level comparison (before vs after) | Yes |
| Site change log: deploys, migrations, redesigns, plugin/theme updates, CMS changes, robots/sitemap edits | Yes — ask the user |
| Analytics sessions for the same period | Optional |

## Workflow

1. **Pin the date.** Find the first day of the drop in GSC (not analytics).
2. **Check GSC vs analytics.** If GSC is flat but analytics dropped → tracking problem, not SEO.
3. **Seasonality.** Same dip last year? → seasonal.
4. **Google updates.** Check Google's Search Status Dashboard (status.search.google.com) for confirmed updates within ±7 days. Look it up; don't rely on memory.
5. **Site changes.** Match the drop date with the user's change log.
6. **Shape of the loss.**
   - Site-wide, all page types → update or a site-wide technical issue.
   - Only one folder / template → technical or template change.
   - Only certain query types (e.g. "how to" informational) → update or AI Overviews.
   - Impressions steady, CTR dropped → SERP change (AI Overview, new features), not ranking loss.
7. **Technical spot check.** Run the `indexing-diagnosis` checks on 3 of the biggest losing URLs.

## Decision rules

- Drop starts within the rollout window of a confirmed update AND no site change in that window AND technical checks pass → **likely Google update**.
- Drop starts within 3 days of a site change AND losses concentrate where the change happened → **likely you**.
- Both happened → report both and rank them by evidence; don't pick one without evidence.
- Analytics-only drop → **tracking**.

## Output format

```
## Drop Diagnosis — drop started <date>
- Size: -X% clicks (28d vs previous 28d)
- Confirmed Google updates nearby: ...
- Site changes nearby: ...
- Where the loss is: ...
### Verdict: Google update / Site change / Tracking / Seasonal / Mixed (confidence: high/medium/low)
### Evidence
### What to do next
```

## Guardrails

- Cite the update source; never invent update names or dates.
- State confidence level honestly.

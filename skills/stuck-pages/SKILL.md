---
name: stuck-pages
description: >
  Explain why new pages stay in "Discovered - currently not indexed" or
  "Crawled - currently not indexed" for weeks, and give a plan to get them
  indexed. Use when a batch of new pages never gets into Google.
user-invocable: true
argument-hint: "[list of urls] [gsc indexing export]"
license: MIT
metadata:
  author: Mohammad Jakaria
  version: "1.0.0"
  category: crawl-and-indexing
---

# Why New Pages Never Get Indexed

These two GSC statuses are usually not technical bugs. They are Google saying "not worth it yet".

## Required inputs

| Input | Required? |
|---|---|
| List of stuck URLs with their GSC status | Yes |
| When they were published | Yes |
| Total pages on the site and how many are indexed | Yes |
| Crawl stats (GSC → Settings → Crawl stats) | Optional |

## Workflow

1. Run the basic checks from `indexing-diagnosis` on a sample of 5 URLs to rule out blockers.
2. **Pattern check.** Are stuck pages a template (location pages, tag pages, product variants, programmatic pages, AI-written posts)?
3. **Uniqueness.** Compare 3 stuck pages with each other. Estimate how much of the text is shared boilerplate.
4. **Value.** Does each page answer something not already answered on another page of the site?
5. **Links.** How many internal links point to each? From where (footer only, or in-content)?
6. **Site-wide ratio.** Indexed pages ÷ total pages. A low ratio means Google is rationing.
7. **Server.** If crawl stats are provided, check response time and host errors.

## Decision rules

| Pattern | Likely cause | Fix |
|---|---|---|
| "Discovered", few inlinks | Low crawl priority | Link from strong, indexed pages; keep sitemap clean |
| "Discovered", slow server (> 1s avg response) | Crawl capacity | Improve server/hosting |
| "Crawled", mostly boilerplate | Low uniqueness | Add unique, useful content or merge pages |
| "Crawled", topic already covered elsewhere on site | Duplication | Consolidate into one stronger page |
| Large % of site stuck | Site-wide quality signal | Prune or improve weak pages before publishing more |

- Do not recommend repeated "Request indexing" clicks as a fix.

## Output format

```
## Stuck Pages Report — <site>
- Stuck URLs: N (Discovered: x / Crawled: y)
- Indexed ratio: ...
### Pattern found
### Root cause (most likely → less likely)
### Action plan (week 1 / weeks 2–4)
### Pages to merge or drop (suggested — user decides)
```

## Guardrails

- Read-only. Suggestions only.
- Be honest when the cause is content quality.

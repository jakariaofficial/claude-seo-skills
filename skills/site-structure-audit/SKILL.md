---
name: site-structure-audit
description: >
  Audit a website's structure: click depth, internal linking, orphan pages,
  URL hierarchy, navigation, and sitemap alignment. Use when a site has many
  pages that are hard to find or when important pages get little traffic.
user-invocable: true
argument-hint: "[url or crawl export]"
license: MIT
metadata:
  author: Mohammad Jakaria
  version: "1.0.0"
  category: search-and-demand
---

# Site Structure Audit

Find out whether the pages that matter most are easy for users and crawlers to reach.

## Required inputs

| Input | Required? |
|---|---|
| Crawl export (Screaming Frog, Sitebulb, or similar) with URL, status, depth, inlinks | Yes (or the homepage URL so you can fetch a sample) |
| XML sitemap URL | Yes |
| List of "money pages" (pages that earn revenue or leads) | Yes — ask the user |
| GSC page-level performance export | Optional |

## Workflow

1. **Depth map.** Group indexable 200-status URLs by click depth from the homepage (0, 1, 2, 3, 4+).
2. **Money page check.** For each money page record depth, internal inlinks count, and whether it is in the main navigation.
3. **Orphans.** Compare sitemap URLs with crawled URLs. URLs in the sitemap but with zero internal inlinks are orphans.
4. **Sitemap hygiene.** Flag sitemap URLs that are non-200, noindex, redirected, or canonicalised elsewhere.
5. **URL hierarchy.** Check folder structure is logical (`/services/roof-repair/` not `/p?id=123`) and consistent.
6. **Hubs.** Identify category / hub pages and whether they link down to their children and children link back up.

## Decision rules

- Money page at depth ≥ 4 → **High priority**: link it from a depth-1 or depth-2 page.
- Money page with fewer internal inlinks than the site median → **High priority**.
- Orphan page that has GSC impressions → **Medium**: add contextual internal links.
- Orphan page with no impressions and thin content → recommend consolidating or removing from the sitemap (user decides).
- > 10% of sitemap URLs are not clean 200 indexable → **High**: sitemap clean-up.

## Output format

```
## Site Structure Audit — <site>
### Depth distribution (table)
### Money pages (table: URL | depth | inlinks | in nav? | action)
### Orphan pages (top 20)
### Sitemap issues
### Prioritised fix list (High / Medium / Low)
```

## Guardrails

- Read-only. Suggest link placements; never edit pages or navigation.
- Do not crawl aggressively — if fetching pages yourself, keep it to a small sample and respect robots.txt.
- Do not invent inlink counts; say which numbers came from which export.

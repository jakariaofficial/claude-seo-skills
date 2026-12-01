---
name: indexing-diagnosis
description: >
  Diagnose why a specific page or group of pages is not indexed by Google,
  checking robots.txt, meta robots, canonicals, status codes, redirects,
  sitemaps, rendering, and GSC indexing reasons. Use when a page is missing
  from Google.
user-invocable: true
argument-hint: "[url(s)]"
license: MIT
metadata:
  author: Mohammad Jakaria
  version: "1.0.0"
  category: crawl-and-indexing
---

# Indexing Diagnosis

Walk the indexing checklist in order and stop at the first blocker.

## Required inputs

| Input | Required? |
|---|---|
| URL(s) to check | Yes |
| GSC URL Inspection result (screenshot or text) for each URL | Strongly recommended |
| GSC Page indexing report reason for the URL | Optional |

## Workflow (in this order)

1. **Status code.** Fetch the URL. Must be 200. Note redirects (chain length, final URL).
2. **robots.txt.** Fetch `/robots.txt`; check whether the path is disallowed for Googlebot.
3. **Meta robots / X-Robots-Tag.** Look for `noindex` in HTML head and HTTP headers.
4. **Canonical.** Does `rel=canonical` point to itself? If not, to where?
5. **Sitemap.** Is the URL in the XML sitemap? Is the sitemap URL listed in robots.txt?
6. **Rendering.** Is the main content in the raw HTML, or only after JavaScript? Compare raw HTML text with what a user sees.
7. **Content quality.** Is the page thin, duplicate, or near-identical to another page?
8. **Discovery.** Does any indexed page link to it internally?
9. **GSC reason.** Map the reported reason to the findings above.

## Decision rules

| Finding | Verdict |
|---|---|
| Non-200 or redirect | Fix status first |
| Disallowed in robots.txt | Blocker — Google can't crawl it |
| `noindex` present | Blocker — remove if the page should rank (user decides) |
| Canonical points elsewhere | Google will likely index the other URL |
| Content only via JS + GSC shows empty render | Rendering problem |
| All technical checks pass + "Crawled - currently not indexed" | Quality/value problem → use `stuck-pages` |
| All checks pass + "Discovered - currently not indexed" | Crawl priority problem → internal links + sitemap |

## Output format

```
## Indexing Diagnosis — <url>
| Check | Result | Pass/Fail |
### Verdict: <the first blocker found>
### Fix steps
### What to do after fixing (request indexing in GSC, monitor 1–2 weeks)
```

## Guardrails

- Read-only. Never edit robots.txt, meta tags, or submit to Google — tell the user how to.
- Respect robots.txt when fetching.

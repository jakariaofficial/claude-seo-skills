---
name: ai-crawler-access
description: >
  Audit whether AI search engines and assistants can crawl and understand the
  site: robots.txt rules for AI user agents, CDN/firewall blocking, llms.txt,
  server-rendered content, and structured data (schema). Use when a brand is
  missing from ChatGPT, Perplexity, Gemini, or Google AI Overviews.
user-invocable: true
argument-hint: "[domain]"
license: MIT
metadata:
  author: Mohammad Jakaria
  version: "1.0.0"
  category: ai-visibility
---

# Schema and AI Crawler Access Audit

## Required inputs

| Input | Required? |
|---|---|
| Domain | Yes |
| 3–5 key URLs (homepage, main service/product, about, a top article) | Yes |
| Server/CDN logs filtered for AI bots | Optional |
| CDN/WAF in use (Cloudflare, etc.) and its bot settings | Optional — ask |

## Workflow

1. **robots.txt.** Fetch it. Report rules for these user agents (check the vendors' docs for the current names): `GPTBot`, `OAI-SearchBot`, `ChatGPT-User`, `ClaudeBot`, `Claude-SearchBot`, `Claude-User`, `PerplexityBot`, `Perplexity-User`, `Google-Extended`, `Googlebot`, `Bingbot`, `Applebot-Extended`, `CCBot`.
   Separate **training** bots from **search/retrieval** bots — blocking training is a business choice; blocking search bots removes you from AI answers.
2. **CDN / firewall.** Ask whether "block AI bots" or bot-fight settings are on. If logs are given, check for 403/429 to AI agents.
3. **llms.txt.** Check `/llms.txt`. Report present/absent (it is optional and not a ranking factor; note it as nice-to-have).
4. **Rendering.** Confirm main content is in raw HTML. Many AI crawlers do not run JavaScript.
5. **Schema.** Extract JSON-LD from each key URL. Check for `Organization` (with `sameAs`, logo, contact), `WebSite`, `LocalBusiness` where relevant, `Product`/`Service`, `Article` with `author`, `FAQPage`, `BreadcrumbList`. Validate required fields.
6. **Entity clarity.** Is the brand name, what it does, where, and for whom stated plainly on the homepage and About page?

## Decision rules

- Search/retrieval bot blocked by robots.txt or CDN → **Critical**.
- Main content only after JS → **High**.
- No `Organization` schema with `sameAs` → **Medium**.
- Schema with errors or values that don't match visible content → **Medium** (fix, don't add more).
- Training bots blocked but search bots allowed → **OK**, a deliberate choice; just report it.

## Output format

```
## AI Crawler & Schema Audit — <domain>
### Bot access (table: bot | purpose | robots.txt | CDN | status)
### Rendering check
### Schema found per URL (table)
### Fix list (Critical / High / Medium)
### Suggested robots.txt lines (for the user to apply)
```

## Guardrails

- Never change robots.txt, CDN, or schema — provide copy-paste suggestions only.
- Verify current bot names against vendor documentation; they change.

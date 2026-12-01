---
name: ai-traffic-value
description: >
  Measure traffic from AI assistants (ChatGPT, Perplexity, Gemini, Claude,
  Copilot) in analytics and compare its engagement and conversion rate with
  organic search. Use to decide how much to invest in AI SEO.
user-invocable: true
argument-hint: "[ga4 export]"
license: MIT
metadata:
  author: Mohammad Jakaria
  version: "1.0.0"
  category: real-money-and-reports
---

# Does AI Traffic Actually Convert?

## Required inputs

| Input | Required? |
|---|---|
| GA4 (or other analytics) export: session source / referrer, landing page, sessions, engaged sessions, conversions/key events, revenue | Yes |
| Date range (at least 3 months) | Yes |
| What counts as a conversion | Yes — confirm with user |

## Workflow

1. **Identify AI referrers.** Match source/referrer against known AI domains, e.g. `chatgpt.com`, `chat.openai.com`, `perplexity.ai`, `gemini.google.com`, `claude.ai`, `copilot.microsoft.com`, `bing.com/chat`, `you.com`, `meta.ai`. Show the regex. Note that Google AI Overviews / AI Mode clicks usually appear as normal Google organic and cannot be separated.
2. Build a comparison table: AI vs Organic search vs Direct vs All.
3. Metrics: sessions, engagement rate, conversion rate, revenue per session.
4. Top landing pages for AI traffic — what content gets AI clicks.
5. Trend by month.
6. Note "dark" AI traffic: some AI app clicks arrive with no referrer and land in Direct.

## Decision rules

- AI sessions < 0.5% of total → too small to judge conversion rate; report volume trend only.
- Needs ≥ 30 conversions in a segment before calling a conversion-rate difference meaningful.
- AI conversion rate ≥ organic → good case to invest in AI visibility skills.
- AI traffic lands mostly on blog posts with low conversion → add clear next steps on those pages.

## Output format

```
## AI Traffic Value — <site> — <period>
| Channel | Sessions | Engagement | Conv. rate | Revenue/session |
| AI source | Sessions | Conversions |
### Top AI landing pages
### Verdict (with confidence and sample-size note)
### Referrer regex used
```

## Guardrails

- Never invent conversion numbers. Say when the sample is too small.
- Read-only access to analytics; no configuration changes.

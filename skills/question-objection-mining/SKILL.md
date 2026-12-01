---
name: question-objection-mining
description: >
  Collect the real questions and objections buyers have — from Search Console,
  People Also Ask, reviews, sales notes, and forums — and map each to the page
  that should answer it. Use to plan FAQs, guides, and sales-page copy.
user-invocable: true
argument-hint: "[topic or service] [sources]"
license: MIT
metadata:
  author: Mohammad Jakaria
  version: "1.0.0"
  category: content-and-intent
---

# Question and Objection Mining

People don't buy until their questions and doubts are answered. Find them and answer them on the right page.

## Required inputs (use whatever the user can give — at least two)

| Source | What it gives |
|---|---|
| GSC question queries | What people already search to find you |
| People Also Ask (pasted or from a tool) | What Google thinks follows the main query |
| Customer reviews (yours and competitors') | Real worries and praise in customer language |
| Sales call / chat / email notes | Objections right before buying |
| Reddit / Quora / forum threads (pasted) | Unfiltered questions |

## Workflow

1. Extract every question and every doubt statement ("too expensive", "will it work for…", "how long…").
2. Normalise wording and merge duplicates; keep one example in the customer's own words.
3. Tag each: **question** (needs information) or **objection** (needs reassurance/proof).
4. Tag each with a buying stage: awareness, consideration, decision.
5. Count how many sources mention it (frequency = priority).
6. Map to a page: existing page URL, or "new page needed".

## Decision rules

- Decision-stage objections (price, trust, guarantee, timeline) → answer on the money page itself, not a blog post.
- Awareness questions with search demand → blog/guide.
- Question appears in ≥ 3 sources → high priority.
- Objection with no proof available (no reviews, no case study) → flag that the business must supply proof; do not invent it.

## Output format

```
## Questions & Objections — <topic>
| # | Question / objection (customer words) | Type | Stage | Sources | Page to answer it | Priority |
### Suggested FAQ block for <money page> (5–8 Q&As, answers kept short)
### New content ideas
```

## Guardrails

- Never fabricate reviews, quotes, stats, or testimonials.
- Draft answers only from facts the user provided; mark unknowns as [NEEDS FACT].

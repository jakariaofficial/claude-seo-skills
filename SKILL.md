---
name: prompt-mentions
description: >
  Test which buyer-style prompts in AI assistants (ChatGPT, Claude, Gemini,
  Perplexity, Google AI Overviews) mention the brand, and which mention
  competitors instead. Use to measure AI share of voice.
user-invocable: true
argument-hint: "[brand] [category] [competitors]"
license: MIT
metadata:
  author: Mohammad Jakaria
  version: "1.0.0"
  category: ai-visibility
---

# Which Prompts Actually Name You

## Required inputs

| Input | Required? |
|---|---|
| Brand name and website | Yes |
| Category / service and location (if local) | Yes |
| 3–5 competitors | Yes |
| AI answers to test | Yes — pasted by the user, or gathered from a connected AI-visibility tool |

Claude cannot reliably query other AI assistants on its own. If no tool is connected, generate the prompt list and ask the user to run it and paste the answers.

## Workflow

1. **Build a prompt set** (20–40 prompts) across stages:
   - Discovery: "best <category> in <city>", "top <category> tools for <use case>"
   - Comparison: "<brand> vs <competitor>", "alternatives to <competitor>"
   - Problem: "how do I fix <problem the product solves>"
   - Brand: "is <brand> good?", "<brand> reviews", "<brand> pricing"
2. Collect answers (user-pasted or tool).
3. For each answer record: brand mentioned? position in list? sentiment? linked/cited? which competitors mentioned? which sources cited?
4. Compute **mention rate** = prompts mentioning brand ÷ total, per engine and per stage.

## Decision rules

- Brand missing from discovery prompts but present in brand prompts → awareness gap; work on `citation-gaps`.
- Competitor mentioned in > 50% of prompts where brand is absent → that competitor is the benchmark.
- Brand mentioned with wrong facts → run `brand-accuracy`.
- AI answers vary run to run — mark results from a single run as indicative only.

## Output format

```
## AI Prompt Mentions — <brand> — <date>
- Overall mention rate: X% (n prompts)
| Engine | Mention rate | Avg position | Top competitor |
| Stage | Mention rate |
### Prompts where competitors appear but you don't (list)
### Sources AI cited most
### Next steps
```

## Guardrails

- Never fabricate AI answers. Only analyse answers actually collected, with the date.
- Note the engine, mode (search on/off), and location of each test.

# 20 Claude Skills for SEO & AI SEO

Free, open-source [Claude Skills](https://docs.claude.com/en/docs/agents-and-tools/agent-skills/overview). Each skill does **one specific SEO task** and comes with clear workflows, required inputs, and decision rules.

> **They read your site. They never publish, rewrite, or change robots.txt.**
> Every skill analyses and reports only. Every skill uses only the data you give it and never makes up missing numbers.

---

## The 20 skills

### 🔵 Search and demand
| Skill | What it does |
|---|---|
| [Search Console Health Check](skills/search-console-health-check/SKILL.md) | Green/Amber/Red health report from your GSC data |
| [Site Structure Audit](skills/site-structure-audit/SKILL.md) | Click depth, orphan pages, internal links, sitemap hygiene |
| [Striking Distance Planner](skills/striking-distance-planner/SKILL.md) | Keywords in positions 8–20 + exact changes to push them up |
| [Query Breakdown Review](skills/query-breakdown-review/SKILL.md) | Groups your queries by theme, intent, brand, and questions |

### 🟣 Content and intent
| Skill | What it does |
|---|---|
| [Content Decay Review](skills/content-decay-review/SKILL.md) | Finds declining pages and decides refresh / merge / leave |
| [Search Intent Extraction](skills/search-intent-extraction/SKILL.md) | Reads page one to tell you the format and topics Google wants |
| [Question and Objection Mining](skills/question-objection-mining/SKILL.md) | Real buyer questions and doubts mapped to the page that should answer them |
| [What Page One Has That You Don't](skills/page-one-gap/SKILL.md) | Side-by-side gap list vs the pages that outrank you |

### 🟠 Crawl and indexing
| Skill | What it does |
|---|---|
| [Indexing Diagnosis](skills/indexing-diagnosis/SKILL.md) | Step-by-step check of why a URL isn't in Google |
| [Why New Pages Never Get Indexed](skills/stuck-pages/SKILL.md) | "Discovered / Crawled – currently not indexed" explained and fixed |
| [Pages Fighting Each Other](skills/cannibalization/SKILL.md) | Keyword cannibalization: pick a winner, fix the rest |
| [Was It a Google Update or You?](skills/update-or-you/SKILL.md) | Traffic drop diagnosis: update, site change, tracking, or season |

### 🟡 AI visibility
| Skill | What it does |
|---|---|
| [Schema and AI Crawler Access Audit](skills/ai-crawler-access/SKILL.md) | Can GPTBot, ClaudeBot, PerplexityBot etc. reach and understand your site? |
| [Which Prompts Actually Name You](skills/prompt-mentions/SKILL.md) | Your share of voice in ChatGPT, Claude, Gemini, Perplexity answers |
| [What ChatGPT Gets Wrong About You](skills/brand-accuracy/SKILL.md) | Fact-checks AI answers about your brand and traces each error |
| [Where Competitors Get Cited Instead](skills/citation-gaps/SKILL.md) | Pages AI cites for competitors but not you, with a plan to get in |

### ⚫ Real money and reports
| Skill | What it does |
|---|---|
| [Is Brand Search Taking the Credit?](skills/brand-vs-nonbrand/SKILL.md) | Separates brand from non-brand growth |
| [Does AI Traffic Actually Convert?](skills/ai-traffic-value/SKILL.md) | AI referral traffic vs organic, by conversion and revenue |
| [Which Pages Actually Make Money](skills/profit-by-page/SKILL.md) | Ranks pages by profit, not traffic |
| [Weekly SEO Readout](skills/weekly-seo-readout/SKILL.md) | A two-minute weekly report for owners and clients |

---

## How to install

### Option 1: Claude.ai (web / desktop app)
1. Download this repo: **Code → Download ZIP**, then unzip it.
2. Zip a single skill folder on its own (for example `skills/striking-distance-planner/`).
3. In Claude, go to **Settings → Capabilities → Skills → Upload skill** and upload that zip.
4. Repeat for each skill you want.

### Option 2: Claude Code
```bash
git clone https://github.com/jakariaofficial/claude-seo-skills.git
mkdir -p ~/.claude/skills
cp -r claude-seo-skills/skills/* ~/.claude/skills/
```
Or run `./install.sh`. Restart Claude Code. You can then type `/striking-distance-planner`, or just ask, for example "find my striking distance keywords", and Claude picks the right skill.

### Option 3: A single project only
Copy the folders into `.claude/skills/` inside your project.

---

## How to use

1. Export the data the skill asks for (most need a Google Search Console export; some need GA4).
2. Upload the files to Claude and name the skill, or describe the task.
3. If something required is missing, the skill asks for it instead of guessing.

**Example prompts**
- "Run a Search Console health check on these exports."
- "Which of my pages are cannibalising each other?"
- "Did the drop on 12 March come from a Google update or from our redesign?"
- "Check whether AI crawlers can access example.com."

---

## Principles every skill follows
- **Read-only:** no publishing, no edits, no robots.txt changes, no submissions.
- **No invented data:** missing inputs are asked for or marked "not provided".
- **Decision rules:** every recommendation comes from a stated rule, so you can check the reasoning.
- **Prioritised output:** fixes are ranked so you know what to do first.

## Contributing
Issues and pull requests are welcome. Ideas for new skills? Open an issue.

## License
MIT. Free to use, change, and share.

---
Made by **Mohammad Jakaria**. If this helps you, give the repo a ⭐ and share it.

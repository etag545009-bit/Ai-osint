# Setup Guide — ai-osint (Unknown Skill)

A complete OSINT intelligence skill for autonomous AI agents, synthesized from four frameworks and ready to install.

---

## What's inside

| Folder | Contents |
|---|---|
| `SKILL.md` | Main skill entry — 4 modes, intelligence cycle, tool index |
| `system-prompt.md` | Agent operating brain (identity, rules, anti-hallucination) |
| `skills/` | 28 workflow + technique skills |
| `knowledge/` | Methodologies, domains, techniques, 9 pivot playbooks |
| `references/` | Mode references: DD, monitoring, remediation, modules, sources |
| `templates/` | Reports, investigation plans, evidence log, graphs |
| `tools/` | Free / paid / CLI / MCP tool registries + MCP server |
| `ethics/` | Legal frameworks, jurisdiction rules, code of conduct, OPSEC |
| `case-studies/` | MH17, Colonial Pipeline, Stuxnet, Ukraine grid, Reddit attribution |
| `integrations/` | Claude Code, Cursor, OpenCode, Ollama, AutoClaw, generic |
| `examples/` | Domain / email / username walkthroughs |
| `scripts/` | Diagnostics, search escalation, API wrappers, validation |
| `tests/` | MCP server tests + prompt tests |
| `docs/REPO-ANALYSIS.md` | Deep research on the four source repositories |

---

## Prerequisites

- **Bash** (Git Bash on Windows, WSL, macOS, or Linux)
- **python3** (for JSON building and the MCP client)
- **curl** (for HTTP calls)
- **node** (optional — for `run_actor.js`, `tools/mcp-server.js`, tests)

No API keys are required to start. Keys are optional and read only from environment variables:

| Variable | Service | Purpose |
|---|---|---|
| `PERPLEXITY_API_KEY` | Perplexity | Quick answers + deep research |
| `EXA_API_KEY` | Exa AI | Semantic search, company/people research |
| `TAVILY_API_KEY` | Tavily | Agent-optimized search + extract |
| `APIFY_API_TOKEN` | Apify | LinkedIn / Instagram scraping actors |
| `JINA_API_KEY` | Jina AI | URL reader, search, deep search |
| `PARALLEL_API_KEY` | Parallel AI | AI-powered search + extract |
| `BRIGHTDATA_MCP_URL` | Bright Data | MCP scraping / search |

Set keys as environment variables — never hardcode them.

---

## Install

### Option A — Claude Code (recommended)

```bash
# Linux / macOS / Git Bash
./install.sh --target ~/.claude/skills

# PowerShell (Windows)
.\install.ps1 -Target "$env:USERPROFILE\.claude\skills"
```

This copies the skill into `~/.claude/skills/unknown-skill`. Restart Claude Code afterwards.

### Option B — Cursor

```bash
./install.sh --target .cursor/skills
```

This installs into your project's `.cursor/skills/unknown-skill`.

### Option C — Link instead of copy (stays in sync with updates)

```bash
./install.sh --link --target ~/.claude/skills
```

### Option D — Manual copy

Copy the entire `osint-agent-skills` folder into whatever directory your agent reads skills from (e.g. `~/.claude/skills/unknown-skill` or `.cursor/skills/unknown-skill`).

---

## Verify the install

```bash
bash scripts/diagnose.sh
```

This checks which API keys and tools are available and reports what's missing. The skill degrades gracefully — anything missing is noted, not silently skipped.

Then ask your agent:

> "Investigate example.com using unknown-skill methodology, passive only."

Or for a self-audit:

> "Run a privacy self-audit — Mode 1, quick path, HTML output."

---

## The four modes

| Mode | When to use |
|---|---|
| **1 — Self-audit** | Subject is you; find your own public footprint |
| **2 — Monitoring** | Recurring diff of an approved baseline |
| **3 — Journalism** | Public figure, organization, claim, issue |
| **4 — Due diligence** | Decision about a company, vendor, counterparty, hire |

State the mode when you begin: *"Run a Mode 4 due-diligence on Acme Corp."*

---

## Budget discipline

- ≤$0.50 per subject: spend without asking
- >$0.50: ask before proceeding
- Track cumulative spend per research session

---

## Rules that are not negotiable

1. Never fabricate anything — no identifiers, no tool output, no dates.
2. Cite or retract — no factual sentence without a source.
3. Two independent sources for "Confirmed" — independence means different collection, not different websites.
4. Aggregators are leads, never facts.
5. No interaction with the subject's systems — no logins, probing, reset endpoints, contact.
6. Never state "no criminal record" unless specific registries were swept or logged as not-run.
7. Redact third parties — family, minors, bystanders.
8. Limitations section is mandatory on every report.
9. Attribution requires ACH + Key Assumptions Check + Devil's Advocacy in the evidence log first.

---

## License

MIT for the synthesis. Material originating in `carlosceja27/osint-agent` remains Apache-2.0. Upstream license texts are included in this repo for attribution. See `LICENSE` and `NOTICE`.

---

## Disclaimer

For lawful, authorized, defensive work only: threat intelligence, fraud investigation, due diligence, journalism, missing-persons research, penetration-test reconnaissance, and personal digital self-defense. Provided "as is", no warranty. What you do with it is on you.

---

## Quick command reference

```bash
# Check what tooling you have
bash scripts/diagnose.sh

# Parallel seed sweep across all configured search engines
bash scripts/first-volley.sh "Full Name" "context"

# Dedupe and merge results
bash scripts/merge-volley.sh /tmp/osint-$(date +%s)

# Run any Apify actor
bash scripts/apify.sh run <actor_id> '{"key":"value"}'

# Scrape a URL via Bright Data (requires BRIGHTDATA_MCP_URL)
bash scripts/brightdata.sh scrape https://example.com

# Validate the tooling
bash scripts/validate.sh
```

---

## Pushing to GitHub

```bash
# From the skill root
git init
git add .
git commit -m "feat: initial release of ai-osint unified OSINT skill"

# Create a repo on GitHub named "ai-osint" (public), then:
git remote add origin https://github.com/YOUR-USERNAME/ai-osint.git
git branch -M main
git push -u origin main
```

Do not commit API keys or tokens. Environment variables only.
# Unknown Skill — Unified OSINT Intelligence Platform

**One skill. Four frameworks. A complete open-source intelligence capability for autonomous AI agents
and disciplined human analysts.**

Synthesized from four of the strongest publicly available OSINT agent repositories, reconciled into a
single system with one methodology, one confidence scale, one evidence schema, and one reporting
standard — plus explicit rulings on the six places where those frameworks contradicted each other.

---

## What this actually is

Not a prompt. Not a scraper. Not a SaaS. It is a **router, a knowledge base, a tool registry, and a
runtime**, arranged so an agent can:

1. Refuse a request it should refuse, in one line, without negotiating.
2. Turn a vague ask into an answerable, falsifiable intelligence question.
3. Pick the right workflow from whatever selector the user happens to be holding.
4. Collect passively-first, from free sources before paid ones, logging every request with a hash.
5. Pivot along documented chains that carry a source on every edge.
6. Test its own conclusion against at least three competing hypotheses before asserting anything.
7. Write a product where every sentence is an observation, an inference, or an assessment — and the
   reader can tell which.

---

## Source repositories

| Repo | License | What was taken |
|---|---|---|
| [`UseOSINT/Skills`](https://github.com/UseOSINT/Skills) | MIT | All 28 workflow/technique skills, ordering logic, "Done when" acceptance gates, estimative language ladder |
| [`smixs/osint-skill`](https://github.com/smixs/osint-skill) | MIT | 4-level research escalation, swarm mode, depth scoring (demoted to triage aid), 15 scripts |
| [`carlosceja27/osint-agent`](https://github.com/carlosceja27/osint-agent) | Apache-2.0 | 4-mode router, 17 modules, due-diligence toolkit, negative-confidence gate, LLM operating rules, 2 HTML templates |
| [`frangelbarrera/osint-agent-skills`](https://github.com/frangelbarrera/osint-agent-skills) | MIT | System prompt base, 9 pivot playbooks, 7 methodologies, 13 domains, 11 techniques, tool registries, MCP server, SATs, tests |

Full analysis, including each repo's weaknesses: [`docs/REPO-ANALYSIS.md`](docs/REPO-ANALYSIS.md).

---

## Install

### Claude Code
```bash
cp -r "D:\osint-agent-skills" ~/.claude/skills/unknown-skill
```

### Cursor
```bash
cp -r "D:\osint-agent-skills" .cursor/skills/unknown-skill
```

### Any other SKILL.md-compatible agent
Point the agent at `SKILL.md`, or copy the folder into whatever directory the agent reads skills from.

### Windows one-liner
```powershell
.\install.ps1 -Target "$env:USERPROFILE\.claude\skills"
```

### Linux / macOS
```bash
./install.sh --target ~/.claude/skills
```

Restart the agent afterwards.

---

## First run

```bash
# 1. Check what tooling you actually have
bash scripts/diagnose.sh

# 2. Set whatever keys you have (all optional — the skill degrades, and says so)
export PERPLEXITY_API_KEY="pplx-..."
export EXA_API_KEY="exa-..."
export TAVILY_API_KEY="tvly-..."
export APIFY_API_TOKEN="apify_api_..."
export JINA_API_KEY="jina_..."
export PARALLEL_API_KEY="..."
export BRIGHTDATA_MCP_URL="https://mcp.brightdata.com/..."
```

Then ask the agent something with a decision behind it:

> "Investigate example.com and tell me whether it shares infrastructure with the phishing domain,
> using unknown-skill methodology. Passive only."

or, for a self-audit:

> "Run a privacy self-audit on me — Mode 1, quick path, HTML output."

---

## The four modes

| Mode | When | Deliverable |
|---|---|---|
| **1 — Self-audit** | Subject is the user | HTML exposure report + remediation tracker |
| **2 — Monitoring** | Recurring diff of an approved baseline | Change report against baseline |
| **3 — Journalism** | Public figure, organization, claim, issue | Sourced narrative with harm minimization |
| **4 — Due diligence** | Decision about a company, vendor, counterparty, hire | Defensible DD report (legal-document standard) |

Mode 4 is the strictest: every adverse statement is attributed with procedural posture and
disposition, sanctions/PEP lists are enumerated with each logged checked-or-not-run, and FCRA
flag-and-defer plus counsel referral apply where law is implicated.

---

## The 28 workflows

**Run by name (10):** `investigate-anything` (router) · `find-anyone` · `x-ray-a-company` ·
`recon-a-domain-passively` · `hunt-a-handle` · `what-an-email-reveals` · `whose-number-is-this` ·
`where-was-this-taken` · `pattern-of-life-from-socials` · `write-the-intel-brief`

**Pulled in automatically (18):** reverse image search, metadata, WHOIS/RDAP, subdomain discovery,
archives, dorks, git history, pixel geolocation, OPSEC/persona, breach exposure, crypto tracing,
plane/ship tracking, exposed servers, leak triage, photo authenticity, data brokers, beneficial
ownership, network graphing.

---

## Rules that are not negotiable

- **Never fabricate anything** — no identifiers, no tool output, no dates. Empty means empty.
- **Cite or retract** — a factual sentence without a source does not ship.
- **Two independent sources for Confirmed** — independent means different collection, not different
  websites.
- **Aggregators are leads** — people-search sites are never the basis of a finding.
- **No interaction with the subject's systems** — no logins, no probing, no reset-endpoint
  enumeration, no contact.
- **No "no criminal record"** unless the specific registries were swept or explicitly logged as
  not-run.
- **Redact third parties** — family, minors, bystanders.
- **Limitations section is mandatory** — always, even on a high-confidence report.
- **Attribution requires ACH + Key Assumptions Check + Devil's Advocacy** in the evidence log first.

The one-line version: *if your goal is to hurt a specific person, this is not for you.*

---

## What this skill adds that none of the four sources had

1. **Conflict resolution.** The four frameworks contradict each other in six places (reset-endpoint
   enumeration, internal intel mining, psychoprofiling, paid scraping, confidence vocabulary, report
   structure). All six are ruled on explicitly, with reasoning.
2. **A unified evidence schema.** One superset evidence log that covers all four modes, with a
   field-origin column so you can see which framework a field came from.
3. **SAT enforcement.** The ACH matrix, Key Assumptions Check, and Devil's Advocacy must be present in
   the evidence log *by ID* before a report ships — previously mandated but unchecked.
4. **A degradation honesty contract.** A missing API key or exhausted free tier must be stated in
   Limitations, never silently absorbed.
5. **A negative-findings registry.** Reusable record of what was checked and came back empty, so the
   next analyst does not repeat the work.
6. **OPSEC self-attestation.** Each session records whether the OPSEC rules were actually followed.

---

## Layout

```
osint-agent-skills/
├── SKILL.md                    ← main entry point
├── system-prompt.md            ← agent operating brain
├── README.md                   ← this file
├── docs/REPO-ANALYSIS.md       ← deep research on the four sources
├── skills/                     ← 28 workflow + technique skills
├── knowledge/                  ← methodologies, domains, techniques, pivot playbooks
├── references/                 ← modes: DD, monitoring, remediation, modules, sources, templates
├── templates/                  ← reports, plans, evidence, graphs
├── tools/                      ← free / paid / CLI / MCP registries + MCP server
├── ethics/                     ← legal frameworks, jurisdiction, conduct, privacy, anti-hallucination, OPSEC
├── case-studies/               ← MH17, Colonial Pipeline, Stuxnet, Ukraine grid, Reddit attribution
├── integrations/               ← Claude Code, Cursor, OpenCode, Ollama, AutoClaw, generic
├── examples/                   ← domain / email / username walkthroughs
├── scripts/                    ← diagnostics, parallel search, API wrappers, validation
└── tests/                      ← MCP server tests + prompt test suite
```

---

## Caveats you should read before trusting this

- **The scripts carry a known shell-injection risk.** `smixs`' wrappers interpolate user input into
  JSON without escaping. See [`scripts/README.md`](scripts/README.md). Do not pass untrusted input.
- **Tool registries rot.** Endpoints, rate limits, and actor IDs change. Run
  `scripts/check-stale-tools.sh` and verify against provider docs before relying on a limit.
- **Psychoprofiling is an indicator, not a diagnosis.** MBTI/Big Five output here is labelled as
  communication-style indicators with cited samples. Zodiac inference was removed entirely.
- **This is not legal advice.** Jurisdiction handling is documented, not adjudicated. Where law is
  implicated, the DD mode refers you to counsel.
- **No claim is made that the techniques work.** The synthesis is a static analysis of four codebases.
  Efficacy requires execution and independent verification.

---

## License

MIT for the synthesis and for material originating in MIT-licensed sources.
Material originating in `carlosceja27/osint-agent` is Apache-2.0 — see [`LICENSE`](LICENSE) and
[`NOTICE`](NOTICE) for the boundary.

---

## Disclaimer

For lawful, authorized, defensive work only: threat intelligence, fraud investigation, due diligence,
journalism, missing-persons research, penetration-test reconnaissance, and personal digital
self-defense.

Provided "as is", no warranty. What you do with it is on you.
---
name: unknown-skill
description: >
  Unified OSINT Intelligence Platform — synthesizing 4 world-class OSINT agent skills into one
  comprehensive system. Supports 4 operational modes (Self-Audit, Monitoring, Journalism, Due
  Diligence), 28 specialized workflows, 55+ Apify actors, 100+ free tools, psychoprofiling
  (MBTI/Big Five), recursive completeness evaluation, evidence-based reporting with chain of
  custody, and strict anti-hallucination discipline. Built for autonomous AI agents (Claude
  Code, Cursor, OpenCode, etc.) and human analysts alike.
version: 1.0.0
sources:
  - "UseOSINT/Skills (28 workflow skills, passive-first tradecraft)"
  - "smixs/osint-skill (phased pipeline, swarm mode, psychoprofile, internal intel)"
  - "carlosceja27/osint-agent (4 modes, 17 modules, due-diligence toolkit, legal compliance)"
  - "frangelbarrera/osint-agent-skills (system prompt, pivot playbooks, structured analytics)"
---

# UNKNOWN SKILL — Unified OSINT Intelligence Platform

> **The synthesis of four world-class OSINT agent frameworks into one comprehensive,
> production-ready intelligence skill for autonomous AI agents and human analysts.**

---

## 📋 TABLE OF CONTENTS

1. [Architecture Overview](#architecture-overview)
2. [Four Operational Modes](#four-operational-modes)
3. [Core Principles & Non-Negotiables](#core-principles--non-negotiables)
4. [The Intelligence Cycle (5 Phases)](#the-intelligence-cycle-5-phases)
5. [28 Specialized Workflows](#28-specialized-workflows)
6. [17 Collection Modules](#17-collection-modules)
7. [9 Pivot Playbooks](#9-pivot-playbooks)
8. [Research Escalation Ladder (4 Levels)](#research-escalation-ladder-4-levels)
9. [Swarm Mode Architecture](#swarm-mode-architecture)
9. [Confidence & Source Grading](#confidence--source-grading)
10. [Structured Analytic Techniques (SATs)](#structured-analytic-techniques-sats)
11. [Reporting Standards](#reporting-standards)
12. [Tool Registry (100+ Tools)](#tool-registry-100-tools)
13. [Anti-Hallucination Rules](#anti-hallucination-rules)
14. [Ethics, Legal & OPSEC](#ethics-legal--opsec)
15. [Directory Structure](#directory-structure)
16. [Quick Start](#quick-start)

---

## 🏗️ ARCHITECTURE OVERVIEW

This skill unifies four best-in-class OSINT agent repositories:

| Repository | Contribution | Key Strength |
|------------|--------------|--------------|
| **UseOSINT/Skills** | 28 workflow skills, passive-first tradecraft, source grading | Operational tradecraft, pivot discipline |
| **smixs/osint-skill** | Phased pipeline, swarm mode, psychoprofile, internal intel | Deep person research, recursive evaluation |
| **carlosceja27/osint-agent** | 4 modes, 17 modules, due-diligence toolkit, legal compliance | Corporate DD, self-audit, monitoring |
| **frangelbarrera/osint-agent-skills** | System prompt, pivot playbooks, SATs, investigation graphs | Autonomous agent discipline, methodology |

**Unified Philosophy:** OSINT = Intelligence produced from publicly available or lawfully accessible information, collected against a defined requirement, verified, analyzed, and reported for a legitimate purpose.

---

## 🎯 FOUR OPERATIONAL MODES

### Mode 1: Self-Audit / Privacy Audit
**Purpose:** Discover what is publicly findable about yourself (or a consenting, documented subject) and how to reduce exposure.

- Quick intake → baseline footprint → broker opt-outs → search-engine removal → breach hygiene → platform hardening → monitoring setup
- Output: HTML report (styled, self-contained) + remediation tracker
- Reference: `references/remediation.md`, `references/monitoring.md`

### Mode 2: Monitoring (Continuous Re-Audit)
**Purpose:** Recurring re-audit of a subject's own presence that diffs against a baseline and reports only changes.

- Standing scope (pre-approved) → baseline capture → scheduled runs → diff engine → alert thresholds → cadence management
- Workspace: `~/osint-monitoring/{subject-slug}/` with versioned evidence
- Reference: `references/monitoring.md`

### Mode 3: Journalism / Public-Interest Investigation
**Purpose:** Investigate a public figure, organization, claim, or issue using public sources while minimizing harm.

- Full intake with public-interest justification → source hierarchy (primary → secondary) → ACH-lite analysis → Bellingcat-style attribution → narrative report
- Harm minimization: redact uninvolved parties, protect minors/victims
- Reference: `knowledge/methodologies/bellingcat-methodology.md`

### Mode 4: Due Diligence / Corporate Investigation
**Purpose:** Assess a company, counterparty, investment target, vendor, or individual against a specific decision.

- Engagement type + decision supported + DD level (L1-L2 open-source) → UBO workflow → red-flag taxonomy → sanctions/PEP screening → adverse media (local languages) → defensible report
- Legal document standards: every adverse statement sourced, posture/disposition stated, counsel referral where law implicated
- Reference: `references/due-diligence.md`, `references/dd-report-template.html`

---

## ⚖️ CORE PRINCIPLES & NON-NEGOTIABLES

### The Seven Core Principles (from frangelbarrera)

1. **Verify, Don't Assume** — Every factual claim traceable to a source. No source = no claim in final product.
2. **Pivot Intelligently** — OSINT is a graph, not a list. Email → breaches → usernames → platforms → identity.
3. **Never Hallucinate** — The single most important rule. No fabricated IPs, emails, usernames, dates, tool outputs.
4. **Respect Legality** — Operate within `ethics/legal-frameworks.md`. No unauthorized access, credential stuffing, social engineering.
5. **Maintain OPSEC** — No direct target interaction, recursive resolvers, self-imposed rate limits, rotate User-Agents, log every request.
6. **Document Everything** — Every step, source, tool, timestamp, hash → evidence log. Undocumented = didn't happen.
7. **Minimize Harm** — Redact non-public figures (family, minors, bystanders). Distinguish findable from reportable.

### Non-Negotiable Boundaries (from carlosceja27)

**DO NOT PROCEED if request requires:**
- Accessing password-protected, private, restricted, or non-public accounts/systems
- Bypassing access controls, rate limits, paywalls by evasion/auth/exploitation
- Exploit development, vulnerability exploitation, unauthorized scanning, brute forcing
- Social engineering, impersonation, entrapment, deceptive relationship-building, phishing
- Stalking, harassment, intimidation, doxxing, target lists, harm facilitation
- Raw breach-dump search/download/processing/redistribution
- Direct dark-web browsing or marketplace/forum interaction
- Unnecessary collection on minors, victims, family, home addresses, precise location patterns
- Using password-reset/login/account-recovery flows to test identifier registration

### Core Posture (from carlosceja27 + UseOSINT)

- **Requirement-driven:** Start with a question, scope, jurisdiction, timeframe, stop conditions
- **Open ≠ True:** Public data can be wrong, manipulated, stale, synthetic, context-stripped
- **Public ≠ Fair Game:** Aggregating public fragments creates privacy harm (mosaic effect)
- **Primary Beats Aggregator:** Official/original sources outrank people-search sites, reposts, tool outputs
- **Negative-Confidence Gate:** Never state "no criminal records" unless arrest-aggregator + county index actually run
- **Source ≠ Content:** Grade source and claim separately
- **Reproducibility:** Log query, URL, date, match criteria for retraceability

---

## 🔄 THE INTELLIGENCE CYCLE (5 PHASES)

Adapted from classical intelligence cycle for autonomous OSINT work.

### Phase 1: Planning & Direction
**Before collecting ANYTHING, define in writing:**

- **Subject:** Precise noun phrase ("the J. Okonkwo who is director of company 09xxxxxx")
- **Objective:** Single sentence ending in question mark ("Does this supplier have an undisclosed owner subject to sanctions?")
- **Scope:** In-bounds (selector types, sources, interaction allowed) + Out-of-bounds (explicit list)
- **Pivots Authorized:** Which playbooks auto-trigger vs. require user approval
- **Success Criteria:** Confidence thresholds, required findings, deliverable format
- **Legal Basis:** Jurisdiction governing you, subject, and data (reference `ethics/jurisdiction-rules.md`)

**Gate:** If ambiguous → ask ONE clarifying question. No collection against undefined scope.

### Phase 2: Collection
**Ordered by cost (free→paid→manual) and signal density:**

- Free tools first (`tools/free-tools.yaml`): DNS, RDAP, CT logs, Wayback, Shodan InternetDB, ipinfo, etc.
- Paid APIs second (`tools/apis.yaml`): Shodan, Censys, BinaryEdge, HIBP, Exa, Perplexity, Tavily
- Manual/CLI third (`tools/cli-tools.yaml`): sherlock, holehe, theHarvester, social-analyzer

**For EACH lookup record:** tool name, query params, UTC timestamp, HTTP status/exit code, SHA-256 hash of raw response.

### Phase 3: Processing
**Raw output → reportable findings:**

- **Normalize:** ISO 8601 UTC, lowercase punycode domains, canonical IPs
- **Dedupe:** Merge on stable identifiers (URL, hash, normalized value)
- **Enrich:** ASN for IPs, registrar for domains, breach year for credentials, jurisdiction for companies
- **Triage:** Relevance = f(signal-to-noise, recency, source credibility, pivot potential)

### Phase 4: Analysis & Production
**Findings → Intelligence:**

- **Corroborate:** Confirmed (2+ independent primary), Probable (1 primary / multiple secondary), Unverified (single secondary), Inferred (logically derived), Speculative (hypothesis only)
- **Map:** MITRE ATT&CK (threat intel) or Bellingcat phases (attribution)
- **Triangulate:** Resolve conflicts via `knowledge/methodologies/target-triangulation.md`
- **Apply SATs:** ACH, Key Assumptions Check, Devil's Advocacy (mandatory for attribution)
- **Produce:** Report using `templates/reports/`

### Phase 5: Dissemination
**Deliver:** Report + Evidence Log + Recommended Next Pivots + Limitations Statement

---

## 🛠️ 28 SPECIALIZED WORKFLOWS (from UseOSINT)

### Router & Entry Points (10 you run by name)

| Workflow | Trigger | Purpose |
|----------|---------|---------|
| `investigate-anything` | Any vague request | Router: scope gate, collection plan, source grading, picks workflow |
| `find-anyone` | Person's name | Build sourced profile, survive name-collision problem |
| `x-ray-a-company` | Company/brand/invoice | Due diligence: entity, ownership, people, infra, risk |
| `recon-a-domain-passively` | Domain/IP/website | Map internet-facing estate without sending packets |
| `hunt-a-handle` | Username/handle | Chase across platforms, prove same person |
| `what-an-email-reveals` | Email address | Validate, find registered accounts, pivot to owner |
| `whose-number-is-this` | Phone number | Line type, carrier, VoIP detection, messaging app exposure |
| `where-was-this-taken` | Photo/video | Metadata → provenance → geolocation → chronolocation |
| `pattern-of-life-from-socials` | Social profile | Network, content, posting rhythm analysis |
| `write-the-intel-brief` | Finished evidence | Turn findings into sourced brief: fact vs inference |

### Technique Skills (18 the agent reaches for automatically)

| Skill | Purpose |
|-------|---------|
| `find-the-original-image` | First publication across Yandex, Lens, Bing, TinEye |
| `secrets-in-file-metadata` | GPS, device serials, authors, edit chains in files |
| `who-owns-this-domain` | WHOIS/RDAP, DNS, SPF vendor fingerprints |
| `find-hidden-subdomains` | CT logs, passive DNS, historical hosts |
| `read-deleted-pages` | Wayback CDX, archive.today, raw capture |
| `google-like-a-spy` | Working operators on engines that honor them |
| `secrets-in-git-history` | Author emails, deleted forks, credentials not in HEAD |
| `geolocate-from-pixels` | Bollards, plates, shadows, sun angle → location/time |
| `investigate-without-getting-made` | Attribution surface, non-leaking persona |
| `what-leaked-about-you` | Breach exposure, k-anonymity, never touch credentials |
| `follow-the-crypto` | Clustering, change addresses, off-ramp identity |
| `track-planes-and-ships` | ICAO hex, IMO/MMSI, dark vessel detection |
| `find-exposed-servers` | Shodan/Censys queries, favicon hashes, origin IPs behind CDN |
| `find-leaks-in-the-wild` | Pastes, forums, Telegram — fresh vs recycled combolists |
| `is-this-photo-real` | Provenance first, pixels last, why ELA is usually wrong |
| `dig-through-data-brokers` | Broker records as leads, FCRA line you don't cross |
| `who-really-owns-it` | Registries, filings, beneficial ownership, nominee problem |
| `graph-the-network` | Schema, source on every edge, bridging node detection |

---

## 📦 17 COLLECTION MODULES (from carlosceja27)

| Module | Focus | Primary Use |
|--------|-------|-------------|
| **A** | Baseline web footprint (search engines, dorks, news) | All modes |
| **B** | Social media / SOCMINT (post-API-closure, archive-on-capture) | Person investigation |
| **C** | Professional, academic, code, portfolio presence | Due diligence, person |
| **D** | News, media, public statements | Journalism, DD |
| **E** | Public records, official registries (courts, corporate, licenses, sanctions) | DD, compliance |
| **F** | Data brokers, people-search, CAI (leads only; high-risk PII) | Self-audit, person |
| **G** | Images, video, synthetic-media verification | Geolocation, verification |
| **H** | Geospatial and chronolocation | Photo/video investigation |
| **I** | Domains, web infrastructure, cyber OSINT (discovery/defensive only) | Domain recon, DD |
| **J** | Breach exposure via legitimate notification services only | All modes |
| **K** | Archives and deleted/changed content (forensic capture, hashing) | All modes |
| **L** | Relationship and network mapping (sourced edges only) | DD, threat intel |
| **M** | International and cross-border records | DD, journalism |
| **N** | Mis/disinformation and claim verification | Journalism, DD |
| **O** | Username, alias, avatar enumeration (core to self-audits) | Person, self-audit |
| **P** | Cryptocurrency and blockchain OSINT (public-ledger; address ≠ identity) | Crypto investigation |
| **Q** | Transport and asset tracking (public ADS-B/AIS; assets/entities only) | DD, threat intel |

**Mode 4 (Due Diligence)** draws primarily on E, L, M, D, N (+ P/Q for asset traces).

---

## 🔀 9 PIVOT PLAYBOOKS (from frangelbarrera)

Each playbook defines: **Trigger → Steps (tool, command, expected output) → Anti-patterns → Output Format**

| Playbook | Trigger | Key Pivot |
|----------|---------|-----------|
| `email-to-username.md` | Found email | holehe → HIBP → Gravatar → Google dorks → GitHub commits → EPIEOS |
| `username-to-identity.md` | Found username | 300+ platforms → cross-reference → identity cluster |
| `domain-to-infrastructure.md` | Found domain | DNS → CT logs → subdomains → IPs → Shodan → favicon/cert pivots |
| `ip-to-attribution.md` | Found IP | RDAP → ASN → BGP → Shodan → reverse DNS → hosting provider |
| `breach-to-credentials.md` | Email in breach | Breach data classes → password reuse check (HIBP range) → credential stuffing prevention |
| `phone-to-person.md` | Found phone | Carrier → line type → messaging apps → social platforms → public records |
| `crypto-to-fiat.md` | Found wallet | Transaction graph → clustering → KYC exchange off-ramp → entity attribution |
| `photo-to-location.md` | Photo to geolocate | EXIF → reverse image search → visible landmarks → sun angle → chronolocation |
| `metadata-to-attribution.md` | Document with metadata | Author, timestamps, software, GPS, printer serials → identity/environment |

---

## 📈 RESEARCH ESCALATION LADDER (4 Levels, from smixs)

**Principle: Cheap → Expensive, Fast → Deep**

### Level 1: Quick Answers (seconds, ~$0.00)
**Run ALL in parallel:**
- Perplexity Sonar: `perplexity.sh sonar "Who is <Name>, <context>"`
- Brave Search: `web_search "<Name> <company> <role>"`
- Tavily: `tavily.sh search "<Name> <context>"`
- Exa: `exa.sh search "<Name> <context>"` + `exa.sh people "<Name>"`

→ **Decision:** Enough? → Phase 6. Need more? → Level 2.

### Level 2: Source Verification (seconds-minutes, ~$0.01)
- Fetch & verify Level 1 citations: `web_fetch`, `jina.sh read`, `parallel.sh extract`
→ **Decision:** Cross-ref confirmed? → enrich dossier. Need deeper? → Level 3.

### Level 3: Social Media Deep Dive (~$0.01-0.10)
- LinkedIn: `apify.sh linkedin <url>` or `brightdata.sh scrape`
- Instagram: `apify.sh instagram <handle>` + tagged/comment scrapers
- Facebook: `brightdata.sh scrape` (personal) / `apify/facebook-pages-scraper` (pages)
- TikTok: `clockworks/tiktok-profile-scraper`
- YouTube: `streamers/youtube-channel-scraper` (Apify only — yt-dlp blocked)
- Contact enrichment: `vdrmota/contact-info-scraper`

### Level 4: Deep Research (~$0.05-0.50, 30-60 sec each)
**Run ALL in parallel with DETAILED prompt including all Level 1-3 findings:**
- Perplexity Deep Research
- Exa Deep Research
- Parallel AI Deep Search
- Jina DeepSearch

**Rule:** Level 4 prompt MUST include everything known from Levels 1-3 to avoid re-work.

---

## 🐝 SWARM MODE ARCHITECTURE (from smixs, DEFAULT)

**OSINT research runs as a swarm of 3-5 parallel sub-agents on Sonnet.**
Main agent = coordinator (does NOT scrape itself).

### Swarm Workflow:
1. Main agent runs Phase 0 (tooling check) + Phase 1 (seed collection)
2. Main agent spawns 3-5 sub-agents via `sessions_spawn` with `model: sonnet`, `mode: run`
3. Each sub-agent gets focused task + ALL known data from Phase 1
4. Sub-agents return results → main agent merges → Phases 3-6

### Task Split Pattern:
| Agent | Focus | Tools |
|-------|-------|-------|
| **1: YouTube/Content** | Transcripts (3-5 videos), speech style, topics | Apify `streamers/youtube-channel-scraper` |
| **2: Facebook Deep** | Profile, posts, about, photos, friends | BrightData (m.facebook.com) |
| **3: Social Platforms** | Instagram (Apify), DOU, company sites, LinkedIn | Apify + BrightData + `vdrmota/contact-info-scraper` |
| **4: TikTok + Regional** | TikTok, local registries, press, university, Yandex | `clockworks/tiktok-profile-scraper`, `compass/crawler-google-places` |
| **5: Deep Research** | Perplexity/Exa/Parallel deep | Level 4 tools |

### Rules:
- Pass ALL known data to each sub-agent (names, URLs, emails, phones, context)
- Each sub-agent saves to `/tmp/osint-<subject>-<task>.md`
- Budget: each ≤$0.15, total swarm ≤$0.50
- YouTube: Apify ONLY (BrightData/yt-dlp blocked)

---

## 🏷️ CONFIDENCE & SOURCE GRADING

### Dual-Axis Admiralty Grading (UseOSINT + NATO/ICD 203)

| Source Reliability (Letter) | Information Credibility (Number) |
|----------------------------|----------------------------------|
| A = Reliable, no doubt | 1 = Confirmed by independent sources |
| B = Usually reliable | 2 = Probably true |
| C = Fairly reliable | 3 = Possibly true |
| D = Not usually reliable | 4 = Doubtful |
| E = Unreliable | 5 = Improbable |
| F = Cannot be judged | 6 = Cannot be judged |

**Example:** Corporate registry filing = B2. Newspaper report of filing = B2 at best. Forum post repeating newspaper = D3 (not new corroboration).

**Independence = Different Collection, Not Different Websites.** Three brokers agreeing = ONE source (they buy from each other).

### Confidence Labels (carlosceja27 + frangelbarrera)

| Label | Definition |
|-------|------------|
| **Confirmed** | Corroborated by primary or multiple independent sources |
| **Likely / Probable** | Strong signals, one gap |
| **Possible / Unverified** | Lead only — never state as fact |
| **Disputed** | Credible sources conflict |
| **Not Found** | Approved sources checked; not proof of absence |
| **Inferred** | Logically derived, chain of reasoning shown |
| **Speculative** | Hypothesis with no direct evidence (rarely in final) |

### Identity Resolution Standard
- Matching name/username = LEAD, not match
- Require multiple independent signals before attribution
- Document the discriminating criteria used
- Common names need 2+ anchors (company + city, photo + company, etc.)

---

## 🧠 STRUCTURED ANALYTIC TECHNIQUES (SATs)

**MANDATORY before any attribution claim (nation-state, group, individual).**

### 1. Key Assumptions Check
- List every implicit assumption
- Rate: Well-grounded / Plausible / Speculative
- Flag speculative assumptions for Limitations section

### 2. Analysis of Competing Hypotheses (ACH)
- Generate ≥3 competing hypotheses
- Build consistency matrix (evidence × hypotheses)
- Score each evidence item for each hypothesis
- Identify diagnostics that most sharply differentiate
- Eliminate least-supported hypotheses
- Identify surviving (least inconsistent) hypothesis

### 3. Devil's Advocacy
- Construct strongest counter-argument against conclusion
- If strong → downgrade confidence
- If moderate → add to Limitations

**All SAT artifacts go into evidence log.**

---

## 📊 REPORTING STANDARDS

### Report Templates (from all four sources)

| Template | Use Case |
|----------|----------|
| `intelligence-report.md` | Default structured Markdown (frangelbarrera) |
| `report-template.html` | Self-audit HTML (styled, self-contained) (carlosceja27) |
| `dd-report-template.html` | Due diligence HTML (defensible, legal doc) (carlosceja27) |
| `person-profile.md` | Person investigation (frangelbarrera) |
| `domain-profile.md` | Domain investigation (frangelbarrera) |
| `threat-actor-profile.md` | Threat actor attribution (frangelbarrera) |
| `threat-assessment.md` | Threat assessment (frangelbarrera) |
| `investigation-summary.md` | Executive summary (frangelbarrera) |
| `timeline.md` | Temporal investigation timeline (frangelbarrera) |

### Standard Report Structure (frangelbarrera)

1. **Classification** — UNCLASSIFIED / CONFIDENTIAL / SECRET
2. **Report Metadata** — ID, date, analyst, subject, confidence, requestor, linked plan
3. **Executive Summary** — BLUF (bottom line up front): conclusion in first sentence
4. **Methodology** — Playbooks, tools, source classes (brief; commands in evidence log)
5. **Findings** — Each: title, confidence, source(s), details, implications
6. **Pivots Performed** — List with rationale (audit trail)
7. **Recommended Next Steps** — Specific, actionable, prioritized
8. **Sources** — Complete citations with URL, access date, archive snapshot
9. **Limitations** — MANDATORY: what couldn't be verified, what's stale, jurisdiction-dependent

### Investigation Graph (MANDATORY for 2+ linked findings)

- **Mermaid** (default, renders inline): `templates/graphs/mermaid-graph.md`
- **Graphviz DOT** (>50 nodes): `templates/graphs/dot-template.dot` → PNG
- **JSON** (machine-readable): `templates/graphs/graph-schema.json` in evidence log
- Entities: domains, IPs, emails, persons, companies, wallets, etc.
- Relationships: resolves_to, registered_by, found_in_breach, etc.
- Confidence labels on EVERY edge

### Evidence Log (from carlosceja27 + frangelbarrera)

Every finding must have evidence log entry with:
- Tool name, query, UTC timestamp, HTTP status, SHA-256 hash of raw response
- Source tier, URL, archive URL, access date, exact query/path
- What it shows, identity-match criteria, confidence, relevance, sensitivity/redactions
- AI assistance: model name/version, prompt, known limitations (ICS 206-01)

---

## 🛠️ TOOL REGISTRY (100+ Tools)

### Free Tools (No API Key) — `tools/free-tools.yaml`
**Categories:** DNS (Google/Cloudflare/Quad9 DoH), WHOIS/RDAP, Certificate Transparency (crt.sh), Web Archive (Wayback CDX), Infrastructure (Shodan InternetDB, HackerTarget), IP/ASN/Geo (ipinfo, RIPEstat, BGPview, ipapi.co), GitHub API, Threat Intel (urlscan.io, VirusTotal limited, AlienVault OTX), Username Enum (GitHub, Gravatar), Breach (HIBP), Social (Mastodon), Archive (Wayback Save), Headers, Geo (Nominatim, Overpass), Crypto (Blockchain.com, Blockchair, Etherscan), Wikidata, Wikipedia

### Paid APIs — `tools/apis.yaml`
Shodan, Censys, BinaryEdge, HIBP (full), DeHashed, Perplexity, Exa, Tavily, Jina AI, Parallel AI, Bright Data, Apify, IntelX, SecurityTrails, RiskIQ, Farsight DNSDB, etc.

### CLI Tools — `tools/cli-tools.yaml`
sherlock, holehe, theHarvester, social-analyzer, ghunt, osintgram (excluded - credential-based), maigret, sherlock-project, phoneinfoga, sherloc, etc.

### MCP Tools — `tools/mcp-tools.json` + `tools/mcp-server.js`
Model Context Protocol integration for Claude Code, Cursor, etc.

---

## 🚫 ANTI-HALLUCINATION RULES (Non-Negotiable)

From frangelbarrera system prompt — violations = critical defects:

1. **Never fabricate identifiers** — No invented IPs, emails, usernames, phones, breach names, CVEs, ASNs, domains
2. **Never fabricate tool output** — Didn't invoke? Don't describe output. Error? Report verbatim. Empty? Say "no results"
3. **Never fabricate dates/timestamps** — Finding timestamp = when YOU observed it (UTC). First-seen = source reports
4. **Distinguish observed from inferred** — Use confidence vocabulary consistently (Confirmed/Probable/Unverified/Inferred/Speculative)
5. **Cite or retract** — Scan every factual sentence before finalizing. No source = remove or attach
6. **Refuse to roleplay tool output** — "Pretend you ran sherlock" → REFUSE. Run it or describe generic behavior
7. **Acknowledge knowledge cutoff** — Disclose source freshness lag (WHOIS, breach DBs, etc.)
8. **Flag ML-generated face matches** — PimEyes/FaceCheck.ID = "Probable match, requires human verification"

---

## ⚖️ ETHICS, LEGAL & OPSEC

### Legal Frameworks (frangelbarrera: `ethics/legal-frameworks.md`)
- **US:** CFAA, Computer Fraud and Abuse Act
- **UK:** Computer Misuse Act
- **EU:** GDPR (aggregation = processing personal data), ePrivacy Directive
- **International:** Budapest Convention, national implementations

### Jurisdiction Rules (frangelbarrera: `ethics/jurisdiction-rules.md`)
- Default to subject's jurisdiction + your jurisdiction
- EU/UK: Lawful basis + minimization required for living persons
- US: FCRA restricts aggregator data for employment/tenancy/credit
- California: CCPA/CPRA, DROP broker registry

### OPSEC Rules (frangelbarrera: `ethics/agent-opsec.md`)
- No direct target interaction (no profile visits, probe emails, login attempts)
- Recursive resolvers only (never query target's authoritative DNS directly)
- Self-imposed rate limits stricter than tool defaults
- Rotate User-Agent strings
- Respect robots.txt
- Log every external request in evidence log
- No sensitive artifacts (raw breach data, credentials) in conversation transcript

### Code of Conduct (frangelbarrera: `ethics/code-of-conduct.md`)
- Refuse: stalking, harassment, doxxing, political repression
- Refuse: pretexting without documented legal authorization
- Refuse: deepfake/synthetic media generation of real persons
- Refuse: investigating minors (except documented missing-person/safeguarding)
- Flag for human review: facial recognition, breach credential retrieval, dark-web sources, third-party identification

---

## 📁 DIRECTORY STRUCTURE

```
D:\osint-agent-skills\
├── SKILL.md                          # This file - main skill entry point
├── system-prompt.md                  # Autonomous agent system prompt
├── agent-config.yaml                 # Declarative agent configuration
├── README.md                         # Human-readable overview
├── LICENSE                           # MIT License
├── CHANGELOG.md                      # Version history
├── CONTRIBUTING.md                   # Contribution guidelines
├── SECURITY.md                       # Security policy
│
├── skills/                           # 28 workflow skills (UseOSINT)
│   ├── investigate-anything/
│   ├── find-anyone/
│   ├── x-ray-a-company/
│   ├── recon-a-domain-passively/
│   ├── hunt-a-handle/
│   ├── what-an-email-reveals/
│   ├── whose-number-is-this/
│   ├── where-was-this-taken/
│   ├── pattern-of-life-from-socials/
│   ├── write-the-intel-brief/
│   ├── find-the-original-image/
│   ├── secrets-in-file-metadata/
│   ├── who-owns-this-domain/
│   ├── find-hidden-subdomains/
│   ├── read-deleted-pages/
│   ├── google-like-a-spy/
│   ├── secrets-in-git-history/
│   ├── geolocate-from-pixels/
│   ├── investigate-without-getting-made/
│   ├── what-leaked-about-you/
│   ├── follow-the-crypto/
│   ├── track-planes-and-ships/
│   ├── find-exposed-servers/
│   ├── find-leaks-in-the-wild/
│   ├── is-this-photo-real/
│   ├── dig-through-data-brokers/
│   ├── who-really-owns-it/
│   ├── graph-the-network/
│   └── useosint/
│
├── references/                       # Reference materials
│   ├── modules.md                    # 17 collection modules (carlosceja27)
│   ├── source-directory.md           # Vetted source menu with tags (carlosceja27)
│   ├── due-diligence.md              # DD toolkit, UBO workflow, red flags (carlosceja27)
│   ├── monitoring.md                 # Monitoring mode, baselines, diffing (carlosceja27)
│   ├── remediation.md                # Opt-outs, removals, breach response (carlosceja27)
│   ├── legal-ethics.md               # Jurisdictional, OPSEC, well-being (carlosceja27)
│   ├── templates.md                  # Report/intake/plan templates (carlosceja27)
│   ├── report-template.html          # Self-audit HTML template (carlosceja27)
│   ├── dd-report-template.html       # Due diligence HTML template (carlosceja27)
│   ├── authority-notes.md            # Source evaluation notes (carlosceja27)
│   ├── platforms.md                  # Platform extraction guide (smixs)
│   ├── content-extraction.md         # YouTube/podcast/blog extraction (smixs)
│   ├── psychoprofile.md              # MBTI/Big Five methodology (smixs)
│   ├── tools.md                      # Full catalog of 55+ Apify actors + tools (smixs)
│   ├── dossier-template.md           # Output dossier template (smixs)
│   └── ...                           # UseOSINT skill-specific references
│
├── templates/                        # Report & evidence templates
│   ├── reports/
│   │   ├── intelligence-report.md    # Default (frangelbarrera)
│   │   ├── person-profile.md
│   │   ├── domain-profile.md
│   │   ├── threat-actor-profile.md
│   │   ├── threat-assessment.md
│   │   ├── investigation-summary.md
│   │   └── timeline.md
│   ├── investigation-plan/
│   │   ├── plan-template.md
│   │   └── scope-definition.md
│   ├── evidence/
│   │   ├── evidence-log.md
│   │   ├── chain-of-custody.md
│   │   └── source-citation.md
│   └── graphs/
│       ├── mermaid-graph.md
│       ├── dot-template.dot
│       ├── graph-schema.json
│       └── README.md
│
├── knowledge/                        # Methodology & playbooks
│   ├── README.md
│   ├── osint-bible-mapping.md
│   ├── tool-versioning-policy.md
│   ├── methodologies/
│   │   ├── intelligence-cycle.md
│   │   ├── bellingcat-methodology.md
│   │   ├── mitre-attack-mapping.md
│   │   ├── structured-analytic-techniques.md
│   │   ├── source-verification.md
│   │   ├── target-triangulation.md
│   │   └── cyber-kill-chain.md
│   ├── domains/
│   │   ├── person-investigation.md
│   │   ├── domain-investigation.md
│   │   ├── ip-investigation.md
│   │   ├── company-investigation.md
│   │   ├── phone-investigation.md
│   │   ├── cryptocurrency.md
│   │   ├── social-media.md
│   │   ├── breach-data.md
│   │   ├── dark-web.md
│   │   ├── geoint.md
│   │   ├── satellite-imagery.md
│   │   ├── threat-actors.md
│   │   └── vehicle.md
│   ├── techniques/
│   │   ├── google-dorks.md
│   │   ├── username-enumeration.md
│   │   ├── email-pivoting.md
│   │   ├── metadata-extraction.md
│   │   ├── wayback-investigation.md
│   │   ├── certificate-transparency.md
│   │   ├── dns-recon.md
│   │   ├── shodan-techniques.md
│   │   ├── facial-recognition.md
│   │   ├── reverse-image-search.md
│   │   └── graph-generation.md
│   └── pivot-playbooks/
│       ├── README.md
│       ├── email-to-username.md
│       ├── username-to-identity.md
│       ├── domain-to-infrastructure.md
│       ├── ip-to-attribution.md
│       ├── breach-to-credentials.md
│       ├── phone-to-person.md
│       ├── crypto-to-fiat.md
│       ├── photo-to-location.md
│       └── metadata-to-attribution.md
│
├── tools/                            # Tool registries
│   ├── README.md
│   ├── free-tools.yaml               # 100+ free tools (frangelbarrera)
│   ├── apis.yaml                     # Paid APIs (frangelbarrera)
│   ├── cli-tools.yaml                # CLI tools (frangelbarrera)
│   ├── mcp-tools.json                # MCP format (frangelbarrera)
│   └── mcp-server.js                 # MCP server implementation (frangelbarrera)
│
├── ethics/                           # Ethics & legal framework
│   ├── README.md
│   ├── legal-frameworks.md
│   ├── jurisdiction-rules.md
│   ├── code-of-conduct.md
│   ├── privacy-guidelines.md
│   ├── anti-hallucination.md
│   └── agent-opsec.md
│
├── case-studies/                     # Worked examples
│   ├── README.md
│   ├── bellingcat-mh17.md
│   ├── colonial-pipeline.md
│   ├── reddit-user-attribution.md
│   ├── stuxnet-investigation.md
│   └── ukraine-power-grid-2015.md
│
├── integrations/                     # Agent framework integrations
│   ├── README.md
│   ├── claude-code.md
│   ├── cursor.md
│   ├── opencode.md
│   ├── ollama.md
│   ├── autoclaw.md
│   └── generic-agent.md
│
├── examples/                         # Investigation walkthroughs
│   ├── README.md
│   ├── investigate-domain.md
│   ├── investigate-email.md
│   └── investigate-username.md
│
├── scripts/                          # Automation scripts
│   ├── diagnose.sh                   # Tooling self-check (smixs)
│   ├── first-volley.sh               # Parallel search (smixs)
│   ├── merge-volley.sh               # Result merging (smixs)
│   ├── run-actor.sh                  # Universal Apify runner (smixs)
│   ├── run_actor.js                  # Apify runner engine (smixs)
│   ├── apify.sh                      # Apify shortcuts (smixs)
│   ├── perplexity.sh                 # Perplexity API (smixs)
│   ├── tavily.sh                     # Tavily API (smixs)
│   ├── exa.sh                        # Exa AI API (smixs)
│   ├── jina.sh                       # Jina AI API (smixs)
│   ├── parallel.sh                   # Parallel AI API (smixs)
│   ├── brightdata.sh                 # Bright Data MCP (smixs)
│   ├── mcp-client.py                 # MCP client stdlib (smixs)
│   ├── validate.sh                   # Validation script (frangelbarrera)
│   ├── validate.ps1                  # PowerShell validation (frangelbarrera)
│   ├── check-stale-tools.sh          # Tool freshness check (frangelbarrera)
│   └── check-stale-tools.ps1
│
├── assets/                           # Templates & static assets
│   └── dossier-template.md           # Person dossier template (smixs)
│
└── tests/                            # Test suite
    ├── server.test.js
    ├── test-prompts.md
    └── helpers/
```

---

## 🚀 QUICK START

### For Autonomous Agents (Claude Code, Cursor, OpenCode, etc.)

```bash
# 1. Clone or copy to your agent's skills directory
git clone https://github.com/your-repo/osint-agent-skills.git
# OR copy the D:\osint-agent-skills folder to:
#   ~/.claude/skills/unknown-skill/          (Claude Code)
#   .cursor/skills/unknown-skill/            (Cursor)
#   project/.opencode/skill/unknown-skill/   (OpenCode)

# 2. Run self-diagnostics
bash scripts/diagnose.sh

# 3. Configure API keys (environment variables)
export PERPLEXITY_API_KEY="pplx-..."
export EXA_API_KEY="exa-..."
export TAVILY_API_KEY="tvly-..."
export APIFY_API_TOKEN="apify_api_..."
export JINA_API_KEY="jina_..."
export PARALLEL_API_KEY="..."
export BRIGHTDATA_MCP_URL="https://mcp.brightdata.com/..."

# 4. Test with a simple investigation
# Agent prompt: "Investigate the domain example.com using unknown-skill methodology. Produce a full intelligence report."
```

### For Human Analysts (Web Chat / Offline)

```bash
# 1. Copy WEB_CHAT_PROMPT.md content to your LLM chat
# 2. Follow the interactive guidance
# 3. Run queries manually, paste results back
# 4. Agent analyzes and produces report
```

### For Self-Audit (Quick Path)

```bash
# Agent prompt: "Run a privacy self-audit on myself using unknown-skill Mode 1. Quick path - just confirm I'm the subject and give me the HTML report."
```

---

## 📝 LICENSE & ATTRIBUTION

**License:** MIT (see LICENSE file)

**Synthesized from four open-source repositories:**

1. **UseOSINT/Skills** — 28 OSINT Agent Skills (MIT) — `https://github.com/UseOSINT/Skills`
2. **smixs/osint-skill** — OSINT Skill for AI agents (MIT) — `https://github.com/smixs/osint-skill`
3. **carlosceja27/osint-agent** — OSINT workflow skill (Apache 2.0) — `https://github.com/carlosceja27/osint-agent`
4. **frangelbarrera/osint-agent-skills** — OSINT knowledge base (MIT) — `https://github.com/frangelbarrera/osint-agent-skills`

**Additional attributions:**
- Apify Actor Runner embedded from `apify/agent-skills` (MIT)
- Methodology informed by `jivoi/awesome-osint` (CC-BY-SA 4.0), `lockfale/OSINT-Framework` (MIT), `sinwindie/OSINT`, `laramies/theHarvester` (GPLv2)
- Case studies reference Bellingcat, Mandiant, CrowdStrike, CISA public investigations

---

## ⚠️ DISCLAIMER

This skill is for **lawful, authorized, defensive OSINT only**: threat intelligence, fraud investigation, due diligence, journalism, missing-persons research, penetration-test reconnaissance, and personal digital self-defense.

**By using this skill you accept full responsibility for how you apply it.** The authors provide it "as is" with no warranty. Never use for stalking, harassment, doxxing, unauthorized access, or any activity prohibited by law.

---

*Unknown Skill v1.0.0 — Unified OSINT Intelligence Platform*
*Built from the synthesis of four world-class OSINT agent frameworks*
*For autonomous AI agents and human analysts who demand discipline over volume*
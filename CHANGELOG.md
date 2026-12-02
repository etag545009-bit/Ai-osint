# Changelog

All notable changes to this skill. Format loosely follows Keep a Changelog.

---

## [1.0.0] — 2026-12-02

First synthesis release. Built from four upstream repositories at the commits recorded in
`docs/REPO-ANALYSIS.md`.

### Added — synthesis layer (original work)

- **`SKILL.md`** — unified entry point: 4 modes, 5-phase intelligence cycle, 28 workflows, 17 modules,
  9 pivot playbooks, 4-level research escalation, swarm mode, merged confidence scale, 100+ tool
  index, directory map.
- **`system-prompt.md`** — unified agent operating brain. Merges the frangelbarrera identity and
  anti-hallucination rules with the carlosceja27 LLM operating rules, the UseOSINT claim typing and
  estimative ladder, and the smixs escalation model.
- **`§ Cross-Framework Conflict Resolution`** — explicit rulings on six contradictions between the
  upstream projects. None of the four frameworks acknowledged that the others existed.
- **`docs/REPO-ANALYSIS.md`** — deep research deliverable: per-repo structure, strongest ideas,
  weaknesses with evidence, comparative matrix, agreements, conflicts, and residual coverage gaps.
- **`references/internal-intelligence.md`** — the smixs Phase 1.5 idea, demoted to opt-in with five
  preconditions, a `usable_as_evidence: false` rule, and a QC gate that fails the report if any
  internal item reaches Findings.
- **`templates/evidence/negative-findings.md`** — reusable negative-finding registry with the
  checked-absent / could-not-check / out-of-scope / not-run distinction and per-mode baseline
  checklists.
- **`LICENSE` / `NOTICE`** — MIT for the synthesis, with the Apache-2.0 boundary for material
  originating in `carlosceja27/osint-agent` documented at file level. Upstream license texts retained
  for attribution.

### Added — merged content

- `skills/` — all 28 UseOSINT workflow and technique skills, verbatim, with their `reference/` trees.
- `knowledge/` — frangelbarrera methodologies (7), domains (13), techniques (11), pivot playbooks (9).
- `references/` — carlosceja27 modules, due-diligence toolkit, source directory, monitoring,
  remediation, legal-ethics, templates, authority notes, both HTML report templates; smixs platforms,
  content-extraction, psychoprofile, tools catalog.
- `templates/` — frangelbarrera reports (7), investigation-plan (2), evidence (3), graphs (4).
- `tools/` — free-tools.yaml, apis.yaml, cli-tools.yaml, mcp-tools.json, mcp-server.js.
- `ethics/` — legal-frameworks, jurisdiction-rules, code-of-conduct, privacy-guidelines,
  anti-hallucination, agent-opsec, plus the UseOSINT ethics statement retained as a source document.
- `case-studies/` — MH17, Colonial Pipeline, Stuxnet, Ukraine grid 2015, Reddit user attribution.
- `integrations/` — Claude Code, Cursor, OpenCode, Ollama, AutoClaw, generic.
- `examples/` — domain, email, username walkthroughs.
- `scripts/` — diagnose, first-volley, merge-volley, run-actor, run_actor.js, apify, perplexity,
  tavily, exa, jina, parallel, brightdata, mcp-client.py, plus validation and stale-tool checkers.
- `tests/` — MCP server test suite and prompt test suite.
- `agent-config.yaml`, `package.json`, `server.json`, `skills.sh.json`.

### Fixed (defects inherited from upstream)

- **Shell injection in six wrappers.** `apify.sh`, `brightdata.sh`, `perplexity.sh`, `tavily.sh`,
  `exa.sh`, `parallel.sh` built JSON bodies by interpolating `$QUERY` / `$URL` / `$USERNAME` into the
  `-d` payload, permitting both JSON injection and command execution. All six now build bodies with
  `python3 json.dumps` fed through environment variables inside quoted heredocs. `apify.sh run`
  validates caller-supplied JSON instead of passing it through. `jina.sh` URL-encodes path components.
  Documented in `scripts/README.md`.
- **CRLF line endings** in `diagnose.sh`, `first-volley.sh`, `merge-volley.sh`, `run-actor.sh` made
  four scripts fail `bash -n` outright (`unexpected token 'elif'`, `$'do\r'`). All `.sh` normalized to
  LF; all 11 now pass `bash -n`.
- **Broken markdown in the upstream system prompt** around `### Investigation graph` (unclosed
  backticks) corrected in the synthesized prompt.

### Changed / rejected (with reasons)

- **`holehe` / password-reset enumeration removed from the default path.** The frangelbarrera
  `email-to-username` playbook drives reset endpoints; carlosceja27 forbids exactly that. Ruled
  forbidden by default; the playbook file is retained for reference but the system prompt's conflict
  table and Phase 2 rules supersede it. Substitutes: HIBP usernames, Gravatar, GitHub commit search,
  exact-phrase dorks, user-supplied EPIEOS output.
- **Internal intelligence demoted** from a mandatory "Grade A" phase to an opt-in context phase.
  It cannot raise a finding's confidence because it is not independent collection.
- **Zodiac inference removed entirely.** MBTI/Big Five retained as labelled communication-style
  indicators with cited samples, never as a fact or a scored truth claim.
- **Depth Score demoted** from a completeness verdict to a triage aid.
- **Confidence vocabulary merged** rather than picking one framework's scale (see `SKILL.md`).

### Known issues

- `first-volley.sh` timeout logic is Linux-only (`tail --pid`); parallel searches work on macOS but
  the timeout does not fire.
- `run_actor.js` and `run-actor.sh` were not line-by-line audited; treat their input as untrusted.
- Apify actor IDs in `apify.sh` may be renamed or withdrawn.
- Tool registry endpoints and rate limits are unverified against live providers.
- No claim is made that any technique in this skill works. The synthesis is a static analysis of four
  codebases; efficacy requires execution and independent verification.

---

## Upstream history (summarized from the four source repos)

| Repo | Notable upstream milestones |
|---|---|
| UseOSINT/Skills | 28 skills renamed for discoverability and rewritten with real tradecraft; descriptions rewritten as retrieval indexes; plugin/marketplace manifests added |
| smixs/osint-skill | v3.2 early beta; swarm mode, 4-level escalation, 55+ Apify actors, psychoprofile |
| carlosceja27/osint-agent | v4.4 external-resource review; v4.6 DD layer, multi-model hardening, 2026 research refresh |
| frangelbarrera/osint-agent-skills | v1.5.0 output integrity hashing; v1.6.0 security and reliability fixes |
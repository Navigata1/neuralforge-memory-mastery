# Memory Hygiene Report
# Produced by: skills/hygiene-linter.md · FORGE RECALL v2.1
# Grounding: contradiction resolution + staleness are the measured failure
# modes of production memory systems (arXiv:2606.24775).

<!-- FORGE:HYGIENE:REPORT:START -->

## Run
- Date: {ISO-8601}
- Mode: full | delta (since {previous-run})
- Units examined: {n} across {m} subjects
- Verdict: CLEAN | DEGRADED ({w} warnings) | CONFLICTED ({e} errors)

## Contradictions (ERROR)

| # | Subject | Unit A (id · date) | Unit B (id · date) | Proposed resolution |
|---|---------|--------------------|--------------------|---------------------|
| 1 | {subject} | "{quote}" ({id}, {date}) | "{quote}" ({id}, {date}) | supersede A → B \| ESCALATE |

## Stale Memory (WARNING)

| # | Unit | Reason | Proposed action |
|---|------|--------|-----------------|
| 1 | {id} | expired {valid_until} \| uncompiled 30d+ \| orphaned sources | tombstone \| renew \| compile |

## Remediation Queue (each line independently approvable — GATE)

- [ ] {action} — {unit id(s)} — {one-line rationale}

## Rules Applied
- Localized remediation only — units patched, store never reorganized (18x rule)
- Ambiguous conflicts escalated, never auto-picked
- Layer 4 (PARA) and `valid_until: durable` excluded — human-owned truth

<!-- FORGE:HYGIENE:REPORT:END -->

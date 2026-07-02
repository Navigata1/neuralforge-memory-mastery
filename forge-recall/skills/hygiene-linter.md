# hygiene-linter
# Sub-skill of FORGE RECALL
# Purpose: contradiction + staleness detection with LOCALIZED remediation.
# Grounding: best benchmarked system resolves contradictions at only 44.4 EM;
# stale stores "hallucinate the past"; localized maintenance is ~18x cheaper
# than global reorganization (arXiv:2606.24775). This linter targets exactly that.

## INPUT
- `workspace_root`: path to agent workspace
- `health-report.md`: latest lint-runner output (optional, for delta)

## PASS 1 — CONTRADICTION DETECTION
- Group memory units by `subject` (governance field, ★v2.1 unit schema)
- Within each subject group, compare `content` claims across units where
  `status: active` and no `superseded_by` link resolves the pair
- A pair CONTRADICTS when both are active, share a subject, and assert
  incompatible values (LLM judgment call — quote both, cite both ids)
- Legacy units without `subject`: fall back to title/entity match on wiki files
- Severity: ERROR — contradictions destroy trust in every downstream recall

## PASS 2 — STALENESS DETECTION
- Flag units where `valid_until` is past (explicit expiry — strongest signal)
- Flag `capture`-layer units older than 30 days never compiled to wiki
- Flag wiki concepts whose sources are ALL superseded/tombstoned units
- NEVER flag: `valid_until: durable`, PARA (Layer 4 is human-owned truth), archive/
- Severity: WARNING — stale memory returns "hallucinations of the past"

## PASS 3 — LOCALIZED REMEDIATION (the 18x rule)
Remediate the UNIT, never reorganize the store:
- Contradiction → propose: newer/higher-confidence unit wins; loser gets
  `status: superseded` + `superseded_by: <winner-id>`. Human approves (GATE).
- Ambiguous contradiction (no clear winner) → escalate to human with both
  quotes side by side; NEVER auto-pick. (Cross-family adjudication: Forge Score/PSZN, v2.x)
- Expired unit → propose tombstone or `valid_until` renewal, per subject owner
- Stale capture → queue for next COMPILE pass, do not delete
- FORBIDDEN: global re-clustering, bulk rewrites, "clean slate" migrations

## OUTPUT → `.forge/recall/hygiene-report.md` (template: templates/hygiene-report.md)
- Contradiction pairs with quotes, ids, and proposed resolutions
- Stale units with reason (expired / uncompiled / orphaned-sources)
- Remediation queue (each item independently human-approvable)

## RULES
- Read-only until human approves the remediation queue (GATE)
- Every applied resolution logs to `.forge/vmg/write-log.md` when present
- Run AFTER lint-runner (this deepens checks 2+3, doesn't replace them)
- Delta mode: only re-examine subjects touched since last hygiene-report
- Max execution: 120 seconds — sample largest subject groups first

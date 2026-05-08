# lint-runner
# Sub-skill of FORGE RECALL
# Purpose: Health checks across all memory layers (Karpathy's linting pattern)

## INPUT
- `workspace_root`: path to agent workspace
- `layer-map.md`: current layer assessment (optional, for delta comparison)

## CHECKS

### 1. ORPHAN CHECK
- Find files in memory directories not linked from any index
- Find files not referenced by any other file
- Severity: WARNING (orphans waste space but don't break anything)

### 2. STALE CHECK
- Find files not modified in 30+ days
- Exclude: templates, config files, archive/
- Severity: INFO (staleness may be intentional for stable knowledge)

### 3. CONTRADICTION CHECK
- Extract key claims from wiki/concept files
- Compare across documents for conflicting statements
- Flag: same entity with different values across files
- Severity: ERROR (contradictions degrade trust)

### 4. GAP CHECK
- Find [[backlink]] references to non-existent files
- Find topics mentioned in index but without dedicated articles
- Find concepts referenced 3+ times without a concept file
- Severity: WARNING (gaps mean incomplete knowledge)

### 5. BROKEN LINK CHECK
- Verify all file references point to existing files
- Check relative paths resolve correctly
- Severity: ERROR (broken links cause runtime failures)

### 6. BLOAT CHECK
- Files exceeding 200 lines in routing layer → ERROR
- Files exceeding 500 lines in any layer → WARNING
- Index files exceeding 50 lines → WARNING
- Severity: varies (bloat kills token efficiency)

## OUTPUT → `health-report.md`
```markdown
# Memory Health Report
- Run Date: {ISO-8601}
- Overall Health: {HEALTHY|DEGRADED|CRITICAL}
- Checks: {passed}/{total}

## Results
| Check | Status | Count | Severity | Details |
|-------|--------|-------|----------|---------|
| Orphan | {PASS|WARN} | {n} | WARNING | → see orphans.log |
| Stale | {PASS|INFO} | {n} | INFO | → see stale.log |
| Contradiction | {PASS|FAIL} | {n} | ERROR | → see contradictions.log |
| Gap | {PASS|WARN} | {n} | WARNING | → see gaps.log |
| Broken Link | {PASS|FAIL} | {n} | ERROR | → see broken.log |
| Bloat | {PASS|WARN} | {n} | varies | → see bloat.log |

## Recommended Actions
1. {highest severity first}
```

## RULES
- Read-only — never auto-fix (report only)
- Run after every enhancement cycle
- Delta mode: compare against previous health-report if available
- Max execution: 60 seconds (skip deep checks on large repos)

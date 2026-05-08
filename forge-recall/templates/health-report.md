# Memory Health Report
- **Run Date**: {ISO-8601}
- **Runtime**: {RUNTIME}
- **Overall**: {HEALTHY|DEGRADED|CRITICAL}

## Layer Scores
| Layer | Name | Score | Status |
|-------|------|-------|--------|
| 1 | ROUTING | {0-100} | {OK|WARN|FAIL} |
| 2 | CAPTURE | {0-100} | {OK|WARN|FAIL} |
| 3 | COMPILE | {0-100} | {OK|WARN|FAIL} |
| 4 | DURABLE | {0-100} | {OK|WARN|FAIL} |
| 5 | GRAPH | {0-100} | {OK|WARN|FAIL} |
| 6 | RECALL | {0-100} | {OK|WARN|FAIL} |

## Check Results
| Check | Status | Count | Severity |
|-------|--------|-------|----------|
| Orphan | {PASS|WARN} | {n} | WARNING |
| Stale | {PASS|INFO} | {n} | INFO |
| Contradiction | {PASS|FAIL} | {n} | ERROR |
| Gap | {PASS|WARN} | {n} | WARNING |
| Broken Link | {PASS|FAIL} | {n} | ERROR |
| Bloat | {PASS|WARN} | {n} | varies |

## Recommended Actions
1. {action}

## Delta from Previous
- Previous score: {N}
- Current score: {N}
- Change: {+/-N}

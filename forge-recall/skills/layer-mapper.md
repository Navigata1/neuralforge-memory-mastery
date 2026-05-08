# layer-mapper
# Sub-skill of FORGE RECALL
# Purpose: Map scan results to the 6-layer memory model with scores

## INPUT
- `scan-report.md`: output from memory-scanner

## PROCEDURE
1. Parse scan-report for detected artifacts
2. For each of the 6 layers, assess:
   - EXISTS: Is anything present for this layer? (0 or 1)
   - COVERAGE: How complete is the implementation? (0-100%)
   - HEALTH: Is it well-maintained? (0-100%)
   - INTEGRATION: Does it connect to adjacent layers? (0-100%)
3. Calculate per-layer score: `(EXISTS×30) + (COVERAGE×30) + (HEALTH×20) + (INTEGRATION×20)`
4. Calculate system score: weighted average across all 6 layers

## LAYER ASSESSMENT CRITERIA

### Layer 1 — ROUTING (weight: 20%)
- Has index file (MEMORY.md or equivalent)
- Index references other memory locations (not a warehouse)
- Under 50 lines (routing, not storage)
- Updated within last 7 days

### Layer 2 — CAPTURE (weight: 20%)
- Hooks or triggers configured for session events
- Captures session-start, pre-compact, session-end
- Logs stored with ISO-8601 dated filenames
- Automated (not manual)

### Layer 3 — COMPILE (weight: 15%)
- Compilation script or pipeline exists
- Raw logs get processed into structured knowledge
- Concepts extracted with backlinks
- Runs on schedule or trigger

### Layer 4 — DURABLE (weight: 20%)
- PARA or equivalent structure exists (Projects/Areas/Resources/Archive)
- Canonical source of truth separate from session data
- Human-curated content preserved
- Not overwritten by automated processes

### Layer 5 — GRAPH (weight: 10%)
- Inter-document links exist ([[backlinks]] or similar)
- Connections tracked between concepts
- Orphan detection possible
- Visual graph available (optional bonus)

### Layer 6 — RECALL (weight: 15%)
- Pre-prompt injection mechanism exists
- Recent context loaded at session start
- Hot cache of most relevant knowledge
- Token-efficient (under 500 chars for hot cache)

## OUTPUT → `layer-map.md`
```markdown
# 6-Layer Memory Map
- System Score: {weighted_total}/100

| Layer | Name | Exists | Coverage | Health | Integration | Score |
|-------|------|--------|----------|--------|-------------|-------|
| 1 | ROUTING | ... | ... | ... | ... | .../100 |
| 2 | CAPTURE | ... | ... | ... | ... | .../100 |
| 3 | COMPILE | ... | ... | ... | ... | .../100 |
| 4 | DURABLE | ... | ... | ... | ... | .../100 |
| 5 | GRAPH | ... | ... | ... | ... | .../100 |
| 6 | RECALL | ... | ... | ... | ... | .../100 |

## Priority Gaps (sorted by impact)
1. {highest impact missing layer}
2. ...
```

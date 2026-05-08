# Example: Enhancing OpenClaw Memory

## Scenario
OpenClaw agent with memory-stack.zip installed (Jon's 6-layer stack). The stack has excellent role separation (Layer 1, 4) but is missing compilation (Layer 3) and automated health checks.

## Scan Results
```
Runtime: openclaw
Layers detected: 4/6

Layer 1 (ROUTING):  ✅ MEMORY.md present, 23 lines, healthy
Layer 2 (CAPTURE):  ✅ LCM session recovery active
Layer 3 (COMPILE):  ❌ No compilation pipeline found
Layer 4 (DURABLE):  ✅ PARA structure in ~/life/ — canonical
Layer 5 (GRAPH):    ⚠️ No backlinks, no connections/
Layer 6 (RECALL):   ✅ Gigabrain slot active
```

## Enhancement Plan

### Phase 1: Quick Wins (< 5 min)
1. Create `memory/connections/` directory
2. Add `[[backlink]]` syntax to top 5 most-referenced files
3. Update MEMORY.md with connections/ pointer

### Phase 2: Core (< 30 min)
4. Install `scripts/compile.sh` — compilation pipeline
5. Create `memory/wiki/` with initial concept extraction from existing PARA files
6. Build `wiki/index.md` from existing knowledge

### Phase 3: Advanced (< 2 hr)
7. Wire compilation to run on session-end event
8. Set up daily lint schedule via cron or hook
9. Create HOTCACHE.md from most-referenced concepts

## Post-Enhancement Scan
```
Layer 1 (ROUTING):  ✅ 95/100
Layer 2 (CAPTURE):  ✅ 85/100
Layer 3 (COMPILE):  ✅ 80/100 (new!)
Layer 4 (DURABLE):  ✅ 95/100
Layer 5 (GRAPH):    ✅ 70/100 (new!)
Layer 6 (RECALL):   ✅ 90/100
System Score: 87/100 (was 62/100)
```

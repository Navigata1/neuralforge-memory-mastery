# Example: Enhancing Claude Code Memory

## Scenario
Claude Code project with CLAUDE.md and basic hooks from Nate Jones' system. Has automated capture (Layer 2) and basic compilation but is missing routing index, PARA durable truth, and graph connections.

## Scan Results
```
Runtime: claude-code
Layers detected: 3/6

Layer 1 (ROUTING):  ⚠️ CLAUDE.md exists but no MEMORY.md routing index
Layer 2 (CAPTURE):  ✅ Hooks active (session-start, pre-compact, session-end)
Layer 3 (COMPILE):  ✅ scripts/compile + scripts/flush present
Layer 4 (DURABLE):  ❌ No PARA structure — all knowledge in wiki
Layer 5 (GRAPH):    ❌ No backlinks or connections
Layer 6 (RECALL):   ⚠️ agents.md loaded at start but no hot cache
```

## Enhancement Plan

### Phase 1: Quick Wins (< 5 min)
1. Create MEMORY.md routing index from templates/MEMORY.md
2. Add MEMORY.md path to CLAUDE.md via managed block
3. Create recall/HOTCACHE.md from top 5 wiki concepts

### Phase 2: Core (< 30 min)
4. Create PARA structure: life/projects/, life/areas/, life/resources/, life/archive/
5. Add promotion rules to compile pipeline: stable concepts → life/resources/
6. Add `[[backlink]]` syntax to wiki concept files
7. Create memory/connections/ directory

### Phase 3: Advanced (< 2 hr)
8. Extend pre-compact hook to update HOTCACHE.md
9. Add lint checks to session-end hook
10. Wire graph building into flush pipeline

## Post-Enhancement Scan
```
Layer 1 (ROUTING):  ✅ 90/100 (new MEMORY.md)
Layer 2 (CAPTURE):  ✅ 95/100 (pre-existing)
Layer 3 (COMPILE):  ✅ 90/100 (pre-existing + promotion)
Layer 4 (DURABLE):  ✅ 75/100 (new PARA)
Layer 5 (GRAPH):    ✅ 65/100 (new backlinks)
Layer 6 (RECALL):   ✅ 85/100 (new HOTCACHE)
System Score: 85/100 (was 48/100)
```

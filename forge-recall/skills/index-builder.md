# index-builder
# Sub-skill of FORGE RECALL
# Purpose: Build or rebuild Layer 1 (ROUTING) and Layer 3 (COMPILE) indexes

## INPUT
- `workspace_root`: path to agent workspace
- `scan-report.md`: existing memory artifacts list

## PROCEDURE

### Phase 1: Build ROUTING Index (MEMORY.md)
1. Enumerate all memory-related directories found in scan
2. Create MEMORY.md with pointer entries (path + purpose + freshness)
3. Keep under 50 lines — routing only, never storage
4. Format:
```markdown
# MEMORY.md — Routing Index
# Last rebuilt: {ISO-8601}
# DO NOT store knowledge here — pointers only

## Where Things Live
- Daily Logs → memory/logs/
- Wiki/Concepts → memory/wiki/
- Durable Truth → life/ (or para/)
- Session Recovery → .forge/recall/
- Graph/Connections → memory/connections/
- Hot Cache → memory/recall/HOTCACHE.md
```

### Phase 2: Build COMPILE Index (wiki/index.md)
1. Scan wiki/ or knowledge/ directory for all concept files
2. Extract: title, first-line summary, backlinks, last-modified
3. Build index.md with alphabetical concept listing
4. Add category groupings if 20+ concepts exist
5. Format:
```markdown
# Knowledge Index
# Auto-generated — do not edit manually
# Concepts: {count} | Last compiled: {ISO-8601}

## Concepts
- [[concept-name]] — {one-line summary} (updated: {date})
```

### Phase 3: Build HOT CACHE (recall/HOTCACHE.md)
1. From wiki index, find 5 most-referenced concepts
2. Extract one-sentence summary of each
3. Write to HOTCACHE.md (max 500 chars total)
4. This file gets injected at session start for instant recall
5. Format:
```markdown
# HOT CACHE — 500 char max
{concept_1}: {summary}
{concept_2}: {summary}
{concept_3}: {summary}
{concept_4}: {summary}
{concept_5}: {summary}
```

## OUTPUT
- `MEMORY.md` created/rebuilt at workspace root
- `wiki/index.md` created/rebuilt
- `recall/HOTCACHE.md` created/rebuilt
- All with managed block markers for future updates

## RULES
- MEMORY.md must stay under 50 lines
- HOTCACHE.md must stay under 500 characters
- wiki/index.md is auto-generated — marked as such
- Rebuilds preserve any human-added content outside managed blocks
- Run after every compilation cycle

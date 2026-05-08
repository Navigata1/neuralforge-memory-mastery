# gap-filler
# Sub-skill of FORGE RECALL
# Purpose: Generate enhancement plan for missing/weak layers

## INPUT
- `layer-map.md`: scored 6-layer assessment
- `runtime`: detected agent runtime

## PROCEDURE
1. Parse layer-map for layers scoring below 60/100
2. For each gap, select the appropriate template from templates/
3. Generate enhancement plan with:
   - WHAT: specific files to create or modify
   - HOW: managed block patches (never full rewrites)
   - WHERE: exact file paths relative to workspace root
   - RISK: what could break (always LOW for additive changes)
   - ROLLBACK: how to undo if needed
4. Sort enhancements by: impact (weight from layer-mapper) × ease of install
5. Group into phases: QUICK WINS (< 5 min) → CORE (< 30 min) → ADVANCED (< 2 hr)

## ENHANCEMENT STRATEGIES PER LAYER

### Layer 1 (ROUTING) missing:
- Create MEMORY.md from `templates/MEMORY.md`
- Populate with paths discovered during scan
- Wire into agent config (CLAUDE.md, .openclaw/config, etc.)

### Layer 2 (CAPTURE) missing:
- Delegate to `hook-installer.md` sub-skill
- Strategy depends on runtime (hooks for Claude Code, events for OpenClaw)

### Layer 3 (COMPILE) missing:
- Create `scripts/compile.sh` from template
- Create `scripts/flush.sh` for daily promotion
- Set up concept extraction pipeline

### Layer 4 (DURABLE) missing:
- Create PARA structure: projects/ areas/ resources/ archive/
- Add protection rules: automated processes cannot overwrite PARA files
- Seed with initial content from scan findings

### Layer 5 (GRAPH) missing:
- Add backlink syntax to existing files
- Create connections/ directory
- Generate initial graph from file cross-references

### Layer 6 (RECALL) missing:
- Create hot-cache file (max 500 chars)
- Wire into session-start hook/config
- Populate with most-referenced concepts from compile layer

## OUTPUT → `enhancement-plan.md`
```markdown
# Enhancement Plan
- Gaps Found: {count}
- Estimated Time: {total}
- Risk Level: {LOW|MEDIUM}

## Phase 1: Quick Wins (< 5 min)
### Enhancement 1.1: {name}
- Layer: {N}
- Action: {CREATE|PATCH|WIRE}
- File: {path}
- Content: → see templates/{template}
- Risk: LOW
- Rollback: delete {path}

## Phase 2: Core Enhancements (< 30 min)
...

## Phase 3: Advanced (< 2 hr)
...
```

## RULES
- Never propose deleting existing files
- All patches use managed block markers
- Human must approve before execution
- Each enhancement must have a rollback path

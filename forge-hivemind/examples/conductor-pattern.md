# Example: Conductor + Subagents (Claude Code Build Harness)

## Scenario
NeuralForge build harness with 4 agents sharing a monorepo workspace:
- **Architect** (Claude Code Opus) — CONDUCTOR
- **Builder** (Claude Code subagent) — WORKER
- **Tester** (Claude Code subagent) — WORKER
- **Data** (Claude Code subagent) — WORKER

All agents operate in isolated git worktrees but share the `.hivemind/` registry at the repo root.

## Setup

### Step 1: Architect initializes hivemind
```bash
./registry-init.sh /repo architect-001 claude-code
# Creates .hivemind/ with Architect as CONDUCTOR
```

### Step 2: Workers register
Each subagent reads `.hivemind/REGISTRY.md` and creates its manifest:
```
.hivemind/agents/
├── architect-001.md  (CONDUCTOR)
├── builder-002.md    (WORKER)
├── tester-003.md     (WORKER)
└── data-004.md       (WORKER)
```

### Step 3: Partition domains
```
architect-001 → architecture, decisions, strategy, standards, API-contracts
builder-002   → implementation, components, dependencies, build-config
tester-003    → tests, quality, bugs, performance, coverage
data-004      → schemas, migrations, seed-data, queries, Supabase
```

### Step 4: Merge strategy
- **conductor-wins** for all cross-domain conflicts
- Builder/Tester/Data can PROPOSE changes to Architect's domains
- Architect's changes propagate immediately to all workers

## In Practice

### Builder discovers a dependency issue:
1. Builder updates its wiki: `memory/wiki/react-query-v5-migration.md`
2. Builder emits sync event: domain=dependencies, type=UPDATE
3. At next session start, Tester's hook detects the sync event
4. Tester reads the event, updates its own understanding
5. Tester creates test cases for the new dependency behavior

### Tester finds a bug that conflicts with Architect's design:
1. Tester documents: "Auth flow fails when token expires mid-session"
2. This touches domain=architecture (owned by Architect)
3. Sync gateway reclassifies as PROPOSAL (not direct merge)
4. Architect reviews at next session, accepts or modifies
5. Resolution propagated to all agents

### Collective pattern emerges:
1. Builder notices: "Supabase RLS policies cause 3x query latency"
2. Data notices: "Query performance drops when RLS enabled"
3. Tester notices: "Performance tests fail on RLS-protected tables"
4. Collective learner detects: 3 agents, same observation, independent
5. Pattern promoted: "RLS Performance Impact" added to collective/patterns.md
6. Architect uses pattern to revise data access architecture

## Result
```
Registry: 4 agents, all ACTIVE
Partitions: 5 domains per agent, no orphans
Sync events processed: 47 (over 2 weeks)
Conflicts detected: 8
Conflicts resolved automatically: 5 (conductor-wins)
Conflicts escalated to human: 3
Collective patterns: 4 emerged
```

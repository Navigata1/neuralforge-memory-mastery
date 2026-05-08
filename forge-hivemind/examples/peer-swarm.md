# Example: Peer Swarm (Mixed Runtime Fleet)

## Scenario
Research team with 3 equal-authority agents analyzing different aspects of the same problem, each on a different runtime:
- **Agent-Alpha** (OpenClaw) — analyzes academic papers
- **Agent-Beta** (Claude Code) — analyzes code repositories
- **Agent-Gamma** (Hermes) — analyzes industry reports

All share a mounted volume at `/shared/research-project/`.

## Setup

### Step 1: Alpha initializes hivemind
```bash
./registry-init.sh /shared/research-project alpha-ocw openclaw
```

### Step 2: Beta and Gamma join
Each reads REGISTRY.md and self-registers. Since no CONDUCTOR pattern:
- Alpha's initial CONDUCTOR role is reassigned to PEER
- All three agents get PEER role
- Merge strategy set to: **last-write-wins** with conflict logging

### Step 3: Domain partitioning (domain-based)
```
alpha-ocw   → academic-research, methodology, citations
beta-cc     → code-analysis, implementations, repositories
gamma-herm  → industry-trends, market-data, reports
SHARED      → conclusions, recommendations (all can write)
```

### Step 4: Sync configured
- OpenClaw: event hook on session close
- Claude Code: `.claude/hooks/forge-session-end.sh`
- Hermes: plugin event handler

## In Practice

### Independent observation convergence:
```
Day 1: Alpha reads paper → "Transformer attention scales O(n²)"
Day 2: Beta reads codebase → "FlashAttention reduces to O(n)"
Day 3: Gamma reads report → "Industry adopting linear attention"
Day 4: Collective learner → Pattern: "Attention efficiency is the convergence point"
```

### Conflict in shared domain:
```
Alpha writes: "Recommend Transformer architecture"
Beta writes: "Recommend Mamba (SSM) architecture"
→ CONFLICT in "recommendations" (shared domain)
→ Merge strategy: last-write-wins → Beta's version kept
→ Alpha's version preserved in conflict log
→ Human reviews, creates merged recommendation
```

### Cross-pollination:
```
Beta's code analysis reveals: "Library X implements technique from Paper Y"
Alpha's academic analysis has Paper Y in its wiki
→ Sync event links Beta's finding to Alpha's concept
→ Both agents gain richer understanding
→ Gamma independently validates via industry adoption data
→ Triple-confirmed pattern promoted to collective
```

## Key Differences from Conductor Pattern

| Aspect | Conductor | Peer Swarm |
|--------|-----------|------------|
| Authority | Hierarchical | Flat |
| Conflicts | Conductor wins | Last-write-wins |
| Proposals | Workers propose to conductor | Direct writes + conflict log |
| Best for | Build teams | Research teams |
| Risk | Bottleneck at conductor | More conflicts to resolve |

## Result
```
Registry: 3 agents (PEER), all ACTIVE
Partitions: 3 owned + 1 shared domain
Sync events: 31 (over 1 week)
Conflicts: 4 (all in shared domain)
Auto-resolved: 3 (last-write-wins)
Human-resolved: 1
Collective patterns: 2 emerged
Cross-agent references: 12
```

# FORGE HIVEMIND — Orchestrator
# Mode: Multi-agent memory synchronization
# Max: 70 lines (Bellman's Law)

## TRIGGER
Two or more agents need to share, sync, or coordinate memory.

## PREREQUISITES
- Each agent MUST have a 6-layer memory system (via FORGE GENESIS or RECALL)
- Agents MUST share filesystem access (same workspace or mounted volume)
- At least one agent designated as CONDUCTOR (or all peers equal)

## SEQUENCE
1. Run `skills/registry-manager.md` → creates shared `.hivemind/` registry
2. Each agent runs `skills/partition-router.md` → registers ownership domains
3. Run `skills/sync-gateway.md` → installs event-driven sync
4. Run `skills/consensus-engine.md` → configures disagreement resolution
5. Run `skills/conflict-resolver.md` → sets merge strategy
6. Run `skills/collective-learner.md` → enables cross-agent promotion
7. Verify: all agents see `.hivemind/REGISTRY.md` and their own manifest

## SHARED REGISTRY STRUCTURE
```
.hivemind/
├── REGISTRY.md              # Master index of all agents + domains
├── agents/
│   ├── {agent-id}.md        # Per-agent manifest (runtime, domains, role)
│   └── ...
├── sync/
│   ├── events.log           # Append-only sync event log
│   └── pending/             # Unprocessed sync events
├── conflicts/
│   ├── active/              # Unresolved conflicts
│   └── resolved/            # Resolution history
└── collective/
    ├── patterns.md          # Cross-agent learned patterns
    └── promotions.md        # Knowledge promoted from individual → shared
```

## AGENT ROLES
```
CONDUCTOR: Owns truth. Resolves disputes. One per hivemind.
WORKER:    Proposes changes. Defers to conductor on conflicts.
PEER:      Equal authority. Conflicts use configured merge strategy.
OBSERVER:  Read-only access. Can learn but not write.
```

## SYNC PROTOCOL
```
1. Agent modifies its own memory (Layer 2-5)
2. Agent writes sync event to .hivemind/sync/pending/
3. Other agents check pending/ at session start (or via hook)
4. If no conflict → merge into own memory
5. If conflict → route to conflict-resolver
6. Resolved conflicts logged in conflicts/resolved/
```

## RULES
1. NEVER allow agent to write to another agent's partition directly
2. All cross-agent writes go through the sync gateway
3. Human is ALWAYS the ultimate conflict resolver (escalation path)
4. Registry must be readable by all agents (shared filesystem required)
5. Each agent's identity is immutable once registered
6. Conductor role defaults to the agent that initializes HIVEMIND
7. Max 3 retry loops for sync resolution (then escalate to human)

## DEPENDENCIES
- FORGE GENESIS or RECALL installed on each participating agent
- Shared filesystem access between all agents
- No external APIs required — file-based coordination

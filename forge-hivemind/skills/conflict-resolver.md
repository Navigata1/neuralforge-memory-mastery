# conflict-resolver
# Sub-skill of FORGE HIVEMIND
# Purpose: Handle concurrent writes and merge conflicts between agents

## INPUT
- Conflicting sync events (same domain, different values)
- `.hivemind/partition-map.md`: ownership info
- `.hivemind/REGISTRY.md`: agent roles

## CONFLICT TYPES

### Type 1: SAME_CONCEPT (most common)
Two agents update the same wiki concept with different content.
```
Agent A: "Project X uses React 19"
Agent B: "Project X uses React 18"
→ Factual conflict — needs verification
```

### Type 2: STRUCTURAL
Two agents modify the same file structure or index.
```
Agent A: Moves concept to life/resources/
Agent B: Updates same concept in memory/wiki/
→ Structural conflict — which location is canonical?
```

### Type 3: OWNERSHIP_VIOLATION
Non-owner writes to a domain it doesn't own.
```
Agent Builder writes to "architecture" domain (owned by Conductor)
→ Reclassify as PROPOSAL, route to Conductor
```

### Type 4: DELETION_CONFLICT
One agent deletes/archives what another agent recently referenced.
```
Agent A: Archives concept-X
Agent B: Just created a backlink to concept-X
→ Stale reference — notify Agent B
```

## MERGE STRATEGIES

### Strategy: CONDUCTOR_WINS (default for conductor pattern)
- Conductor's version always takes priority
- Worker versions preserved as "proposed_alternative" annotations
- Clean, simple, no ambiguity

### Strategy: LAST_WRITE_WINS (default for peer swarms)
- Most recent timestamp wins
- Previous version logged in conflict history
- Fast but can lose nuance

### Strategy: MERGE_BOTH (when claims are additive, not contradictory)
- Both contributions kept, clearly attributed
- Concept file gets both perspectives
- Best when agents observe different aspects of same topic

### Strategy: HUMAN_REVIEW (escalation for all unresolvable cases)
- Conflict logged to `.hivemind/conflicts/active/`
- Both versions preserved
- Human resolves and marks resolution
- Resolution becomes learning data

## PROCEDURE
1. Detect conflict type
2. Check partition map for ownership
3. If ownership violation → reclassify as proposal
4. Apply configured merge strategy
5. Write resolution to conflicts/resolved/
6. Emit sync event with resolution
7. If unresolvable → escalate to human

## OUTPUT
- Resolved: `.hivemind/conflicts/resolved/{conflict-id}.md`
- Escalated: `.hivemind/conflicts/active/{conflict-id}.md`
- Sync event emitted for resolution propagation

## RULES
- NEVER silently overwrite — all conflicts tracked
- Human escalation always available
- Ownership violations are NEVER auto-merged
- Conflict history is permanent (audit trail)
- Max auto-resolution attempts: 3 (then escalate)

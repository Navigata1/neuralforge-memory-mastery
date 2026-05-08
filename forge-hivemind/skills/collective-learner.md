# collective-learner
# Sub-skill of FORGE HIVEMIND
# Purpose: Enable cross-agent pattern emergence and knowledge promotion

## INPUT
- All agents' wiki entries (read access via registry)
- Resolved conflict history
- Sync event log

## CONCEPT
The compounding loop from Nate Jones' system — but multiplied across agents.
What one agent learns becomes available to all. Patterns that emerge across
multiple agents' independent observations are stronger than any single observation.

## LEARNING TYPES

### Type 1: PATTERN_EMERGENCE
```
Agent A notices: "API calls fail after 5PM"
Agent B notices: "Database latency spikes at 5PM"
Agent C notices: "User complaints peak at 5:30PM"
→ COLLECTIVE PATTERN: "System degradation at 5PM — correlated across API/DB/UX"
```
Trigger: Same concept referenced by 3+ agents independently

### Type 2: KNOWLEDGE_PROMOTION
```
Agent Builder's wiki concept "react-query-patterns" is:
- Referenced by Tester agent 4 times
- Referenced by Conductor in architectural decisions 2 times
- Unchanged for 14 days
→ PROMOTE to shared collective knowledge
```
Trigger: Cross-agent references + stability threshold

### Type 3: ANTI_PATTERN_DETECTION
```
Conflict resolver has logged 5 conflicts about "deployment-process"
All conflicts stemmed from outdated information
→ FLAG: "deployment-process" concept needs authoritative update
```
Trigger: Repeated conflicts on same concept

### Type 4: SKILL_TRANSFER
```
Agent A developed a custom compilation prompt that yields 40% better concepts
→ SHARE: Offer prompt to other agents' compile pipelines
```
Trigger: Agent's quality metrics exceed hivemind average

## PROCEDURE
1. Scan all agents' wiki indexes for cross-referenced concepts
2. Identify patterns: concepts mentioned by 3+ agents independently
3. Check conflict history for anti-patterns
4. Score promotion candidates:
   - Cross-agent reference count (weight: 40%)
   - Stability (days unchanged) (weight: 30%)
   - Conflict-free history (weight: 30%)
5. Promote qualifying patterns to `.hivemind/collective/patterns.md`
6. Emit sync event notifying all agents of new collective knowledge

## COLLECTIVE FILES

### `.hivemind/collective/patterns.md`
```markdown
# Collective Patterns
# Cross-agent knowledge that emerged from independent observation
# Last updated: {ISO-8601}

## Pattern: {name}
- Strength: {WEAK|MODERATE|STRONG} (agents confirming: {N})
- First observed: {date} by {agent-id}
- Confirmed by: {agent-id-list}
- Summary: {one paragraph}
- Source concepts: [[concept-a]], [[concept-b]]
```

### `.hivemind/collective/promotions.md`
```markdown
# Knowledge Promotions
# Concepts promoted from individual agent → shared collective

| Concept | Source Agent | Promoted | Reason |
|---------|------------|----------|--------|
| {name}  | {agent-id} | {date}   | {cross-ref + stability} |
```

## RULES
- Patterns require 3+ independent agent observations (no echo chambers)
- Promotions require human review flag (never auto-promote to collective)
- Anti-patterns generate alerts, not auto-corrections
- Collective knowledge is READ by all, WRITTEN only by learner process
- Collective patterns are suggestions, not mandates

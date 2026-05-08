# consensus-engine
# Sub-skill of FORGE HIVEMIND
# Purpose: Resolve knowledge disagreements between agents using PSZN-style verification

## INPUT
- `conflict`: two or more agents with contradictory claims about the same concept
- `.hivemind/REGISTRY.md`: to determine agent roles and authority

## WHEN TRIGGERED
- Two agents write different values for the same concept
- An agent's compiled knowledge contradicts the shared wiki
- A sync event contains information that conflicts with existing truth

## CONSENSUS PROTOCOL (PSZN-Inspired)

### Level 1: Authority Check
```
Is one agent the CONDUCTOR? → Conductor's version wins
Is one claim from PARA (Layer 4)? → PARA wins (durable truth)
Is one claim newer? → Check timestamps
```

### Level 2: Evidence Weight
```
Count supporting sessions for each claim:
  Claim A: mentioned in N sessions by M agents
  Claim B: mentioned in P sessions by Q agents
  Higher evidence weight wins
```

### Level 3: Cross-Verification
```
If evidence weight is tied:
  1. Extract the specific factual claims
  2. Check each claim against all agents' wiki entries
  3. Score: claim supported by more independent sources wins
  4. If still tied → flag for human review
```

### Level 4: Human Escalation
```
If no automated resolution:
  1. Write conflict to .hivemind/conflicts/active/
  2. Include: both claims, evidence, agent sources
  3. Mark as AWAITING_HUMAN in registry
  4. Both claims coexist until human resolves
```

## OUTPUT
- Resolved conflicts → `.hivemind/conflicts/resolved/{id}.md`
- Unresolved conflicts → `.hivemind/conflicts/active/{id}.md`
- Sync event generated for resolution propagation

## CONFLICT RECORD FORMAT
```markdown
# Conflict: {id}
- Detected: {ISO-8601}
- Status: {RESOLVED|AWAITING_HUMAN|COEXISTING}
- Concept: {concept name}

## Claim A
- Agent: {agent-id}
- Value: {claim}
- Evidence: {session count, source list}

## Claim B
- Agent: {agent-id}
- Value: {claim}
- Evidence: {session count, source list}

## Resolution
- Method: {AUTHORITY|EVIDENCE|CROSS_VERIFY|HUMAN}
- Winner: {A|B|MERGED|PENDING}
- Rationale: {explanation}
```

## RULES
- NEVER silently discard a claim — all conflicts are logged
- PARA (Layer 4) claims always outrank wiki (Layer 3) claims
- Human resolution is always available as final arbiter
- Resolved conflicts become learning data for collective-learner
